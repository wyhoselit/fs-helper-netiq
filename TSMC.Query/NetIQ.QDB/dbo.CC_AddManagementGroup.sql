IF OBJECT_ID ( 'dbo.CC_AddManagementGroup', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_AddManagementGroup]
GO







CREATE PROCEDURE [dbo].[CC_AddManagementGroup] @mgguid uniqueidentifier, 
	@mgname varchar(255), @datasourcename varchar(255), 
	@eventfiltertype int, @jobfiltertype int
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @mt int, @stime int, @pidx int
DECLARE @localmgid int
DECLARE @oldmgname varchar(255)
DECLARE @olddatasourcename varchar(255)
DECLARE @oldeventfiltertype int
DECLARE @oldjobfiltertype int
DECLARE @cachemanagerid int
DECLARE @rc int
DECLARE @ASSERT int

DECLARE @isAdmin int
SET @isAdmin = 0
EXEC @isAdmin = dbo.ifadmin
IF (@isAdmin <> 1)
BEGIN
	RAISERROR('CC_AddManagementGroup: You need to be an admin.',18,-1)
	RETURN -1
END

SET @ASSERT = 1
SET @rc = -1
SET @cachemanagerid = 0

EXEC master..nq_time @mt output
exec master..nqp_sp_try 'CC_AddManagementGroup', @pidx output, @stime output

BEGIN TRANSACTION

IF EXISTS (SELECT 1 FROM dbo.CC_ManagementGroup WHERE MGGUID = @mgguid)
BEGIN
	SELECT @localmgid = LocalMGID, @oldmgname = MGName,
		@oldeventfiltertype = EventFilterType, @oldjobfiltertype = JobFilterType
		FROM dbo.CC_ManagementGroup
		WHERE MGGUID = @mgguid
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('CC_AddManagementGroup: failed to SELECT CC_ManagementGroup %s.',18,-1, @mgname)
		SET @rc = -1
		GOTO ERROROUT
	END

	SELECT @olddatasourcename = ValueStr FROM dbo.CC_Parameter WHERE ParamName = 'DataSourceName'

	IF (@@ERROR <> 0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('CC_AddManagementGroup: failed to SELECT @olddatasourcename = ValueStr FROM dbo.CC_Parameter WHERE ParamName...',
			18,-1)
		RETURN -1
	END
	IF (@olddatasourcename IS NULL)
	BEGIN
		IF (@datasourcename IS NULL)
		BEGIN
			exec master..nqp_sp_error @pidx
			RAISERROR('CC_AddManagementGroup: @olddatasourcename and @datasourcename cannot be both NULL.',
				18,-1)
			RETURN -1
		END	
		exec @rc = dbo.CC_SetDataSourceName @datasourcename
		IF (@rc <> 0 OR @@ERROR <> 0)
		BEGIN
			exec master..nqp_sp_error @pidx
			RAISERROR('CC_AddManagementGroup: failed to dbo.SetDataSourceName @datasourcename %s.',
				18,-1, @datasourcename)
			RETURN -1
		END
	END
	ELSE
	BEGIN
		IF (@datasourcename IS NOT NULL AND @datasourcename <> @olddatasourcename)
		BEGIN
			RAISERROR('CC_AddManagementGroup: @datasourcename (%s) <> @olddatasourcename (%s) for CC_ManagementGroup %s.',
				18,-1, @datasourcename, @olddatasourcename, @mgname)
			SET @rc = -1
			GOTO ERROROUT
		END
		SET @datasourcename = @olddatasourcename
	END

	UPDATE dbo.CC_ManagementGroup
		SET	MGName = @mgname,
			EventFilterType = @eventfiltertype,
			JobFilterType = @jobfiltertype
			
		WHERE MGGUID = @mgguid
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('CC_AddManagementGroup: failed to update CC_ManagementGroup %s with @eventfiltertype=%d, @jobfiltertype=%d',
			18,-1, @oldmgname, @eventfiltertype, @jobfiltertype)
		SET @rc = -1
		GOTO ERROROUT
	END

	IF (@eventfiltertype <> @oldeventfiltertype)
	BEGIN
		UPDATE dbo.CC_CMMGLastRetrievalTime_Event
			SET FullRetrievalRequired_Event = 1
			WHERE LocalMGID = @localmgid 
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('CC_AddManagementGroup: failed to update CC_ManagementGroup %s with new @eventfiltertype=%d.',
				18,-1, @oldmgname, @eventfiltertype)
			SET @rc = -1
			GOTO ERROROUT
		END
	END

	IF (@jobfiltertype <> @oldjobfiltertype)
	BEGIN
		UPDATE dbo.CC_CMMGLastRetrievalTime_Job
			SET FullRetrievalRequired_Job = 1
			WHERE LocalMGID = @localmgid 
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('CC_AddManagementGroup: failed to update CC_ManagementGroup %s with new @jobfiltertype=%d.',
				18,-1, @oldmgname, @jobfiltertype)
			SET @rc = -1
			GOTO ERROROUT
		END
	END

END
ELSE
BEGIN
	INSERT INTO dbo.CC_ManagementGroup (MGGUID, MGName,
		EventFilterType, JobFilterType)
		VALUES (@mgguid, @mgname, @eventfiltertype, @jobfiltertype)
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('CC_AddManagementGroup: failed to insert CC_ManagementGroup %s, with @eventfiltertype=%d, @jobfiltertype=%d',18,-1, @mgname,  @eventfiltertype, @jobfiltertype)
		SET @rc = -1
		GOTO ERROROUT
	END

	SELECT @localmgid = LocalMGID, @oldmgname = MGName,
		@oldeventfiltertype = EventFilterType, @oldjobfiltertype = JobFilterType
		FROM dbo.CC_ManagementGroup
		WHERE MGGUID = @mgguid
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('CC_AddManagementGroup: failed to SELECT CC_ManagementGroup %s.',18,-1, @mgname)
		SET @rc = -1
		GOTO ERROROUT
	END

	INSERT INTO dbo.CC_CMMGLastRetrievalTime_Server (LocalMGID, CacheManagerID,
		LastRetrievalTime_Server,
		FullRetrievalRequired_Server,
		MyLastVSGModRefreshTime_Server)
		VALUES (@localmgid, @cachemanagerid, 0,1,0) 
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('CC_AddManagementGroup: INSERT to CC_CMMGLastRetrievalTime_Server failed (%d)',
			18,-1, @localmgid)
		SET @rc = -1
		GOTO ERROROUT
	END

	INSERT INTO dbo.CC_CMMGLastRetrievalTime_Event (LocalMGID, CacheManagerID,
		LastRetrievalTime_Event,
		FullRetrievalRequired_Event,
		MyLastVSGModRefreshTime_Event)
		VALUES (@localmgid, @cachemanagerid, 0,1,0) 
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('CC_AddManagementGroup: INSERT to CC_CMMGLastRetrievalTime_Event failed (%d)',
			18,-1, @localmgid)
		SET @rc = -1
		GOTO ERROROUT
	END

	INSERT INTO dbo.CC_CMMGLastRetrievalTime_ObjType (LocalMGID, CacheManagerID,
		LastRetrievalTime_ObjType,
		FullRetrievalRequired_ObjType,
		MyLastVSGModRefreshTime_ObjType)
		VALUES (@localmgid, @cachemanagerid, 0,1,0) 
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('CC_AddManagementGroup: INSERT to CC_CMMGLastRetrievalTime_ObjType failed, @localmgid(%d)',
			18,-1, @localmgid)
		SET @rc = -1
		GOTO ERROROUT
	END

	INSERT INTO dbo.CC_CMMGLastRetrievalTime_Job (LocalMGID, CacheManagerID,
		LastRetrievalTime_Job,
		FullRetrievalRequired_Job,
		MyLastVSGModRefreshTime_Job)
		VALUES (@localmgid, @cachemanagerid, 0,1,0) 
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('CC_AddManagementGroup: INSERT to CC_CMMGLastRetrievalTime_Job failed (%d)',
			18,-1, @localmgid)
		SET @rc = -1
		GOTO ERROROUT
	END
END

OKOUT:
IF (@ASSERT = 1)
BEGIN
        EXEC @rc = dbo.CC_verifyMG 'CC_AddManagementGroup'
        IF (@rc <> 0 OR @@ERROR <> 0 OR @rc IS NULL)
        BEGIN
	        if (@rc IS NULL OR @rc = 0)
	        BEGIN
		        SET @rc = -1
	        END
	        GOTO ERROROUT
        END
END
COMMIT TRANSACTION
exec master..nqp_sp_done @pidx, @stime
RETURN 0

ERROROUT:
ROLLBACK TRANSACTION
exec master..nqp_sp_error @pidx
RETURN @rc


GO


