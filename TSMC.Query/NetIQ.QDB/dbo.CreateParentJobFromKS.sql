IF OBJECT_ID ( 'dbo.CreateParentJobFromKS', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateParentJobFromKS]
GO


CREATE PROCEDURE [dbo].[CreateParentJobFromKS]
	@vksid int,
	@vjobid int,
	@parentjobid int OUTPUT
WITH ENCRYPTION
AS


DECLARE @counter int
DECLARE @ksname varchar(256)
DECLARE @stime int, @pidx int, @mt int, @now int
DECLARE @privateobjlist varchar(8000)
DECLARE @rc int
DECLARE @versid int
DECLARE @langid int
DECLARE @nq_debug int



exec master..nqp_sp_try 'CreateParentJobFromKS', @pidx output, @stime output
EXEC @rc = dbo.GetGlobalPref 9999 , @nq_debug output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN 
	RAISERROR('failed dbo.GetGlobalPref 9999; @rc %d.', 18, -1, @rc)
	exec master..nqp_sp_error @pidx
	RETURN -1
END

SELECT @counter = COUNT(*) 
	FROM dbo.KS 
	WHERE VirtualKSID = @vksid
IF (@@ERROR<>0)	
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateParentJobFromKS: Error select KS @counter', 18,-1)
	RETURN -1
END
SELECT @versid = MAX(VersID) 
	FROM dbo.KS 
	WHERE VirtualKSID = @vksid
IF (@@ERROR<>0)	
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateParentJobFromKS: Error select KS @versid', 18,-1)
	RETURN -1
END
SELECT @ksname = Name 
	FROM dbo.VirtualKS
	WHERE VirtualKSID = @vksid
IF (@@ERROR<>0)	
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateParentJobFromKS: Error select KS @ksname', 18,-1)
	RETURN -1
END
SELECT @langid = MAX(LangID)
	FROM dbo.KSScript
	WHERE Name = @ksname
	AND VersID = @versid
IF (@@ERROR<>0)	
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateParentJobFromKS: Error select KS @langid', 18,-1)
	RETURN -1
END

BEGIN TRANSACTION CreateParentJobFromKS
SAVE TRANSACTION CreateParentJobFromKS


EXEC @rc = dbo.CreatePrivateObjectXML @ksname, @versid, @privateobjlist OUTPUT
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	ROLLBACK TRANSACTION CreateParentJobFromKS
	COMMIT TRANSACTION CreateParentJobFromKS
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateParentJobFromKS: Error executing CreatePrivateObjectXML', 18,-1)
	RETURN -1
END
SET @parentjobid = 0  

EXEC @rc = dbo.CreateParentJob @parentjobid OUTPUT, @vjobid, @versid, @langid, @ksname, 0, 0,
	2, NULL, NULL, NULL, NULL, @privateobjlist, NULL, 0
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	ROLLBACK TRANSACTION CreateParentJobFromKS
	COMMIT TRANSACTION CreateParentJobFromKS
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateParentJobFromKS: Error executing CreateParentJob', 18,-1)
	RETURN -1
END
IF (@counter > 1)	
BEGIN
	SELECT @versid = MAX(VersID) 
		FROM dbo.KS 
		WHERE VirtualKSID = @vksid
		AND Name = @ksname
		AND VersID <> @versid
	IF (@@ERROR<>0)	
	BEGIN
		ROLLBACK TRANSACTION CreateParentJobFromKS
		COMMIT TRANSACTION CreateParentJobFromKS
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateParentJobFromKS: Error select KS @versid', 18,-1)
		RETURN -1
	END
	SELECT @langid = MAX(LangID)
		FROM dbo.KSScript
		WHERE Name = @ksname 
		AND VersID = @versid
	IF (@@ERROR<>0)	
	BEGIN
		ROLLBACK TRANSACTION CreateParentJobFromKS
		COMMIT TRANSACTION CreateParentJobFromKS
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateParentJobFromKS: Error select KSScript @langid', 18,-1)
		RETURN -1
	END
	EXEC @rc = dbo.CreatePrivateObjectXML @ksname, @versid, @privateobjlist OUTPUT
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION CreateParentJobFromKS
		COMMIT TRANSACTION CreateParentJobFromKS
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateParentJobFromKS: Error executing CreatePrivateObjectXML(2)', 18,-1)
		RETURN -1
	END

	EXEC @rc = dbo.CreateParentJob @parentjobid OUTPUT, @vjobid, @versid, @langid, @ksname, NULL, NULL,
		2, NULL, NULL, NULL, NULL, @privateobjlist, NULL, 0

	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION CreateParentJobFromKS
		COMMIT TRANSACTION CreateParentJobFromKS
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateParentJobFromKS: Error executing CreateParentJob(2)', 18,-1)
		RETURN -1
	END
END

EXEC @rc = dbo.CreateActionFromMonitoringPolicy @parentjobid, @vjobid  
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	ROLLBACK TRANSACTION CreateParentJobFromKS
	COMMIT TRANSACTION CreateParentJobFromKS
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateParentJobFromKS: Error while executing CreateActionFromMonitoringPolicy for ParentJobID = %d, VirtualJobID = %d', 18,-1, @parentjobid, @vjobid)
	RETURN -1
END
IF (@nq_debug = 1)
BEGIN
	EXEC dbo.verifyJob @parentjobid, 'CreateParentJobFromKS'
	IF (@@trancount = 0) 
	BEGIN
		exec master..nqp_sp_error @pidx
		RETURN -1
	END
END
COMMIT TRANSACTION CreateParentJobFromKS
exec master..nqp_sp_done @pidx, @stime

RETURN 0


GO


