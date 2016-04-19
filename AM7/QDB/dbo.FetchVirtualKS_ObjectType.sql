IF OBJECT_ID ( 'dbo.FetchVirtualKS_ObjectType', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchVirtualKS_ObjectType]
GO


CREATE PROCEDURE [dbo].[FetchVirtualKS_ObjectType]
	@vksid INT
WITH ENCRYPTION
AS
IF EXISTS(SELECT 1 FROM dbo.VirtualKS_ObjectType WHERE VirtualKSID = @vksid)
BEGIN
	SELECT DISTINCT TypeID
		FROM dbo.VirtualKS_ObjectType
		WHERE VirtualKSID = @vksid
END
ELSE
BEGIN
	SELECT DISTINCT TypeID
		FROM dbo.__VirtualKS_ObjectType
		WHERE VirtualKSID = @vksid
END


GO


