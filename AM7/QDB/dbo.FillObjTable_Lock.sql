IF OBJECT_ID ( 'dbo.FillObjTable_Lock', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FillObjTable_Lock]
GO


CREATE PROCEDURE [dbo].[FillObjTable_Lock]
WITH ENCRYPTION
AS

DECLARE @dummy int
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'FillObjTable_Lock', @pidx output, @stime output

SELECT @dummy=1 FROM dbo.Job(TABLOCK)
IF (@@ERROR <> 0) 
BEGIN
	exec master..nqp_sp_error @pidx
	RETURN -1
END
SELECT @dummy=1 FROM dbo.JobObject(TABLOCKX)
IF (@@ERROR <> 0) 
BEGIN
	exec master..nqp_sp_error @pidx
	RETURN -1
END
SELECT @dummy=1 FROM dbo.Object(TABLOCKX)
IF (@@ERROR <> 0) 
BEGIN
	exec master..nqp_sp_error @pidx
	RETURN -1
END
SELECT @dummy=1 FROM dbo.ViewHierarchy(TABLOCKX)
IF (@@ERROR <> 0) 
BEGIN
	exec master..nqp_sp_error @pidx
	RETURN -1
END
SELECT @dummy=1 FROM dbo.Views(TABLOCK)
IF (@@ERROR <> 0) 
BEGIN
	exec master..nqp_sp_error @pidx
	RETURN -1
END

SELECT @dummy=1 FROM dbo.MCVersLang(TABLOCK)
IF (@@ERROR <> 0) 
BEGIN
	exec master..nqp_sp_error @pidx
	RETURN -1
END

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


