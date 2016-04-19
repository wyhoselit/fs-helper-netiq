IF OBJECT_ID ( 'dbo.ActionTmpl_utr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[ActionTmpl_utr]
GO


CREATE TRIGGER [dbo].[ActionTmpl_utr] ON dbo.ActionTmpl
WITH ENCRYPTION
FOR UPDATE
AS
IF (@@ROWCOUNT=0) RETURN


IF UPDATE(QDW_Flag) RETURN
DECLARE @stime int, @pidx int
exec master..nqp_iutrig_try 'ActionTmpl', @pidx output, @stime output
UPDATE dbo.ActionTmpl
 SET QDW_Flag = NULL
  FROM inserted A, dbo.ActionTmpl B
   WHERE B.ActionID = A.ActionID
    AND B.QDW_Flag IS NOT NULL
exec master..nqp_iutrig_done @pidx, @stime


GO


