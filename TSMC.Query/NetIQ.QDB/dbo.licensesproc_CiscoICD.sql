IF OBJECT_ID ( 'dbo.licensesproc_CiscoICD', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[licensesproc_CiscoICD]
GO


CREATE Procedure dbo.licensesproc_CiscoICD
    @lid            int,  -- only useful when @bDiscovery = 0
   	@lviewname      varchar(20),
   	@bDiscovery		int = 1, /* 1 - called by discovery routine,
                             0 - called by License Auditing sps */
   	@license    	int output
WITH ENCRYPTION
AS

DECLARE @expiration int
DECLARE @rc int 
DECLARE @now int

EXEC master..nq_now @now out

/*
 * This SP will be called from chklic, LicenseAudit and license report.
 * Different values of @bDiscovery from calling SP will dictate what values
 * will be returned in either case.  Temporary tables may be passed into the
 * SP as needed.  Chklic needs to have this sp return whether discovery can
 * proceed or not and why discovery can't proceed (lack of license, expired
 * license, etc).  LicenseAudit needs to have how many items are currently
 * deployed and if how many of the deployed items are correctly licensed.  
 *
 * License report needs to have the same info as LicenseAudit as well as total
 * number of licenses and their expiration date.
 */

/* 
 * #licspecial is created in the licenseaudit stored procedure
 *
 * Create Table #licspecial(id int,
 *                          viewname varchar(20) NULL,
 *                          displayname varchar(255) NULL,
 *                          qtydeployed int NULL,
 *                          licqtydeployed int NULL)
 */

IF (@bDiscovery = 1)
BEGIN
	
    DECLARE @agentCount int,
            @agentCountICM int,
            @agentCountICD int,
			@qty int, 
            @typename varchar(128),
			@objname varchar(128)

	-- Mimic code in chklic
   	SELECT @qty = qty^0xAFB, @expiration = expiration^0xAFB
    FROM dbo.licensesum (NOLOCK)
    WHERE UPPER(viewname) = UPPER(@lviewname)
    
   	IF (@@ROWCOUNT = 0)
   	BEGIN
       	SELECT @license = 0
       	RETURN 0
   	END   
   
   	/*
     * See if we have some kind of expiration date which means we have
   	 * an eval key.
     */
   	IF (@expiration <> 0xFFFFFFFF AND @expiration <> 0)
   	BEGIN
    	IF (@expiration < @now)
       	BEGIN
          	SELECT @license = -1029
          	RETURN 0
       	END
       	ELSE
       	BEGIN
       	/* Discovery when valid eval */
          	SELECT @license = 1
          	RETURN 0
       	END
   	END

   	/* we've dealt with eval keys so now check quantity. */
   	IF (@qty <= 0 AND @qty <> 0xFFFFFFFF)
   	BEGIN
      	SELECT @license = -1028
      	RETURN 0
   	END


   	/* 
     * Discovery when permanent license.  Need to check license count.
   	 * This used to set @license to 1 and return 0 which indicated
   	 * there was a valid license for this component.  Now, on discovery,
   	 * we also need to check that the count has not been exceeded.
     *
   	 * Get new object typename and instance name to see if
   	 * it already exists.  If the object already exists, we
   	 * allow it to be rediscovered.
     */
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
    	/* Object already exists so don't need to count licenses. */
       	SELECT @license = 1
   	END
   	ELSE
    BEGIN
        /*
       	 * Object does not already exist in object table so not re-discovery.
       	 * We've checked for expiration and no license.  Now check license
       	 * not exceeded.  Remember, we have to check for ICM and ICD licenses.
         */
       	EXEC @rc = dbo.CiscoICMLicenseCount 'CiscoICM', @agentCountICM output
       	IF (@rc <> 0 OR @@ERROR<>0)
       	BEGIN
         	RAISERROR('licensesproc_CiscoICM: Error executing
                      CiscoICMLicenseCount for lviewname = %s', 18, -1,
                      @lviewname)
         	RETURN -1
       	END

        EXEC @rc = dbo.CiscoICDLicenseCount @lviewname, @agentCountICD output
       	IF (@rc <> 0 OR @@ERROR<>0)
       	BEGIN
         	RAISERROR('licensesproc_CiscoICM: Error executing
                      CiscoICDLicenseCount for lviewname = %s', 18, -1,
                      @lviewname)
         	RETURN -1
       	END

        IF @agentCountICM IS NULL SELECT @agentCountICM = 0
        IF @agentCountICD IS NULL SELECT @agentCountICD = 0
        SELECT @agentCount = @agentCountICM + @agentCountICD

       	IF (@agentCount > 0 AND @agentCount >= @qty AND @qty <> 0xFFFFFFFF)
         	SELECT @license = -1028  /* license count reached or exceeded */
       	ELSE
         	SELECT @license = 1
   	END
   	RETURN 0

END   
ELSE
BEGIN

	/* 
     * called by license auditing routine need to CREATE temporary table in
     * advance AND past information through the temp table
     */
   	DECLARE @qtydeployed 		int
   	-- @qtydeployed is the quantity of deployed copies FROM the Object AND
    -- ObjectType table.
   	DECLARE @licqtypurchased 	int
   	DECLARE @displayname 		varchar(255)
   	DECLARE @objtypename 		varchar(40)
	DECLARE @licqtydeployed		int
    DECLARE @bValidPermLic      bit
    
    SELECT  @bValidPermLic = 1

   	SELECT @licqtypurchased = qty^0xAFB,
		   @expiration		= expiration^0xAFB
   	FROM   dbo.licensesum (NOLOCK)
   	WHERE  (expiration^0xAFB = 0xFFFFFFFF)
     AND UPPER(viewname) = UPPER(@lviewname)
     AND id = @lid

   	IF (@@rowcount <> 1 OR @licqtypurchased IS NULL)
   	BEGIN
      	SELECT @licqtypurchased = 0
        SELECT @bValidPermLic   = 0
   	END
   
   	-- Count up the CiscoICD objects that have been discovered.
    IF UPPER(@lviewname) = 'CISCOICD'
    BEGIN
        EXEC @rc = dbo.CiscoICDLicenseCount @lviewname, @qtydeployed output
   	    IF (@rc <> 0 OR @@ERROR<>0)
   	    BEGIN
     	    --RAISERROR('licensesproc_CiscoICD: Error executing
            --          CiscoICDLicenseCount for lviewname = %s', 18, -1
            --          @lviewname)
     	    RETURN -1
   	    END
    END

    /*
     * Because of a bug in proc3.sql we are having to delete all traces of
     * the ICM module from the LicenseDeployed and LicenseUsed tables.  We
     * have to do this because the #ServerByComponent table has the
     * licensesql entries in it (which shouldn't be there).  Therefore by
     * deleting ICD out of these tables, we ensure that it doesn't get 
     * populated multiple times into the LicenseDeployed table later on.
     * Yes, this is a hack.  But it was put here b/c some people didn't want 
     * to touch the proc3.sql file.  Who knows...
     */
    DELETE dbo.LicenseDeployed
    WHERE  UPPER(viewname) = UPPER(@lviewname)
    DELETE #LicenseUsed
    WHERE UPPER(ViewName) = UPPER(@lviewname)

    /* 
     * @licqtydeployed is the quantity of deployed copies which are also
     * licensed.  IF the number of license copy is larger than the deployed
     * one, then this quantity will be equal to the deployed quantity.  If
     * the number of license copy is less than the deployed one, then this
     * quantity will be equal to the licensed copy which is less than
     * the deployed copy.
     */
    SELECT @licqtydeployed = 0
    IF (@qtydeployed > @licqtypurchased)
    BEGIN
   	    SELECT @licqtydeployed = @licqtypurchased
    END
    ELSE
    BEGIN
   	    SELECT @licqtydeployed = @qtydeployed
    END

    SELECT @displayname = displayname
    FROM   dbo.licensesum
    WHERE id = @lid

    /* insert into the temporary table */
    IF (@qtydeployed <> 0 AND @licqtydeployed <> 0)
    BEGIN
        INSERT #licspecial (id, viewname, displayname, qtydeployed,
                            licqtydeployed)
        VALUES (@lid, @lviewname, @displayname, @qtydeployed, 
                @licqtydeployed)
    END

   	/* 
     * does NOT need to RETURN value for the @license because details are stored
   	 * in the temporary table.
     */
   	SELECT @license = NULL
	RETURN 0
END


GO


