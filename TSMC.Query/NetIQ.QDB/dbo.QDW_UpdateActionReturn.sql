IF OBJECT_ID ( 'dbo.QDW_UpdateActionReturn', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[QDW_UpdateActionReturn]
GO


CREATE PROCEDURE [dbo].[QDW_UpdateActionReturn]
WITH ENCRYPTION
AS
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'QDW_UpdateActionReturn', @pidx output, @stime output

UPDATE dbo.ActionTmpl 
 SET QDW_Flag = 0 
  FROM dbo.ActionTmpl
   WHERE QDW_Flag IS NULL  
IF (@@ERROR <> 0)
BEGIN
  RAISERROR('QDW_UpdateActionReturn: failed',18,-1)
  exec master..nqp_sp_error @pidx
  RETURN -1 
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


