IF OBJECT_ID ( 'dbo.CC_Views_dtr2', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[CC_Views_dtr2]
GO




CREATE TRIGGER [dbo].[CC_Views_dtr2] ON dbo.Views 
WITH ENCRYPTION
FOR DELETE 
AS
DECLARE @myrowcount int
SET @myrowcount = @@ROWCOUNT
DECLARE @viewid int
SELECT @viewid = ViewID FROM deleted
DECLARE @ASSERT int
DECLARE @localmgid int
DECLARE @vsgid int
DECLARE @type int
DECLARE @mt int
DECLARE @rc int
EXEC master..nq_time @mt output

SET @ASSERT = 1
IF (@ASSERT > 1)
BEGIN
	RAISERROR('CC_Views_dtr2: @@Rowcount = %d.',10,-1, @myrowcount)
	RAISERROR('CC_Views_dtr2: @viewid = %d.',10,-1, @viewid)
END
IF (@myrowcount=0) RETURN
IF (@myrowcount>1)
BEGIN
  RAISERROR('CC_Views_dtr2: Unexpected DELETE dbo.Views @@Rowcount (%d).',18,-1, @myrowcount)
  ROLLBACK TRANSACTION
END

IF EXISTS (SELECT 1 FROM deleted WHERE Status & 0x01000000 = 0) 
BEGIN
	UPDATE dbo.CC_CMLastModFetchTime
	        SET ModificationTime = @mt
	        WHERE CacheManagerID = 0
	        AND TableName = 'ViewServerObject'
        IF (@@ERROR <> 0)
        BEGIN
	        ROLLBACK TRANSACTION
	        RETURN
        END
END

IF NOT EXISTS (SELECT 1 FROM dbo.CC_MGMember WHERE VSGID = @viewid AND Type = 0)
BEGIN
	RETURN
END

DELETE dbo.CC_ViewCCSG_Modtime 
	WHERE VSGID = @viewid
	AND Type = 0
IF (@ASSERT > 0 AND @@ROWCOUNT <> 1)
BEGIN
  RAISERROR('CC_Views_dtr2: Unexpected %d rows in  dbo.CC_ViewCCSG_Modtime with VSGID = %d.',18,-1, @myrowcount, @viewid)
  ROLLBACK TRANSACTION
  RETURN
END

CREATE TABLE #members (LocalMGID int, VSGID int, Type int)

INSERT INTO #members
	SELECT LocalMGID, VSGID, Type FROM dbo.CC_MGMember
	WHERE VSGID = @viewid
	AND Type = 0
IF (@@ROWCOUNT = 0)
BEGIN
	RAISERROR('CC_Views_dtr2: Could not find MG containing @viewid (%d).',18,-1, @viewid)
	ROLLBACK TRANSACTION
	RETURN
END

DECLARE memcursor CURSOR FOR SELECT LocalMGID, VSGID, Type FROM #members
OPEN memcursor
FETCH NEXT FROM memcursor INTO @localmgid, @vsgid, @type
WHILE (@@FETCH_STATUS = 0)
BEGIN
	EXEC @rc = dbo.CC_RemoveAMemberFromMG @localmgid, @vsgid, @type
	IF (@rc <> 0 OR @@ERROR <> 0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION
		RETURN
	END
	INSERT INTO dbo.CC_OCDeletedMGMember (LocalMGID, VSGID, Type, DeleteTime)
		VALUES (@localmgid, @vsgid, @type, @mt)
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION
		RETURN
	END
	
	EXEC @rc = dbo.CC_RemoveAMemberFromMG @localmgid, -1, @type
	IF (@rc <> 0 OR @@ERROR <> 0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION
		RETURN
	END
	FETCH NEXT FROM memcursor INTO @localmgid, @vsgid, @type
END
DEALLOCATE memcursor


GO


