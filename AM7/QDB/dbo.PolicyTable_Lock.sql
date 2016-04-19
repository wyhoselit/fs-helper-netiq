IF OBJECT_ID ( 'dbo.PolicyTable_Lock', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[PolicyTable_Lock]
GO


CREATE PROCEDURE [dbo].[PolicyTable_Lock]
WITH ENCRYPTION
AS

DECLARE @dummy int
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'PolicyTable_Lock', @pidx output, @stime output

SELECT @dummy=1 FROM dbo.ndNewObj(TABLOCKX)
IF (@@ERROR <> 0) 
BEGIN
	exec master..nqp_sp_error @pidx
	RETURN -1
END
SELECT @dummy=1 FROM dbo.Job(TABLOCKX)
IF (@@ERROR <> 0) 
BEGIN
	exec master..nqp_sp_error @pidx
	RETURN -1
END
SELECT @dummy= 1 FROM dbo.ActionTmpl (TABLOCKX)
IF (@@ERROR <> 0) 
BEGIN
	exec master..nqp_sp_error @pidx
	RETURN -1
END
SELECT @dummy= 1 FROM dbo.VirtualKS(TABLOCKX)
IF (@@ERROR <> 0) 
BEGIN
	exec master..nqp_sp_error @pidx
	RETURN -1
END

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


