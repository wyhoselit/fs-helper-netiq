IF OBJECT_ID ( 'dbo.CC_SGServerObject_utr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[CC_SGServerObject_utr]
GO


CREATE TRIGGER [dbo].[CC_SGServerObject_utr] ON dbo.CC_SGServerObject 
WITH ENCRYPTION
FOR UPDATE 
AS
DECLARE @myerror int
DECLARE @myrowcount int
SET @myrowcount = @@ROWCOUNT
IF (@myrowcount = 0) RETURN
DECLARE @ASSERT int
SET @ASSERT = 1
DECLARE @mt int
DECLARE @rc int
IF (@ASSERT = 1) 
	RAISERROR('CC_SGServerObject_utr: @myrowcount is %d.', 10,-1, @myrowcount)

EXEC master..nq_time @mt output




IF UPDATE(Status) 
	
	
	
	
BEGIN
	UPDATE dbo.CC_ManagementGroup
		SET MGServerRepopulationNeeded = 1
		FROM deleted d, dbo.CC_MGMember mb, dbo.CC_ManagementGroup mg
		WHERE d.SGObjID = mb.VSGID
		AND mb.Type = 1
		AND mb.LocalMGID = mg.LocalMGID
		AND mg.MGServerRepopulationNeeded = 0
	SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
	IF (@myerror <> 0)
	BEGIN
		RAISERROR('CC_SGServerObject_utr: Failed to SET MGServerRepopulationNeeded = 1 in  dbo.CC_ManagementGroup.', 18,-1)
		ROLLBACK TRANSACTION
		RETURN
	END
	IF (@myrowcount <> 0 AND @ASSERT = 1) 
	BEGIN
		RAISERROR('CC_SGServerObject_utr: SET MGServerRepopulationNeeded = 1 in dbo.CC_ManagementGroup for %d MGs.', 10,-1, @myrowcount)
	END
END
RETURN


GO


