IF OBJECT_ID ( 'dbo.getUNIXLicenseID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[getUNIXLicenseID]
GO


CREATE PROCEDURE [dbo].[getUNIXLicenseID]
	@RootSrvObjID int = 0,
	@licID int OUTPUT
WITH ENCRYPTION
AS
DECLARE @rc int
DECLARE @strTemp varchar(128)
SELECT	@strTemp = O.String1
FROM	dbo.Object O (NOLOCK)
INNER JOIN
	dbo.ObjectType OT (NOLOCK)
ON	O.TypeID = OT.TypeID
WHERE	OT.Name = 'UNIX_MachineFolder'
AND	O.Status & 0x08000000 = 0
AND	O.ObjID = @RootSrvObjID

IF (@strTemp IS NULL OR @@ERROR <> 0)
BEGIN
	SELECT @licID = 0 
	RAISERROR('getUNIXLicenseID: invalid UNIX RootSrvObjID %d',18,-1,@RootSrvObjID)
	RETURN -1
END

exec @rc = dbo.getUNIXLicenseIDEx @strTemp, @licID output 
IF (@rc <> 0 OR @@ERROR <> 0)
BEGIN
	SELECT @licID = 0 
	
	RETURN -1
END
RETURN 0


GO


