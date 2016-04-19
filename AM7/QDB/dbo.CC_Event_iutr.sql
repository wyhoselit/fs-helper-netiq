IF OBJECT_ID ( 'dbo.CC_Event_iutr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[CC_Event_iutr]
GO


CREATE TRIGGER [dbo].[CC_Event_iutr] ON dbo.Event
WITH ENCRYPTION
FOR INSERT, UPDATE
AS
IF (@@ROWCOUNT=0) RETURN
IF NOT UPDATE(Status) RETURN

DECLARE @mt int
EXEC master..nq_time @mt output

UPDATE dbo.Object
  SET ModificationTime=@mt 
  FROM inserted i, dbo.Object o
  WHERE i.RootSrvObjID = o.ObjID
  AND o.Status & 0x08000000 = 0	
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_Event_iutr: UPDATE dbo.Object failed.', 18,-1)
	ROLLBACK TRANSACTION
END


RETURN


GO


