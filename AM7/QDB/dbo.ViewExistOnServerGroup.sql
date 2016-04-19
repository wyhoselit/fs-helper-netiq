IF OBJECT_ID ( 'dbo.ViewExistOnServerGroup', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[ViewExistOnServerGroup]
GO


CREATE PROCEDURE [dbo].[ViewExistOnServerGroup]
	@grpobjid int,
	@viewid int,
	@cnt int output
WITH ENCRYPTION
AS
SET NOCOUNT ON
IF NOT EXISTS (SELECT * FROM dbo.Views WHERE ViewID=@viewid)
BEGIN
  RAISERROR('ViewExistOnServerGroup: invalid viewid %d', 18, -1, @viewid)
  RETURN -1
END
IF NOT EXISTS (SELECT * FROM dbo.Object WHERE ObjID=@grpobjid AND TypeID=1  AND Status & 0x08000000 <> 0x08000000)
BEGIN
  RAISERROR('ViewExistOnServerGroup: invalid servergroupobjid %d', 18, -1, @grpobjid)
  RETURN -1
END
SELECT @cnt = COUNT(*)
  FROM dbo.Views V (NOLOCK), dbo.ViewHierarchy H (NOLOCK), dbo.Object O (NOLOCK)
  WHERE V.ViewID=@viewid AND
	H.ViewID=@viewid AND
	H.ObjID=O.ObjID AND
	O.ObjID=@grpobjid AND
	O.Status & 0x08000000 = 0 AND
	H.Status & 0x08000000 = 0
IF (@cnt > 1)
BEGIN
  RAISERROR('ViewExistOnServerGroup: found corrupted ViewHierarchy table, servergroup %d, viewid %d, cnt %d',
	18, -1, @grpobjid, @viewid, @cnt)
  RETURN -1
END
RETURN 0


GO


