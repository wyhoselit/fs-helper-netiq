IF OBJECT_ID ( 'dbo.CC_ViewServerObject_iutr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[CC_ViewServerObject_iutr]
GO




CREATE TRIGGER [dbo].[CC_ViewServerObject_iutr] ON dbo.ViewServerObject 
WITH ENCRYPTION
FOR INSERT, UPDATE
AS
DECLARE @myrowcount int
DECLARE @myerror int
DECLARE @ASSERT int
SET @ASSERT = 1
DECLARE @viewid int
SET @viewid = NULL
DECLARE @mt int
EXEC master..nq_time @mt output

IF EXISTS (SELECT 1 FROM inserted WHERE MachObjID IS NULL)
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

IF NOT EXISTS (SELECT 1 FROM deleted) 
BEGIN
	

	INSERT INTO dbo.CC_ViewWithServerMembershipChange
		SELECT DISTINCT inserted.ViewID FROM inserted
		WHERE NOT EXISTS (SELECT 1 FROM dbo.CC_ViewWithServerMembershipChange vsmc 
					WHERE inserted.ViewID = vsmc.ViewID)
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('CC_ViewServerObject_iutr: insert into CC_ViewWithServerMembershipChange failed.',
			18,-1)
		ROLLBACK TRANSACTION
	END
	RETURN
END



IF UPDATE(Status)
BEGIN
	IF 	EXISTS (SELECT 1 FROM deleted d, inserted i
				WHERE d.ViewID = i.ViewID
				AND d.SrvObjID = i.SrvObjID
				AND d.MachObjID IS NOT NULL
				AND i.MachObjID IS NOT NULL
				AND d.Status & 0x08000000 = 0
	    			AND i.Status & 0x08000000 <> 0)
		
	BEGIN
		
		UPDATE dbo.CC_ManagementGroup
			SET MGServerRepopulationNeeded = 1
			FROM deleted d, inserted i, dbo.CC_MGMember mb, dbo.CC_ManagementGroup mg
			WHERE d.ViewID = mb.VSGID
			AND mb.Type = 0
			AND mb.LocalMGID = mg.LocalMGID
			AND d.ViewID = i.ViewID
			AND d.SrvObjID = i.SrvObjID
			AND d.MachObjID IS NOT NULL
			AND i.MachObjID IS NOT NULL
			AND d.Status & 0x08000000 = 0
	    		AND i.Status & 0x08000000 = 1
		SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
		IF (@myerror <> 0)
		BEGIN
			RAISERROR('CC_ViewServerObject_iutr: Failed to SET MGServerRepopulationNeeded = 1 in  dbo.CC_ManagementGroup.', 18,-1)
			ROLLBACK TRANSACTION
			RETURN
		END
		IF (@myrowcount <> 0 AND @ASSERT = 1) 
		BEGIN
			RAISERROR('CC_ViewServerObject_iutr: SET MGServerRepopulationNeeded = 1 in dbo.CC_ManagementGroup for %d MGs.', 10,-1, @myrowcount)
		END
	END
END




INSERT INTO dbo.CC_ViewWithServerMembershipChange
	SELECT DISTINCT inserted.ViewID FROM inserted
	WHERE inserted.Status & 0x08000000 <> 0
	AND NOT EXISTS (SELECT 1 FROM dbo.CC_ViewWithServerMembershipChange vsmc 
				WHERE inserted.ViewID = vsmc.ViewID)
	
	
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_ViewServerObject_iutr: insert into CC_ViewWithServerMembershipChange failed 3.',
		18,-1)
	ROLLBACK TRANSACTION
END
RETURN


GO


