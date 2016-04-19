IF OBJECT_ID ( 'dbo.CC_Job_iutr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[CC_Job_iutr]
GO


CREATE TRIGGER [dbo].[CC_Job_iutr] ON dbo.Job
WITH ENCRYPTION
FOR INSERT, UPDATE
AS
IF (@@ROWCOUNT=0) RETURN
IF NOT UPDATE(Status) RETURN

DECLARE @mt int
EXEC master..nq_time @mt output

UPDATE dbo.Object
  SET ModificationTime=@mt 
  FROM inserted i, dbo.JobObject jo, dbo.Object o
  WHERE i.JobID = jo.JobID
  AND jo.Status & 0x08000000 = 0
  AND jo.RootSrvObjID = o.ObjID
  AND o.Status & 0x08000000 = 0	
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_Job_iutr: UPDATE dbo.Object failed.',
		18,-1)
	ROLLBACK TRANSACTION
END





RETURN


GO


