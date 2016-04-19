IF OBJECT_ID ( 'dbo.NetIQrpUnixType', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[NetIQrpUnixType]
GO




CREATE PROCEDURE [dbo].[NetIQrpUnixType]
	@RootSrvObjID int = 0,
	@strObjName varchar(128) OUTPUT
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @strTemp varchar(5), @intTemp int
SELECT	@strTemp = case CHARINDEX('(', O.String1)
                   when 0 Then '1'
                   else
                   SUBSTRING(O.String1,
		   CHARINDEX('(', O.String1) + 1,
		   CHARINDEX(' CPU', O.String1) - CHARINDEX('(', O.String1))
                   end
FROM	dbo.Object O (NOLOCK)
INNER JOIN
	dbo.ObjectType OT (NOLOCK)
ON	O.TypeID = OT.TypeID
WHERE	OT.Name in (SELECT TypeName From [dbo].[fnListAllMachineType] (4) )  
AND	O.Status & 0x08000000 = 0
AND	O.ObjID = @RootSrvObjID

IF (@strTemp IS NULL)
BEGIN
	SELECT @strObjName = NULL
	RETURN
END
SELECT @intTemp = CONVERT(int, @strTemp)

IF (@intTemp >= 40)
BEGIN	
	SELECT @strObjName = displayname FROM dbo.licensesum (NOLOCK)
		WHERE id = 84
	RETURN
END

IF (@intTemp >= 28)
BEGIN	
	SELECT @strObjName = displayname FROM dbo.licensesum (NOLOCK)
		WHERE id = 83
	RETURN
END

IF (@intTemp >= 17)
BEGIN	
	SELECT @strObjName = displayname FROM dbo.licensesum (NOLOCK)
		WHERE id = 75
	RETURN
END

IF (@intTemp >= 9)
BEGIN	
	SELECT @strObjName = displayname FROM dbo.licensesum (NOLOCK)
		WHERE id = 74
	RETURN
END

IF (@intTemp >= 3)
BEGIN	
	SELECT @strObjName = displayname FROM dbo.licensesum (NOLOCK)
		WHERE id = 73
	RETURN
END

IF (@intTemp >= 1)
BEGIN	
	SELECT @strObjName = displayname FROM dbo.licensesum (NOLOCK)
		WHERE id = 72
	RETURN
END

SET NOCOUNT OFF


GO


