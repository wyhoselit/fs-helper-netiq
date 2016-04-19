IF OBJECT_ID ( 'dbo.KS_dtr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[KS_dtr]
GO




CREATE TRIGGER [dbo].[KS_dtr] ON dbo.KS
WITH ENCRYPTION
FOR DELETE 
AS
DECLARE @mt int, @now int, @stime int, @pidx int
exec master..nqp_dtrig_try 'KS', @pidx output, @stime output
EXEC master..nq_time @mt out
EXEC master..nq_now @now out

INSERT dbo.KSHistory (KSID, Name, Operation, UserID, LogTime, VersID, BuildID, SourceID, LogComment, ModificationTime)
	SELECT KSID, Name, 'Delete', SUSER_SID(), @now, VersID, BuildID, SourceID, 'KS Deleted!', @mt 
		FROM deleted
UPDATE dbo.VirtualKS
 SET ModificationTime = @mt
  FROM dbo.VirtualKS V, deleted D
   WHERE D.VirtualKSID = V.VirtualKSID
UPDATE V2
 SET ModificationTime = @mt
  FROM dbo.VirtualKS V, deleted D, dbo.VirtualKS V2
   WHERE D.VirtualKSID = V.VirtualKSID
   AND V.ParentVKSID = V2.VirtualKSID

exec master..nqp_dtrig_done @pidx, @stime


GO


