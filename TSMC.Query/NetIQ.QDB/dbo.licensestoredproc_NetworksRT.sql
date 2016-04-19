IF OBJECT_ID ( 'dbo.licensestoredproc_NetworksRT', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[licensestoredproc_NetworksRT]
GO


CREATE PROCEDURE dbo.licensestoredproc_NetworksRT
   @lid             int,
   @lviewname      varchar(20),
   @bDiscovery    int = 1,
   @license    int output
WITH ENCRYPTION
AS

DECLARE @now int

EXEC master..nq_now @now out


IF (@bDiscovery = 1) BEGIN
   SELECT @license = 0
   DECLARE @id int
   DECLARE @qty int
   DECLARE @expiration int
   DECLARE disc_lid CURSOR For
   SELECT
      id
      FROM dbo.licensesum
      WHERE viewname = @lviewname

   OPEN disc_lid
   Fetch Next FROM disc_lid Into @id

   WHILE (@@Fetch_Status = 0) BEGIN
      SELECT
         @qty = qty^0xAFB,
         @expiration = expiration^0xAFB
         FROM dbo.licensesum (NOLOCK)
         WHERE id = @id
      -- Check Temporary license; qty in this case doesn't matter
      IF (@expiration <> 0xFFFFFFFF) BEGIN
         IF (@expiration >= @now) BEGIN
            -- NOT expired temp license, good to go
            SELECT @license = 1
         END
         ELSE BEGIN
            -- component license has expired
            Deallocate disc_lid
            SELECT @license = -1029
            RETURN 0
         END
      END
      -- Check Permanent licenses
      ELSE BEGIN
         IF (@qty > 0 OR @qty = 0xFFFFFFFF) BEGIN
            -- Permanent quantities exist, good to go
            SELECT @license = 1
         END
         ELSE BEGIN
            -- component has NOT been licensed
            Deallocate disc_lid
            SELECT @license = -1028
            RETURN 0
         END
      END
      Fetch Next FROM disc_lid Into @id
   END

   Deallocate disc_lid
   RETURN 0

END
Else BEGIN
   -- called by license auditing routine need to CREATE temporary table in advance AND past information
   -- through the temp table
   DECLARE @qtydeployed int
   -- @qtydeployed is the quantity of deployed copies FROM the Object AND ObjectType table.
   DECLARE @licqtypurchased int
   DECLARE @displayname varchar(255)
   DECLARE @objtypename varchar(40)
   DECLARE @licqtydeployed int
   DECLARE @bValidPermLic bit
   -- @licqtydeployed is the quantity of deployed copies which are also licensed.
   -- IF the number of license copy is larger than the deployed one, then this quantity will be
   -- equal to the deployed quantity.
   -- IF the number of license copy is less than the deployed one, then this quantity will be
   -- equal to the licensed copy which is less than the deployed copy.
   -- need to check the expiration date AND evaluation copies when counting the license copies
   -- these are all the valid licenses that we have
   
   -- gilesm 10.13.2003
   -- Make sure we only select valid permanent licenses for insertion into the
   -- licspecial temp table.  If we select eval licenses then they appear in
   -- CompLic report as a line in the permanent license section.
   SELECT @bValidPermLic = 1
   SELECT
      @licqtypurchased = qty^0xAFB
      FROM dbo.licensesum (NOLOCK)
      WHERE (expiration^0xAFB = 0xFFFFFFFF)
            AND viewname = @lviewname
            AND id = @lid
   IF (@@rowcount <> 1 OR @licqtypurchased IS NULL) BEGIN
      SELECT @bValidPermLic   = 0
      SELECT @licqtypurchased = 0
   END

   IF @bValidPermLic = 1
   BEGIN
       -- Finally, the only unique part of what we are trying to do...
       -- Networks-RT "objects" are of type NetworksRT for each entity we manage
       -- A single MO might be proxying for >1 NetworksRT object, so we
       -- count up the NetworksRT objects that have at least one job running.
       SELECT
           @qtydeployed = COUNT(DISTINCT O.ObjID)
       FROM dbo.Object O(NOLOCK), dbo.ObjectType T(NOLOCK)
       WHERE O.TypeID = T.TypeID
       AND T.Name = 'NetworksRT'
       AND O.JobCount > 0
       AND O.Status&0x08000000=0

       IF (@qtydeployed > @licqtypurchased) BEGIN
           SELECT @licqtydeployed = @licqtypurchased
       END
       ELSE IF (@qtydeployed <= @licqtypurchased) BEGIN
           SELECT @licqtydeployed = @qtydeployed
       END

       SELECT
           @displayname = displayname
       FROM dbo.licensesum
       WHERE id = @lid

       -- No need to show zeros in Compliance section if no modules have been
       -- discovered.
       IF (@qtydeployed <> 0 AND @licqtydeployed <> 0)
       BEGIN
           -- insert into the temporary table
           INSERT #licspecial (id, viewname,displayname,qtydeployed,licqtydeployed)
            VALUES (@lid,@lviewname, @displayname, @qtydeployed, @licqtydeployed)
       END
   END
   
   --does NOT need to RETURN value for the @license because details are stored in the
   --temporary table.
   SELECT @license = NULL
   RETURN 0
END


GO


