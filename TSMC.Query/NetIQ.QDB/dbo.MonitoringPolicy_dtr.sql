IF OBJECT_ID ( 'dbo.MonitoringPolicy_dtr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[MonitoringPolicy_dtr]
GO


CREATE TRIGGER [dbo].[MonitoringPolicy_dtr] ON dbo.MonitoringPolicy
WITH ENCRYPTION
FOR DELETE
AS
DECLARE @stime int, @pidx int
DECLARE @mt int
exec master..nqp_iutrig_try 'MonitoringPolicy', @pidx output, @stime output
EXEC master..nq_time @mt output
UPDATE dbo.Object
 SET Status = CASE WHEN Status | 0x40000000 = 0x40000000 THEN Status ^ 0x40000000 ELSE Status END,
     ModificationTime = @mt 
  FROM deleted A, dbo.Object B
   WHERE A.ObjID = B.ObjID
UPDATE dbo.Object
 SET Status = Status | 0x40000000,
     ModificationTime = @mt 
  FROM deleted A, dbo.Object B, dbo.MonitoringPolicy C
   WHERE A.ObjID = B.ObjID
   AND A.ObjID = C.ObjID
   AND B.ObjID = C.ObjID
exec master..nqp_iutrig_done @pidx, @stime


GO


