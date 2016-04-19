IF OBJECT_ID ( 'dbo.CreateMonitoringPolicy', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateMonitoringPolicy]
GO


CREATE PROCEDURE [dbo].[CreateMonitoringPolicy]
	@objid int,	
	@ksbagid int,
	@numberofretry int = NULL
WITH ENCRYPTION
AS

SET CONCAT_NULL_YIELDS_NULL OFF
SET NOCOUNT ON

DECLARE @vjobid int 
DECLARE @mpid int 
DECLARE @stime int, @pidx int, @mt int, @now int
DECLARE @viewid int
DECLARE @ksbagname varchar(256)
DECLARE @rc int
DECLARE @maxVHModificationTime int
DECLARE @maxKSModificationTime int

exec master..nqp_sp_try 'CreateMonitoringPolicy', @pidx output, @stime output
BEGIN TRANSACTION CreateMonitoringPolicy
SAVE TRANSACTION CreateMonitoringPolicy
SELECT @viewid = ViewID 	
	FROM dbo.ViewHierarchy
	WHERE ObjID = @objid
	AND Status&0x08000000 = 0
IF (@@ERROR<>0) OR (@@ROWCOUNT<>1)
BEGIN
	ROLLBACK TRANSACTION CreateMonitoringPolicy
	COMMIT TRANSACTION CreateMonitoringPolicy
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateMonitoringPolicy: Error in determining ViewID from @objid = %d', 18,-1,@objid)
	RETURN -1
END
IF EXISTS (SELECT * FROM dbo.MonitoringPolicy WHERE VirtualKSID = @ksbagid AND ObjID = @objid)
BEGIN
	ROLLBACK TRANSACTION CreateMonitoringPolicy
	COMMIT TRANSACTION CreateMonitoringPolicy
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateMonitoringPolicy: ViewMonitoringPolicy for viewid = %d, objid=%d, and ksbagid = %d already exists', 18,-1,@viewid, @objid, @ksbagid)
	RETURN -1
END
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION CreateMonitoringPolicy
	COMMIT TRANSACTION CreateMonitoringPolicy
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateMonitoringPolicy: Error in IF EXISTS (SELECT * FROM dbo.MonitoringPolicy WHERE...',
		18,-1)
	RETURN -1
END

IF NOT EXISTS (SELECT * FROM dbo.VirtualKS WHERE VirtualKSID = @ksbagid AND Status & 0x200 = 0x200)	
BEGIN
	ROLLBACK TRANSACTION CreateMonitoringPolicy
	COMMIT TRANSACTION CreateMonitoringPolicy
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateMonitoringPolicy: ksbagid = %d is not a ksbag', 18,-1,@ksbagid)
	RETURN -1
END
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION CreateMonitoringPolicy
	COMMIT TRANSACTION CreateMonitoringPolicy
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateMonitoringPolicy: Error in IF NOT EXISTS (SELECT * FROM dbo.VirtualKS WHERE...',
		18,-1)
	RETURN -1
END


EXEC master..nq_time @mt output
EXEC master..nq_now @now output
INSERT dbo.MonitoringPolicy (ViewID, ObjID, VirtualKSID, ModificationTime, NumberOfRetry, CreateUserID)	
	VALUES (@viewid, @objid, @ksbagid, @mt, @numberofretry, SUSER_SID())
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION CreateMonitoringPolicy
	COMMIT TRANSACTION CreateMonitoringPolicy
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateMonitoringPolicy: Error in inserting into dbo.MontoringPolicy for view/objid=%d and ksbagid=%d', 18,-1,@objid, @ksbagid)
	RETURN -1
END
SET @mpid = @@IDENTITY
IF EXISTS (SELECT * FROM dbo.VirtualJob 
	WHERE VirtualKSID = @ksbagid AND ObjectGroupID = @objid AND MonitoringPolicyID IS NOT NULL)
BEGIN
	ROLLBACK TRANSACTION CreateMonitoringPolicy
	COMMIT TRANSACTION CreateMonitoringPolicy
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateMonitoringPolicy: Severe error, the VirtualJob with view/objid=%d and ksbagid=%d already exists as a MonitoringPolicy', 18,-1,@objid, @ksbagid)
	RETURN -1
END
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION CreateMonitoringPolicy
	COMMIT TRANSACTION CreateMonitoringPolicy
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateMonitoringPolicy: Error in IF EXISTS (SELECT * FROM dbo.VirtualJob...', 18,-1)
	RETURN -1
END


SELECT @ksbagname = Name FROM dbo.VirtualKS WHERE VirtualKSID = @ksbagid
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION CreateMonitoringPolicy
	COMMIT TRANSACTION CreateMonitoringPolicy
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateMonitoringPolicy: Error in SELECT @ksbagname = Name FROM dbo.VirtualKS WHERE VirtualKSID = @ksbagid',
		18,-1)
	RETURN -1
END

INSERT dbo.VirtualJob (Name, Status, ObjectGroupID, CreateUserID, CreationTime, 
	VirtualJobXMLPt, VirtualKSID, MonitoringPolicyID, ModificationTime)
	VALUES (@ksbagname, 1, @objid, SUSER_SID(), @now,
	-1, @ksbagid, @mpid, @mt)
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION CreateMonitoringPolicy
	COMMIT TRANSACTION CreateMonitoringPolicy
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateMonitoringPolicy: Error in inserting into VirtualJob for view/objid=%d and ksbagid=%d', 18,-1,@objid, @ksbagid)
	RETURN -1
END
SET @vjobid = @@IDENTITY 



EXEC @rc = dbo.UpholdMonitoringPolicyForKSBag @ksbagid, 1 
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	ROLLBACK TRANSACTION CreateMonitoringPolicy
	COMMIT TRANSACTION CreateMonitoringPolicy
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateMonitoringPolicy: Error in executing UpholdMonitoringPolicyForKSBag for view/objid=%d and ksbagid=%d', 18,-1,@objid, @ksbagid)
	RETURN -1
END
COMMIT TRANSACTION CreateMonitoringPolicy

UPDATE dbo.Job
	SET Status = (Status | 0x08000000)
	WHERE ParentJobID IS NULL
	AND VirtualJobID = @vjobid
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateMonitoringPolicy: Failed to mark the parent jobs are "deleted" view/objid=%d and ksbagid=%d', 18,-1,@objid, @ksbagid)
	RETURN -1
END

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


