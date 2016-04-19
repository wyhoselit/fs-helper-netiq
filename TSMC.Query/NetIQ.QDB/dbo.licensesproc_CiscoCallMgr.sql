IF OBJECT_ID ( 'dbo.licensesproc_CiscoCallMgr', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[licensesproc_CiscoCallMgr]
GO


CREATE PROCEDURE dbo.licensesproc_CiscoCallMgr
   @lid         int,          /* only useful when @bDiscovery = 0 */
   @lviewname   varchar(20),
   @bDiscovery int = 1,       /* 1 - called by discovery routine,
                                 0 - called by License Auditing sps */
   @license       int output  
WITH ENCRYPTION
AS

    DECLARE @rc int 
    DECLARE @now int

    EXEC master..nq_now @now out

    DECLARE @agentCount int
    DECLARE @qty int
    DECLARE @expiration int
    DECLARE @licensesumRows int
    DECLARE @count_ccm int
    DECLARE @count_cme int

    /*
    This SP will be called from chklic, LicenseAudit and license report.  Different values of @bDiscovery from calling SP will dictate what values will be returned in either case. 
    Temporary tables may be passed into the SP as needed.
    Chklic needs to have this sp return whether discovery can proceed or not and why discovery can't proceed (lack of license, expired license, etc).  
    LicenseAudit needs to have how many items are currently deployed and if how many of the deployed items are correctly licensed.  
    License report needs to have the same info as LicenseAudit as well as total number of licenses and their expiration date.
    */
    -- #licspecial is created in the licenseaudit stored procedure
    /*Create Table #licspecial
    (id int,
     viewname varchar(20) NULL,
     displayname varchar(255) NULL,
     qtydeployed int NULL,
     licqtydeployed int NULL)*/

    -- 1.  Find Agent count
    -- If this is for discovery, we need to combine the phone counts for
    -- Cisco CallManager and Cisco CallManager Express.  If this is not
    -- discovery (i.e. it is for the CompLic report or license audit task)
    -- then the count is strictly the count for this component (CallManager).

    EXEC @rc = dbo.CiscoCallMgrLicenseCount @lviewname, @count_ccm output
    IF (@rc <> 0 OR @@ERROR<>0)
    BEGIN
        RAISERROR('licensesproc_CiscoCallMgr: Error executing CiscoCallMgrLicenseCount for lviewname = %s', 18,-1, @lviewname)
        RETURN -1
    END

    -- If discovery get the CME count as well
    -- The Cisco CME license count is in String3
    IF (@bDiscovery = 1)
    BEGIN
        SELECT @count_cme = SUM(CASE WHEN (O.String3 LIKE '[%0-9%]') THEN convert(int, O.String3) ELSE 1 END) 
        FROM dbo.ObjectType T(NOLOCK), dbo.Object O (NOLOCK)
        WHERE T.Name = 'CiscoCME'          
            AND T.TypeID = O.TypeID
            AND O.Status & 0x08000000 = 0
    END
    ELSE
    BEGIN
        SELECT @count_cme = 0
    END 

    -- SUM returns NULL if no objects
    IF @count_ccm IS NULL SELECT @count_ccm = 0
    IF @count_cme IS NULL SELECT @count_cme = 0
    SELECT @agentCount = @count_ccm + @count_cme

    -- 2. Get info from licensesum table (including matching rowcount)
    -- Notes: quantity is FFFFFFFF for unlimited license and 0 for eval license
    SELECT @qty = qty^0xAFB, @expiration = expiration^0xAFB
    FROM dbo.licensesum (NOLOCK)
    WHERE UPPER(viewname) = UPPER(@lviewname)
    SET @licensesumRows = @@ROWCOUNT
    
    IF @qty IS NULL SELECT @qty = 0
    IF @expiration IS NULL SELECT @expiration = 0

    -- Discovery case
    IF (@bDiscovery = 1)
    BEGIN

        -- If no rows in licensesum table for view, return 0
        IF (@licensesumRows = 0)
        BEGIN
            -- RAISERROR('licensesproc_CiscoCallMgr: new unlicensed component name %s', 18, -1, @lviewname)
            SELECT @license = 0
            RETURN 0
        END   
   
        -- See if we have some kind of expiration date which means we have
        -- an eval key.
        IF (@expiration <> 0xFFFFFFFF AND @expiration <> 0)
        BEGIN
           IF (@expiration < @now)
           BEGIN
              -- RAISERROR('chklic: %s component license has expired',18,-1, @lviewname) 
              SELECT @license = -1029
              RETURN 0
           END
           ELSE
           BEGIN
              -- Discovery when valid eval
              SELECT @license = 1
              RETURN 0
           END
        END

        -- we've dealt with eval keys so now check quantity.
        IF (@qty <= 0 AND @qty <> 0xFFFFFFFF)
        BEGIN
           -- RAISERROR('chklic: %s component has not been licensed',18,-1, @lviewname) 
           SELECT @license = -1028
           RETURN 0
        END

        -- Discovery when permanent license.  Need to check license count.
        -- This used to set @license to 1 and return 0 which indicated
        -- there was a valid license for this component.  Now, on discovery,
        -- we also need to check that the count has not been exceeded.

        -- Get new object typename and instance name to see if
        -- it already exists.  If the object already exists, we
        -- allow it to be rediscovered.
        DECLARE @objname varchar(128)
        DECLARE @typename varchar(128)

        SELECT @typename = O.typename,
           @objname = O.name
        FROM dbo.ndNewObj O (NOLOCK)
        WHERE O.ndid = 1
     
        IF EXISTS (SELECT O.ObjID FROM dbo.Object O (NOLOCK),
                                   dbo.ObjectType OT (NOLOCK)
                            WHERE O.TypeID = OT.TypeID
                            AND O.Status & 0x08000000 = 0
                            AND O.Name = @objname
                            AND OT.Name = @typename)
        BEGIN
           -- Object already exists so don't need to count licenses.
           SELECT @license = 1
           RETURN 0
        END

        -- Final check - see if quantity exceeded 
        IF ( @agentCount > 0 AND @agentCount >= @qty AND @qty <> 0xFFFFFFFF)
        BEGIN
              SELECT @license = -1028  /* license count reached or exceeded */
        END
        ELSE
        BEGIN
              SELECT @license = 1
        END

        RETURN 0
END   
ELSE
BEGIN
       -- Called by license auditing routine for license report.
       -- Put information in temporary #licspecial table which
       -- caller has already created.  Columns are:
       --     id 
       --     viewname
       --     displayname
       --     qtydeployed - this is the same as agentCount
       --     licqtydeployed - this used to mean the number deployed that
       --        were also licensed.  However, AM changed its meaning to
       --        just the license count.  With AM 6.0 fix (ENG159818), this field is
       --        no longer really used.
       DECLARE @displayname  varchar(255)
       SELECT @displayname = displayname
          FROM   dbo.licensesum (NOLOCK)
          WHERE id = @lid

       DECLARE @licqtydeployed int
       SELECT @licqtydeployed = 0

       -- Check for eval - licensed quantity is quantity we are using
       IF (@expiration <> 0xFFFFFFFF AND @expiration <> 0 AND @expiration > @now)
    BEGIN
           SELECT @licqtydeployed = @agentCount
    END
       ELSE
       BEGIN
           SELECT @licqtydeployed = @qty
       END 

       -- Insert into #licspecial table unless both the number used and
       -- numbered licensed are both zero. 
       IF (@agentCount <> 0 OR @licqtydeployed <> 0)
       BEGIN
           INSERT #licspecial (id, viewname, displayname, qtydeployed, licqtydeployed)
            VALUES (@lid, @lviewname, @displayname, @agentCount, @licqtydeployed)
END

       RETURN 0

    END


GO


