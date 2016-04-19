IF OBJECT_ID ( 'dbo.CC_ViewHierarchy_utr2', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[CC_ViewHierarchy_utr2]
GO




CREATE TRIGGER [dbo].[CC_ViewHierarchy_utr2] ON dbo.ViewHierarchy 
WITH ENCRYPTION
FOR UPDATE
AS
DECLARE @myrowcount int
DECLARE @myerror int
DECLARE @ASSERT int
SET @ASSERT = 1
DECLARE @viewid int
SET @viewid = NULL
DECLARE @localmgid int
DECLARE @rc int
DECLARE @vsgid int
DECLARE @type int
DECLARE @mt int
EXEC master..nq_time @mt output

IF NOT EXISTS (SELECT 1 FROM inserted i, dbo.ViewServerObject vso
	WHERE i.ViewID = vso.ViewID
	AND i.ObjID = vso.SrvObjID 
	AND vso.Status & 0x08000000 = 0)
BEGIN
	RETURN
END


        
        
        
        INSERT INTO dbo.CC_ViewWithServerMembershipChange
	        SELECT DISTINCT inserted.ViewID FROM inserted
	        WHERE inserted.Status & 0x08000000 = 0
	        AND NOT EXISTS (SELECT 1 FROM dbo.CC_ViewWithServerMembershipChange vsmc 
				        WHERE inserted.ViewID = vsmc.ViewID)
        IF (@@ERROR <> 0)
        BEGIN
	        RAISERROR('CC_ViewHierarchy_utr2: insert into CC_ViewWithServerMembershipChange failed 3.',
		        18,-1)
	        ROLLBACK TRANSACTION
        END


IF NOT EXISTS (SELECT 1 FROM inserted i, deleted d, CC_MGMember m
	WHERE i.ObjID = m.VSGID
	AND m.Type = 1
	AND i.ViewID = d.ViewID
	AND i.ObjID = d.ObjID
	AND i.ParentObjID <> d.ParentObjID)
BEGIN
	RETURN
END

CREATE TABLE #members (LocalMGID int, VSGID int, Type int)

INSERT INTO #members
	SELECT LocalMGID, VSGID, Type 
	FROM inserted i, deleted d, dbo.CC_MGMember m
	WHERE i.ObjID = m.VSGID
	AND m.Type = 1
	AND i.ViewID = d.ViewID
	AND i.ObjID = d.ObjID
	AND i.ParentObjID <> d.ParentObjID
IF (@@ROWCOUNT = 0)
BEGIN
	RAISERROR('CC_ViewHierarchy_utr2: Could not find server groups being relocated.',18,-1)
	ROLLBACK TRANSACTION
	RETURN
END

DECLARE memcursorCC_ViewServerObject_dtr CURSOR FOR SELECT LocalMGID, VSGID, Type FROM #members
OPEN memcursorCC_ViewServerObject_dtr
FETCH NEXT FROM memcursorCC_ViewServerObject_dtr INTO @localmgid, @vsgid, @type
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
	FETCH NEXT FROM memcursorCC_ViewServerObject_dtr INTO @localmgid, @vsgid, @type
END

RETURN


GO


