IF OBJECT_ID ( 'dbo.IsViewHierarchyChanged', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[IsViewHierarchyChanged]
GO


CREATE PROCEDURE [dbo].[IsViewHierarchyChanged] 
	@viewid int,
	@modificationtime int,
	@status int output
WITH ENCRYPTION
AS
IF (@modificationtime IS NULL)
BEGIN
	SET @status = 1
	RETURN 0
END


IF (@modificationtime >= (SELECT ins_upt  FROM dbo.modtime  WHERE tabid = 16 )
AND @modificationtime >= (SELECT del      FROM dbo.modtime  WHERE tabid = 16 ) )
BEGIN
	SET @status = 0
	RETURN 0
END
IF (@modificationtime >= (SELECT MAX(ModificationTime) FROM dbo.ViewHierarchy WHERE ViewID = @viewid ) )
BEGIN
	SET @status = 0
	RETURN 0
END
SET @status = 1
RETURN 0


GO


