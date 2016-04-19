IF OBJECT_ID ( 'dbo.GetNextTabID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetNextTabID]
GO


CREATE PROCEDURE [dbo].[GetNextTabID]
	@tabid int
WITH ENCRYPTION
AS
DECLARE @id int
UPDATE dbo.modtime
  SET @id = id, id = id+1
  WHERE tabid = @tabid
IF (@@ERROR<>0 OR @@ROWCOUNT<>1)
BEGIN
  RAISERROR('GetNextTabID: failed with tabid %d', 18, -1, @tabid)
  RETURN -1
END
RETURN @id


GO


