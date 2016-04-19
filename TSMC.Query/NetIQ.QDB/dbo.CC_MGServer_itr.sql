IF OBJECT_ID ( 'dbo.CC_MGServer_itr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[CC_MGServer_itr]
GO


CREATE TRIGGER [dbo].[CC_MGServer_itr] ON dbo.CC_MGServer 
WITH ENCRYPTION
FOR INSERT
AS
DECLARE @mt int
EXEC master..nq_time @mt output
declare @myerror int
declare @myrowcount int
UPDATE dbo.CC_MGServer
	SET ModificationTime = @mt
	FROM dbo.CC_MGServer s, inserted
	WHERE s.LocalMGID = inserted.LocalMGID 
	AND s.SrvObjID = inserted.SrvObjID
SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
IF (@myerror <> 0) 
BEGIN
      RAISERROR('CC_MGServer_itr: Failed to update ModificationTime. @@ERROR = %d, @@ROWCOUNT (%d).',18,-1, @myerror, @myrowcount)
      ROLLBACK TRANSACTION
END


GO


