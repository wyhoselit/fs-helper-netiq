IF OBJECT_ID ( 'dbo.CC_fnGetServerGroupPath', 'FN' ) IS NOT NULL
DROP FUNCTION [dbo].[CC_fnGetServerGroupPath]
GO




CREATE FUNCTION [dbo].[CC_fnGetServerGroupPath]
(
	@sgname		nvarchar(256),
	@vsgid		int,
	@vsgtype	int
)
RETURNS NVARCHAR(256)
WITH ENCRYPTION
AS
BEGIN
	DECLARE @sgpath nvarchar(256)
	DECLARE @objname nvarchar(128)
	DECLARE @parentobjid int
	DECLARE @viewid int

	IF (@vsgtype = 0) 
	BEGIN
		RETURN @sgname
	END
	
	SELECT @viewid = ViewID
		FROM dbo.ViewServerObject (NOLOCK)
		WHERE SrvObjID = @vsgid AND Status & 0x08000000 = 0
	SELECT @objname = o.Name, @parentobjid = vh.ParentObjID
		FROM dbo.ViewHierarchy vh (NOLOCK), dbo.Object o (NOLOCK)
		WHERE ViewID = @viewid
		AND vh.ObjID = @vsgid
		AND vh.ObjID = o.ObjID
		AND vh.Status & 0x08000000 = 0
		AND  o.Status & 0x08000000 = 0
	SET @sgpath = @objname

	WHILE (@parentobjid IS NOT NULL)
	BEGIN
		SELECT @objname = o.Name, @parentobjid = vh.ParentObjID
			FROM dbo.ViewHierarchy vh (NOLOCK), dbo.Object o (NOLOCK)
			WHERE ViewID = @viewid
			AND vh.ObjID = @parentobjid
			AND vh.ObjID = o.ObjID
			AND vh.Status & 0x08000000 = 0
			AND  o.Status & 0x08000000 = 0
		SET @sgpath = @objname + '\' + @sgpath
	END
	RETURN @sgpath
END


GO


