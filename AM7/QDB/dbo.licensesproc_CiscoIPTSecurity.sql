IF OBJECT_ID ( 'dbo.licensesproc_CiscoIPTSecurity', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[licensesproc_CiscoIPTSecurity]
GO


CREATE PROCEDURE dbo.licensesproc_CiscoIPTSecurity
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
    DECLARE @qty        int
    DECLARE @expiration int
    DECLARE @licensesumRows int
    DECLARE @count_ccm  int
    DECLARE @count_cme  int
    DECLARE @count_cm50 int

    -- 1.  Find agent count
    -- Combine counts for CallManager, CallManagerExpress, and CallManager 5.0
    -- CiscoCallMgr
    -- String6 is the 'device license count'
    -- for bogus (non-numeric) values, count 1
    -- For auditing we want to count CCM, CCME, and CCM 5.0 phones
    SELECT @count_ccm = SUM(CASE WHEN (O.String6 LIKE '[%0-9%]') THEN convert(int, O.String6) ELSE 1 END) 
    FROM dbo.ObjectType T (NOLOCK), dbo.Object O (NOLOCK)
          WHERE T.Name = 'CCM_Module'          
            AND T.TypeID = O.TypeID
            AND O.Status & 0x08000000 = 0

    -- Cisco CallManagerExpress
    -- String3 is the 'license count'
    -- for bogus (non-numeric) values, count 1
    SELECT @count_cme = SUM(CASE WHEN (O.String3 LIKE '[%0-9%]') THEN convert(int, O.String3) ELSE 1 END) 
    FROM dbo.ObjectType T(NOLOCK), dbo.Object O (NOLOCK)
          WHERE T.Name = 'CiscoCME'          
            AND T.TypeID = O.TypeID
            AND O.Status & 0x08000000 = 0

    -- Cisco Unified CallManager (Proxy)
    -- string5 is the 'NetIQ license count'
    -- for bogus (non-numeric) values, count 1
    SELECT @count_cm50 = SUM(CASE WHEN (O.String5 LIKE '[%0-9%]') THEN convert(int, O.String5) ELSE 1 END)
    FROM dbo.ObjectType T(NOLOCK), dbo.Object O (NOLOCK)
    WHERE T.Name = 'CiscoCM'
        AND T.TypeID = O.TypeID
        AND O.Status & 0x08000000 = 0

    IF @count_ccm IS NULL SELECT @count_ccm = 0
    IF @count_cme IS NULL SELECT @count_cme = 0
    IF @count_cm50 IS NULL SELECT @count_cm50 = 0
    SELECT @agentCount = @count_ccm + @count_cme + @count_cm50

    -- 2. Get info from licensesum table (including matching rowcount)
    -- Notes: quantity is FFFFFFFF for unlimited license and 0 for eval license
    SELECT @qty = qty^0xAFB, @expiration = expiration^0xAFB
        FROM dbo.licensesum (NOLOCK)
        WHERE UPPER(viewname) = UPPER('CISCOIPTSECURITY')
    SET @licensesumRows = @@ROWCOUNT
    
    IF @qty IS NULL SELECT @qty = 0
    IF @expiration IS NULL SELECT @expiration = 0

    -- Discovery case
    IF (@bDiscovery = 1)
    BEGIN
        -- If no rows in licensesum table for view, return 0
        IF (@licensesumRows = 0)
        BEGIN
            -- RAISERROR('licensesproc_CiscoIPTSecurity: new unlicensed component name %s', 18, -1, @lviewname)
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

        -- Discovery when permanent license.  No need to check license count.
        -- We are only interested if the feature is licensed, we are not 
        -- going to try to enforce the count for this module.
        -- Set @license to 1 and return 0 which indicates
        -- there was a valid license for this component.
        SELECT @license = 1

        RETURN 0
    END   
    ELSE
    BEGIN
       -- ENG212744
       -- We need to make sure that at least one CiscoIPTSecurity agent has
       -- been discovered before we go and count CiscoIPTSecurity phones.
       DECLARE @agentsDiscoveredCount INT
       SELECT DISTINCT @agentsDiscoveredCount = COUNT(*)
       FROM dbo.ObjectType T (NOLOCK), dbo.Object O (NOLOCK)
       WHERE UPPER(T.Name) = UPPER('CISCOIPTSECURITY')
       AND T.TypeID = O.TypeID
       AND O.Status & 0x08000000 = 0
       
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
          FROM   dbo.licensesum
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

       -- Insert into #licspecial table unless the number used, numbered
       -- licensed, and CiscoIPTSecurity agents discovered is not zero.
       IF ((@agentsDiscoveredCount <> 0) AND (@agentCount <> 0 OR @licqtydeployed <> 0))
       BEGIN
           INSERT #licspecial (id, viewname, displayname, qtydeployed, licqtydeployed)
            VALUES (@lid, @lviewname, @displayname, @agentCount, @licqtydeployed)
       END

       RETURN 0

    END


GO


