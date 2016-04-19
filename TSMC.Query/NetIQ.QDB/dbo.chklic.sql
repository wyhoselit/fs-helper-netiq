IF OBJECT_ID ( 'dbo.chklic', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[chklic]
GO


CREATE PROCEDURE [dbo].[chklic]
	@viewname varchar(20),
	@license int output, 
	@bDiscovery int = 1, 
	@rootsrvobjid int = NULL  
WITH ENCRYPTION
AS


SET NOCOUNT ON
DECLARE @id int, @now int, 
        @qty int, @expiration int,	@str varchar(128), @typeid int
DECLARE @unixLicID int
DECLARE @rc int
DECLARE @rowcount int
DECLARE @error int

SELECT @license = -1028, 
       @viewname = UPPER(@viewname)     

IF (@bDiscovery = 1)
BEGIN
	IF NOT EXISTS (SELECT * FROM dbo.ndNewObj (NOLOCK))
	BEGIN
	  RAISERROR('chklic: dbo.ndNewObj cannot be empty',18,-1) 
	  RETURN -1
	END
END
ELSE
BEGIN
	IF NOT EXISTS (SELECT ObjID FROM dbo.Object (NOLOCK) WHERE Status & 0x08000000 = 0)
	BEGIN
	  RAISERROR('chklic: table Object cannot be empty',18,-1) 
	  RETURN -1
	END
END
EXEC master..nq_now @now out


IF NOT EXISTS (SELECT 1 FROM dbo.licensesum WHERE UPPER(viewname) = UPPER(@viewname))
BEGIN
	SELECT @license = 0
	RETURN 0
END




IF EXISTS(select s.* from dbo.licensesum s, dbo.licensesql q where UPPER(s.viewname) = UPPER(q.viewname) and UPPER(s.viewname) = UPPER(@viewname)) 
BEGIN
	Declare @licensestoredproc nvarchar(1000)
	SELECT @licensestoredproc = sql From dbo.licensesql WHERE UPPER(viewname) = UPPER(@viewname)
	
	
	Select @bDiscovery = 1
	EXEC @rc = sp_executesql @licensestoredproc, N'@lid int, @lviewname varchar(20), @bDiscovery int, @license int output',
		  NULL, @viewname, @bDiscovery, @license output
	
	IF (@@ERROR<>0)
	BEGIN
		  RAISERROR('chklic: sp_executesql returns error for viewname = %s',18,-1, @viewname) 
		  RETURN -1
	END	
        Return 0
END
Else
BEGIN
	SET @id = -1
	EXEC @rc = dbo.GetLicenseIDForRootServerView @viewname, @bDiscovery, @rootsrvobjid, @id output
	IF (@@ERROR<>0) OR (@rc<>0)
	BEGIN
		RAISERROR('chklic: error executing GetLicenseIDFromRootServerObjID for rootserverobjid : %d',18,-1, @rootsrvobjid) 
		RETURN -1
	END
	SELECT @qty = qty^0xAFB, @expiration = expiration^0xAFB
	 FROM dbo.licensesum (NOLOCK)
	  WHERE id = @id
	IF (@@ERROR<>0 OR @@ROWCOUNT<>1)
	BEGIN
		  RAISERROR('chklic: error whille checking licensesum for id = %d',18,-1, @id) 
		  RETURN -1
	END	
	
	IF (@expiration < @now AND @expiration <> 0xFFFFFFFF AND @bDiscovery = 1)
	BEGIN
	
		SELECT @license = -1029
		GOTO failCheckDoCisco
		RETURN 0
	END
	
	IF (@qty < 0 AND @qty <> 0xFFFFFFFF AND @bDiscovery = 1)
	BEGIN
	
		SELECT @license = -1028
		GOTO failCheckDoCisco
		RETURN 0
	END
	IF (@bDiscovery = 1)
	BEGIN
	  SELECT @license = 1
	  RETURN 0
	END
	IF (@expiration < @now AND @expiration <> 0xFFFFFFFF)
	BEGIN
	
		SELECT @license = -1029
		GOTO failCheckDoCisco
		RETURN 0
	END
	IF (@qty <= 0 AND @qty <> 0xFFFFFFFF)
	BEGIN
		SELECT @license = 0
		GOTO failCheckDoCisco
		RETURN 0
	END
	SELECT @license = @qty
	RETURN 0
END
RETURN 0




failCheckDoCisco:

IF (UPPER(@viewname) = 'NT')  
BEGIN
	IF EXISTS (
		SELECT 1
			FROM dbo.licensesum(NOLOCK) 
			WHERE viewname IN (
				'CiscoCallMgr',
				'CiscoUnity',
				'CiscoICM',
				'CiscoIVR',
				'CiscoIPTV',
				'CiscoUnityBridge',
				'CiscoICS',
				'CiscoPersonalAsst'
				)
			AND (expiration^0xAFB >= @now OR expiration^0xAFB = 0xFFFFFFFF)
			AND (qty^0xAFB >= 0 OR qty^0xAFB =  0xFFFFFFFF)
		)
	BEGIN
		SET @license = 1
		RETURN 0
	END
END
RETURN 0


GO


