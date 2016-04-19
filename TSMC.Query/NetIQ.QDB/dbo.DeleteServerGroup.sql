IF OBJECT_ID ( 'dbo.DeleteServerGroup', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[DeleteServerGroup]
GO


CREATE PROCEDURE [dbo].[DeleteServerGroup]
	@viewid int,
	@grpobjid int,
	@force int = 0
WITH ENCRYPTION
AS

DECLARE @rc int, @msremain int, @mslist varchar(255)
EXEC @rc = dbo.DeleteObject @grpobjid, @viewid, @force, @msremain output, @mslist output
IF (@rc <> 0)
BEGIN
  RAISERROR('DeleteServerGroup: DeleteObject failed, objid %d, viewid %d, force %d',@grpobjid, @viewid, @force)
END
RETURN @rc


GO


