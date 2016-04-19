IF OBJECT_ID ( 'dbo.MonitoringPolicy_itr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[MonitoringPolicy_itr]
GO


CREATE TRIGGER [dbo].[MonitoringPolicy_itr] ON dbo.MonitoringPolicy
WITH ENCRYPTION
FOR INSERT
AS
DECLARE @stime int, @pidx int
DECLARE @mt int
exec master..nqp_iutrig_try 'MonitoringPolicy', @pidx output, @stime output
EXEC master..nq_time @mt output
UPDATE dbo.Object
 SET Status = Status | 0x40000000,
     ModificationTime = @mt
  FROM inserted A, dbo.Object B
   WHERE A.ObjID = B.ObjID

exec master..nqp_iutrig_done @pidx, @stime


GO


