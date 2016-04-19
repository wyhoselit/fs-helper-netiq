IF OBJECT_ID ( 'dbo.GlobalPref_dtr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[GlobalPref_dtr]
GO


CREATE TRIGGER [dbo].[GlobalPref_dtr] ON dbo.GlobalPref 
WITH ENCRYPTION
FOR DELETE 
AS
DECLARE @stime int, @pidx int
exec master..nqp_dtrig_try 'GlobalPref', @pidx output, @stime output
IF (@@ROWCOUNT<>0)
BEGIN
  RAISERROR('Delete operation to the GlobalPref table is not allowed.',18,-1)
  ROLLBACK TRANSACTION
END
exec master..nqp_dtrig_done @pidx, @stime


GO


