IF OBJECT_ID ( 'dbo.CC_FetchVirtualKSObjTypeName', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_FetchVirtualKSObjTypeName]
GO





CREATE PROCEDURE [dbo].[CC_FetchVirtualKSObjTypeName]
	@vksid INT
WITH ENCRYPTION
AS
SELECT DISTINCT t.[Name]
	FROM dbo.VirtualKS_ObjectType v,
	dbo.ObjectType t
	WHERE VirtualKSID = @vksid
	And v.TypeID = t.TypeID


GO


