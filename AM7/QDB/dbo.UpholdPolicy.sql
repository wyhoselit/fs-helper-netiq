IF OBJECT_ID ( 'dbo.UpholdPolicy', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpholdPolicy]
GO


CREATE PROCEDURE [dbo].[UpholdPolicy]
@flg varchar(2)
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @stime int, @pidx int, @rc int
exec master..nqp_sp_try 'UpholdPolicy', @pidx output, @stime output





IF EXISTS (SELECT * FROM dbo.ndNewObj (NOLOCK))
BEGIN
	RAISERROR('UpholdPolicy: currently undergoing discovery, will try later', 18,-1)
	exec master..nqp_sp_error @pidx
	RETURN 0
END




IF upper(@flg) = 'DV'
BEGIN
EXEC dbo.UpholdDynamicView


END


Exec @rc = dbo.MPex_RestartJob
if (@rc <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('UpholdPolicy: MP exception restart failed.', 18, -1)
	RETURN -1
END



exec master..nqp_sp_done @pidx, @stime

RETURN 0


GO


