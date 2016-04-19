IF OBJECT_ID ( 'dbo.CC_demigod', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_demigod]
GO




CREATE PROCEDURE [dbo].[CC_demigod] @cachemanagername nvarchar(256), @unregister int = 0
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @isAdmin int
SET @isAdmin = 0
EXEC @isAdmin = dbo.ifadmin
IF (@isAdmin <> 1)
BEGIN
	RAISERROR('CC_demigod: You need to be an admin.',18,-1)
	RETURN -1
END


DECLARE @myerror int
DECLARE @myrowcount int
DECLARE @curname nvarchar(256)

SELECT @curname = Name FROM dbo.CC_CacheManager (NOLOCK) WHERE Name <> @cachemanagername
SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
IF (@myerror <> 0)
BEGIN
	RAISERROR('CC_demigod: failed to SELECT @curname = Name FROM dbo.CC_CacheManager (NOLOCK) WHERE Name <> @cachemanagername(%s).',18,-1, @cachemanagername)
	RETURN -1
END
IF (@myrowcount > 0 AND @unregister <> 1) 
BEGIN
	RAISERROR('CC_demigod: Cache Manager(%s) has connected to this QDB; failed for new CM(%s)',18,-1, @curname, @cachemanagername)
	RETURN -1
END


DELETE FROM dbo.CC_CacheManager
		

IF (@unregister = 0)  
BEGIN
	INSERT INTO dbo.CC_CacheManager (Name, Status, Description) VALUES (@cachemanagername, 0, NULL)
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('CC_demigod: failed to INSERT INTO dbo.CC_CacheManager (Name, Status, Description) VALUES (@cachemanagername(%s), 0, NULL).',18,-1, @cachemanagername)
		RETURN -1
	END
	
	IF (NOT EXISTS(SELECT 1 FROM dbo.MPropertyLastSync WHERE UPPER(TableName) = N'MPROPERTY'))
	BEGIN
		INSERT INTO dbo.MPropertyLastSync(TableName,LastMarkQDB,ModTime) values (N'MProperty',0x0000000000000000,GETUTCDATE())
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('CC_demigod: failed to INSERT INTO MPropertyLastSync for MProperty',18,-1)
			RETURN -1
		END
	END
	IF (NOT EXISTS(SELECT 1 FROM dbo.MPropertyLastSync WHERE UPPER(TableName) = N'MPROPERTYVALUEINT'))
	BEGIN
		INSERT INTO dbo.MPropertyLastSync(TableName,LastMarkQDB,ModTime) values (N'MPropertyValueInt',0x0000000000000000,GETUTCDATE())
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('CC_demigod: failed to INSERT INTO MPropertyLastSync for MPropertyValueInt',18,-1)
			RETURN -1
		END
	END
	IF (NOT EXISTS(SELECT 1 FROM dbo.MPropertyLastSync WHERE UPPER(TableName) = N'MPROPERTYVALUESTRING'))
	BEGIN
		INSERT INTO dbo.MPropertyLastSync(TableName,LastMarkQDB,ModTime) values (N'MPropertyValueString',0x0000000000000000,GETUTCDATE())
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('CC_demigod: failed to INSERT INTO MPropertyLastSync for MPropertyValueString',18,-1)
			RETURN -1
		END
	END
	IF (NOT EXISTS(SELECT 1 FROM dbo.MPropertyLastSync WHERE UPPER(TableName) = N'MPROPERTYVALUEFLOAT'))
	BEGIN
		INSERT INTO dbo.MPropertyLastSync(TableName,LastMarkQDB,ModTime) values (N'MPropertyValueFloat',0x0000000000000000,GETUTCDATE())
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('CC_demigod: failed to INSERT INTO MPropertyLastSync for MPropertyValueFloat',18,-1)
			RETURN -1
		END
	END
	IF (NOT EXISTS(SELECT 1 FROM dbo.MPropertyLastSync WHERE UPPER(TableName) = N'MPROPERTYVALUEDATETIME'))
	BEGIN
		INSERT INTO dbo.MPropertyLastSync(TableName,LastMarkQDB,ModTime) values (N'MPropertyValueDatetime',0x0000000000000000,GETUTCDATE())
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('CC_demigod: failed to INSERT INTO MPropertyLastSync for MPropertyValueDatetime',18,-1)
			RETURN -1
		END
	END
	IF (NOT EXISTS(SELECT 1 FROM dbo.MPropertyLastSync WHERE UPPER(TableName) = N'MPROPERTYVALUETEXT'))
	BEGIN
		INSERT INTO dbo.MPropertyLastSync(TableName,LastMarkQDB,ModTime) values (N'MPropertyValueText',0x0000000000000000,GETUTCDATE())
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('CC_demigod: failed to INSERT INTO MPropertyLastSync for MPropertyValueText',18,-1)
			RETURN -1
		END
	END
	IF (NOT EXISTS(SELECT 1 FROM dbo.MPropertyLastSync WHERE UPPER(TableName) = N'MPROPERTYVALUEBINARY'))
	BEGIN
		INSERT INTO dbo.MPropertyLastSync(TableName,LastMarkQDB,ModTime) values (N'MPropertyValueBinary',0x0000000000000000,GETUTCDATE())
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('CC_demigod: failed to INSERT INTO MPropertyLastSync for MPropertyValueBinary',18,-1)
			RETURN -1
		END
	END
	
	
	IF (NOT EXISTS(SELECT 1 FROM dbo.MPropertyLastSync WHERE UPPER(TableName) = N'PARAMETEROVERRIDES'))
	BEGIN
		INSERT INTO dbo.MPropertyLastSync(TableName,LastMarkQDB,ModTime) values (N'ParameterOverrides',0x0000000000000000,GETUTCDATE())
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('CC_demigod: failed to INSERT INTO MPropertyLastSync for ParameterOverrides',18,-1)
			RETURN -1
		END
	END
END


UPDATE dbo.MPropertyLastSync SET LastMarkQDB = 0x0000000000000000
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_demigod: failed to update MPropertyLastSync',18,-1)
	RETURN -1
END
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'CC_demigod', @pidx output, @stime output
DECLARE @ASSERT int
SET @ASSERT = 1 
DECLARE @rc int
SET @rc = 0




	IF EXISTS (SELECT 1 FROM [dbo].[CC_CMLastModFetchTime] WHERE TableName = 'JobObject')
	BEGIN
		DELETE FROM CC_CMLastModFetchTime WHERE TableName = 'JobObject'
	END
	IF EXISTS (SELECT 1 FROM [dbo].[CC_CMLastModFetchTime] WHERE TableName = 'licensekey')
	BEGIN
		DELETE FROM CC_CMLastModFetchTime WHERE TableName = 'licensekey'
	END
	INSERT INTO [dbo].[CC_CMLastModFetchTime] VALUES (0, 'JobObject', 0, 0, 0, 0)
	INSERT INTO [dbo].[CC_CMLastModFetchTime] VALUES (0, 'licensekey', 0, 0, 0, 0)

	IF EXISTS (SELECT 1 FROM [dbo].[CC_CMLastModFetchTime] WHERE TableName = 'ObjectContent')
	BEGIN
		DELETE FROM CC_CMLastModFetchTime WHERE TableName = 'ObjectContent'
	END
	INSERT INTO [dbo].[CC_CMLastModFetchTime] VALUES (0, 'ObjectContent', 0, 0, 0, 0)
	
	
	IF EXISTS (SELECT 1 FROM [dbo].[CC_CMLastModFetchTime] WHERE TableName = 'Computer')
	BEGIN
		DELETE FROM CC_CMLastModFetchTime WHERE TableName = 'Computer'
	END
	INSERT INTO [dbo].[CC_CMLastModFetchTime] VALUES (0, 'Computer', 0, 0, 0, 0)


DELETE FROM dbo.CC_CMMGLastRetrievalTime_Server
DELETE FROM dbo.CC_CMMGLastRetrievalTime_Event
DELETE FROM dbo.CC_CMMGLastRetrievalTime_Job
DELETE FROM dbo.CC_CMMGLastRetrievalTime_ObjType
DELETE FROM dbo.CC_CMMGLastRetrievalTimeProfile
DELETE FROM dbo.CC_CommandExecuted
DELETE FROM dbo.CC_FetchTrace
DELETE FROM dbo.CC_ViewCCSG_Modtime
DELETE FROM dbo.CC_SGServerObject
DELETE FROM dbo.CC_RefreshTime
	INSERT INTO [dbo].[CC_RefreshTime] VALUES (0,0,0,0)
DELETE FROM dbo.CC_Parameter
	INSERT INTO dbo.CC_Parameter (ParamID, ParamName, ValueInt) VALUES (8000, 'FETCHTRACE_EVENT', 0)
DELETE FROM dbo.CC_MGServer
DELETE FROM dbo.CC_MPCCMPMapping
DELETE FROM dbo.CC_MonitoringPolicy 
DELETE FROM dbo.CC_MGMember
DELETE dbo.CC_ManagementGroup
DELETE FROM dbo.CC_OCDeletedMGMember
DELETE FROM dbo.CC_SrvEventJobCount
DELETE FROM dbo.CCSMV_ServerForTree
DELETE FROM dbo.CC_ViewWithServerMembershipChange
IF (@ASSERT = 1)
BEGIN
        EXEC @rc = dbo.CC_verifyMG 'CC_demigod'
        IF (@rc <> 0 OR @@ERROR <> 0 OR @rc IS NULL)
        BEGIN
	        if (@rc IS NULL OR @rc = 0)
	        BEGIN
		        SET @rc = -1
	        END
        END
END


EXEC @rc = dbo.CC_UpholdCCMP
IF (@rc <> 0 OR @@ERROR <> 0 OR @rc IS NULL)
BEGIN
        if (@rc IS NULL OR @rc = 0)
        BEGIN
	        SET @rc = -1
        END
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


