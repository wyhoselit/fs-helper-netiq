IF OBJECT_ID ( 'dbo.Job_iutr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[Job_iutr]
GO


CREATE TRIGGER [dbo].[Job_iutr] ON dbo.Job 
WITH ENCRYPTION
FOR INSERT, UPDATE
AS
IF (@@ROWCOUNT=0) RETURN
DECLARE @mt int, @stime int, @pidx int, @jobid int 
exec master..nqp_iutrig_try 'Job', @pidx output, @stime output 
EXEC master..nq_time @mt output



IF UPDATE(QDW_Flag) AND NOT UPDATE(Status) 
BEGIN
  exec master..nqp_iutrig_done @pidx, @stime
  RETURN
END 

UPDATE dbo.Job
  SET ModificationTime=@mt, QDW_Flag = NULL
  FROM dbo.Job J WITH (index=1), inserted A
  WHERE J.JobID = A.JobID

UPDATE dbo.modtime
   SET ins_upt=CASE WHEN @mt>ins_upt THEN @mt ELSE ins_upt END
WHERE tabid=1 



SELECT @jobid=JobID FROM inserted WHERE Status & 0x00000004 = 0x00000004 OR Status & 0x00000008 = 0x00000008 


IF(@jobid IS NOT NULL)
BEGIN
DELETE FROM dbo.EventTransition WHERE JobID = @jobid
END


  exec master..nqp_iutrig_done @pidx, @stime


GO


