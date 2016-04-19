IF OBJECT_ID ( 'dbo.licensesproc_CallData', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[licensesproc_CallData]
GO


CREATE PROCEDURE dbo.licensesproc_CallData
   @lid         int,          /* only useful when @bDiscovery = 0 */
   @lviewname   varchar(20),
   @bDiscovery int = 1,       -- 0 - called by License Auditing sps,
                              -- 1 - called by discovery,
                              -- 2 - called by AddDataSource widget
   @license       int output  
WITH ENCRYPTION
AS

    DECLARE @rc int 
    DECLARE @now int

    EXEC master..nq_now @now out

    DECLARE @qty        int
    DECLARE @expiration int
    DECLARE @licensesumRows int


    -- 1. Get info from licensesum table (including matching rowcount)
    -- Notes: quantity is FFFFFFFF for unlimited license and 0 for eval license
    SELECT @qty = qty^0xAFB, @expiration = expiration^0xAFB
        FROM dbo.licensesum (NOLOCK)
        WHERE UPPER(viewname) = UPPER('CallData')
    SET @licensesumRows = @@ROWCOUNT
    
    IF @qty IS NULL SELECT @qty = 0
    IF @expiration IS NULL SELECT @expiration = 0


    -- Discovery case
    IF (@bDiscovery IN (1,2))
    BEGIN

        -- If no rows in licensesum table for view, return 0
        IF (@licensesumRows = 0)
        BEGIN
            -- RAISERROR('licensesproc_CallData: new unlicensed component name %s', 18, -1, @lviewname)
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

        -- we've dealt with eval keys so now check permanent license.
        -- ENG195571 - We no long check the count on discovery; leave this
        -- to the license report.  License check is OK as long as there is
        -- a permanent license with non-zero or unlimited quantity.
        IF (@qty > 0 OR @qty = 0xFFFFFFFF) BEGIN
            SELECT @license = 1
        END
        ELSE BEGIN
            -- RAISERROR('chklic: %s component has not been licensed',18,-1, @lviewname) 
            SELECT @license = -1028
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

        -- ENG195571 - New licensing scheme:  if any Cisco datasources, count includes number
        -- of Cisco phones (reported by CCM and CCME modules).  Future: if any Nortel
        -- datasources, count includes number of Nortel phones.
        DECLARE @agentCount int
        SELECT @agentCount = 0


        -- See if there are any CallData Cisco objects
        -- Note:  add data source types to list when new data sources
        -- are supported.
        DECLARE @CiscoObjs int
        DECLARE @CiscoCount int
        SELECT @CiscoObjs = COUNT(O.ObjID) 
        FROM dbo.Object O (NOLOCK) 
        INNER JOIN dbo.ObjectType OT (NOLOCK)
        ON O.TypeID = OT.TypeID
        WHERE OT.Name IN ('CALLDATA_DS_CALLMGROBJ','CALLDATA_DS_H323RADIUSOBJ', 'CALLDATA_DS_CISCOCMOBJ')          
            AND O.Status & 0x08000000 = 0
        IF @CiscoObjs IS NULL SELECT @CiscoObjs = 0

        IF (@CiscoObjs > 0) BEGIN
            -- If we have Cisco-type data sources, count the number
            -- of phones based on CCM and CCME modules.
            DECLARE @ccmCount int
            DECLARE @ccmeCount int
            DECLARE @ciscocmCount int

            -- CCM license count is String6
            SELECT @ccmCount = SUM(CASE WHEN (O.String6 LIKE '[%0-9%]') THEN convert(int, O.String6) ELSE 1 END) 
            FROM dbo.ObjectType T (NOLOCK), dbo.Object O (NOLOCK)
            WHERE T.Name = 'CCM_Module'          
              AND T.TypeID = O.TypeID
              AND O.Status & 0x08000000 = 0

            -- CCME license count is String3
            SELECT @ccmeCount = SUM(CASE WHEN (O.String3 LIKE '[%0-9%]') THEN convert(int, O.String3) ELSE 1 END) 
            FROM dbo.ObjectType T(NOLOCK), dbo.Object O (NOLOCK)
            WHERE T.Name = 'CiscoCME'          
              AND T.TypeID = O.TypeID
              AND O.Status & 0x08000000 = 0

            -- CiscoCM NetIQ license count is String5
            SELECT @ciscocmCount = SUM(CASE WHEN (O.String5 LIKE '[%0-9%]') THEN convert(int, O.String5) ELSE 1 END) 
            FROM dbo.ObjectType T (NOLOCK), dbo.Object O (NOLOCK)
            WHERE T.Name = 'CiscoCM'          
              AND T.TypeID = O.TypeID
              AND O.Status & 0x08000000 = 0

            IF @ccmCount IS NULL SELECT @ccmCount = 0
            IF @ccmeCount IS NULL SELECT @ccmeCount = 0
            IF @ciscocmCount IS NULL SELECT @ciscocmCount = 0
            SELECT @CiscoCount = @ccmCount + @ccmeCount + @ciscocmCount
        END
        IF @CiscoCount IS NULL SELECT @CiscoCount = 0  

        -- Sum agent count based on counts of various
        -- data source types.  Currently only Cisco.
        SELECT @agentCount = @CiscoCount

        -- Get Display Name from licensesum table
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


