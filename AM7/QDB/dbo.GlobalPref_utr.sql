IF OBJECT_ID ( 'dbo.GlobalPref_utr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[GlobalPref_utr]
GO


CREATE TRIGGER [dbo].[GlobalPref_utr] ON dbo.GlobalPref 
WITH ENCRYPTION
FOR UPDATE 
AS
DECLARE @pVal int, @curVal int
DECLARE @stime int, @pidx int
exec master..nqp_iutrig_try 'GlobalPref', @pidx output, @stime output

SELECT @pVal = val FROM deleted WHERE id = 18
SELECT @curVal = val FROM inserted WHERE id = 18
IF (@pVal > @curVal) 
  BEGIN
     UPDATE dbo.DataHeader SET LastVal = NULL, StatAvgVal = NULL, StatMaxVal = NULL, StatMinVal = NULL
     IF (@@ERROR <> 0)
        BEGIN
	      RAISERROR('Failed to update dbo.DataHeader graph data statistics columns to NULL.',18,-1)
	      ROLLBACK TRANSACTION
        END
  END
exec master..nqp_iutrig_done @pidx, @stime


GO


