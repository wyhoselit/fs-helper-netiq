IF OBJECT_ID ( 'dbo.licensesproc_NortelCC', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[licensesproc_NortelCC]
GO


CREATE PROCEDURE dbo.licensesproc_NortelCC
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

    DECLARE @agentCount     int
    DECLARE @qty            int
    DECLARE @expiration     int
    DECLARE @licensesumRows int

    -- 1. Find NortelCC agent count
    -- string5 is the 'Number of Agents'
    -- for non-numeric values, count 0, since we're probably seeing "(agents not counted)"
    SELECT @agentCount = SUM(CASE WHEN (O.String5 LIKE '[%0-9%]')
                                  THEN convert(int, O.String5)
                                  ELSE 0
                             END) 
    FROM dbo.ObjectType T (NOLOCK), dbo.Object O (NOLOCK)
    WHERE T.Name = 'NT_NORTELCC_SCCS'
      AND T.TypeID = O.TypeID
      AND O.Status & 0x08000000 = 0

    -- SUM for Nortel CC returns NULL if no objects
    IF @agentCount IS NULL SELECT @agentCount = 0

    -- 2. Get info from licensesum table (including matching rowcount)
    -- Notes: quantity is FFFFFFFF for unlimited license and 0 for eval license
    SELECT @qty = qty^0xAFB, @expiration = expiration^0xAFB
        FROM dbo.licensesum (NOLOCK)
        WHERE UPPER(viewname) = UPPER('NortelCC')
    SET @licensesumRows = @@ROWCOUNT
    
    IF @qty IS NULL SELECT @qty = 0
    IF @expiration IS NULL SELECT @expiration = 0


    -- Discovery case
    IF (@bDiscovery = 1)
    BEGIN

        -- If no rows in licensesum table for view, return 0
        IF (@licensesumRows = 0)
        BEGIN
            -- RAISERROR('licensesproc_NortelCC: new unlicensed component name %s', 18, -1, @lviewname)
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


