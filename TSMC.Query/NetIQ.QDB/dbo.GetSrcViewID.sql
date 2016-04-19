IF OBJECT_ID ( 'dbo.GetSrcViewID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetSrcViewID]
GO


CREATE PROCEDURE [dbo].[GetSrcViewID]
	@srcviewid int output,
	@viewname varchar(20)
WITH ENCRYPTION
AS

DECLARE @stime int, @pidx int

exec master..nqp_sp_try 'GetSrcViewID', @pidx output, @stime output

SET NOCOUNT ON
SELECT @srcviewid=MapID FROM dbo.Views WHERE Name = @viewname
IF (@@ROWCOUNT <> 1)
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR ('GetSrcViewID: view %s does not exist',18,-1,@viewname)
  RETURN -1
END

IF (@srcviewid IS NULL)
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR ('GetSrcViewID: view %s is not a sub view',18,-1,@viewname)
  RETURN -1
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


