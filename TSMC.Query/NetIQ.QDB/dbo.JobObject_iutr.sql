IF OBJECT_ID ( 'dbo.JobObject_iutr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[JobObject_iutr]
GO


CREATE TRIGGER [dbo].[JobObject_iutr] ON dbo.JobObject 
WITH ENCRYPTION
FOR INSERT,UPDATE 
AS
IF (@@ROWCOUNT=0) RETURN
DECLARE @mt int, @stime int, @pidx int
exec master..nqp_iutrig_try 'JobObject', @pidx output, @stime output
EXEC master..nq_time @mt output
UPDATE dbo.JobObject
  SET ModificationTime=@mt
  FROM dbo.JobObject J WITH (index=1), inserted A
  WHERE J.JobID=A.JobID AND J.TargetObjID=A.TargetObjID
UPDATE dbo.modtime
  SET ins_upt=CASE WHEN @mt>ins_upt THEN @mt ELSE ins_upt END
  WHERE tabid=12 
IF UPDATE(Status)
  UPDATE dbo.modtime
    SET del=CASE WHEN @mt>del THEN @mt ELSE del END
    WHERE tabid=12 
exec master..nqp_iutrig_done @pidx, @stime


GO


