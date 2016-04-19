IF OBJECT_ID ( 'dbo.MetaD_CreateSystemMProperties', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[MetaD_CreateSystemMProperties]
GO


CREATE PROCEDURE [dbo].[MetaD_CreateSystemMProperties]
WITH ENCRYPTION
AS
BEGIN
DECLARE @pidx int,@stime int
DECLARE @pret int
DECLARE @syspropid uniqueidentifier
DECLARE @pname nvarchar(40),@pdesc nvarchar(200)
DECLARE @pIsSystem int,@pIsToBeSynced int,@pIsHidden int,@pIsGUIDEntityID int
DECLARE @pentity int,@pvalue  int,@status int

SET NOCOUNT ON
EXEC master..nqp_sp_try 'MetaD_CreateSystemMProperties', @pidx output, @stime output


SELECT @syspropid = dbo.MetaD_fnGetMPropertyID(N'CreateMachine',N'Computer')
IF (@syspropid IS NULL)
BEGIN
	SELECT @syspropid = N'097E26B0-E539-42FB-8EB2-43894F2B1B38'
	SET @pname = N'CreateMachine'
	SET @pdesc = N'createmachine system property used by MS'
	SELECT @pentity = dbo.MetaD_fnGetEntityID(N'Computer')
	SELECT @pvalue = dbo.MetaD_fnGetValueID(N'String')
	SET @pIsSystem = 1
	SET @pIsHidden  = 0
	SET @pIsToBeSynced = 0
	SET @pIsGUIDEntityID = 0
	SELECT @status = 0
	SELECT @status = dbo.MetaD_fnGetStatusFromOption(@pIsSystem,@pIsHidden,@pIsToBeSynced,@pIsGUIDEntityID)
	EXEC @pret = dbo.MetaD_CreateMPropertyWithID @syspropid,@pname,@pdesc,@pentity,@pvalue,@status
	IF (@@ERROR <> 0  OR @pret <> 0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR('CreateMProperty: Failed to create system property CreateMachine', 18, -1)
		RETURN -2
	END
END

SELECT @syspropid = dbo.MetaD_fnGetMPropertyID(N'FullObjPath',N'Computer')
IF (@syspropid IS NULL)
BEGIN
	SELECT @syspropid = N'3FB4D188-2DB2-4352-9BCF-EB0C12DD343D'
	SET @pname = N'FullObjPath'
	SET @pdesc = N'getobjfullpath system property used by discovery'
	SELECT @pentity = dbo.MetaD_fnGetEntityID(N'Computer')
	SELECT @pvalue = dbo.MetaD_fnGetValueID(N'String')
	SET @pIsSystem = 1
	SET @pIsHidden  = 0
	SET @pIsToBeSynced = 0
	SET @pIsGUIDEntityID = 0
	SELECT @status = dbo.MetaD_fnGetStatusFromOption(@pIsSystem,@pIsHidden,@pIsToBeSynced,@pIsGUIDEntityID)
	EXEC @pret = dbo.MetaD_CreateMPropertyWithID @syspropid,@pname,@pdesc,@pentity,@pvalue,@status
	IF (@@ERROR <> 0  OR @pret <> 0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR('CreateMProperty: Failed to create system property FullObjPath', 18, -1)
		RETURN -2
	END
END

SELECT @syspropid = dbo.MetaD_fnGetMPropertyID(N'67A97F1D-BA96-476B-8012-C38BE5778DFE',N'Computer')
IF (@syspropid IS NULL)
BEGIN
	SET @pname = N'67A97F1D-BA96-476B-8012-C38BE5778DFE'
	SET @pdesc = N'clusternode system property used for storing physical node list for each cluster node'
	SELECT @pentity = dbo.MetaD_fnGetEntityID(N'Computer')
	SELECT @pvalue = dbo.MetaD_fnGetValueID(N'String')
	SET @pIsSystem = 1
	SET @pIsHidden  = 1
	SET @pIsToBeSynced = 1
	SET @pIsGUIDEntityID = 0
	SELECT @status = dbo.MetaD_fnGetStatusFromOption(@pIsSystem,@pIsHidden,@pIsToBeSynced,@pIsGUIDEntityID)
	EXEC @pret = dbo.MetaD_CreateMPropertyWithID @pname,@pname,@pdesc,@pentity,@pvalue,@status
	IF (@@ERROR <> 0  OR @pret <> 0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR('CreateMProperty: Failed to create system property ClusterNodes', 18, -1)
		RETURN -2
	END
END

SELECT @syspropid = dbo.MetaD_fnGetMPropertyID(N'19FB830F-8FF6-488A-B2F4-1E0DD0AF932D',N'Job')
IF (@syspropid IS NULL)
BEGIN
	SET @pname = N'19FB830F-8FF6-488A-B2F4-1E0DD0AF932D'
	SET @pdesc = N'job comment system property used for storing user comment related to each job'
	SELECT @pentity = dbo.MetaD_fnGetEntityID(N'Job')
	SELECT @pvalue = dbo.MetaD_fnGetValueID(N'String')
	SET @pIsSystem = 1
	SET @pIsHidden  = 1
	SET @pIsToBeSynced = 1
	SET @pIsGUIDEntityID = 0
	SELECT @status = dbo.MetaD_fnGetStatusFromOption(@pIsSystem,@pIsHidden,@pIsToBeSynced,@pIsGUIDEntityID)
	EXEC @pret = dbo.MetaD_CreateMPropertyWithID @pname,@pname,@pdesc,@pentity,@pvalue,@status
	IF (@@ERROR <> 0  OR @pret <> 0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR('CreateMProperty: Failed to create system property jobcomment', 18, -1)
		RETURN -2
	END
END

SELECT @syspropid = dbo.MetaD_fnGetMPropertyID(N'F714C2FC-52D5-47EA-AD90-063FA26FB1DF',N'Job')
IF (@syspropid IS NULL)
BEGIN
	SET @pname = N'F714C2FC-52D5-47EA-AD90-063FA26FB1DF'
	SET @pdesc = N'job comment history system property used for storing user comment history related to each job'
	SELECT @pentity = dbo.MetaD_fnGetEntityID(N'Job')
	SELECT @pvalue = dbo.MetaD_fnGetValueID(N'Text')
	SET @pIsSystem = 1
	SET @pIsHidden  = 1
	SET @pIsToBeSynced = 0
	SET @pIsGUIDEntityID = 0
	SELECT @status = dbo.MetaD_fnGetStatusFromOption(@pIsSystem,@pIsHidden,@pIsToBeSynced,@pIsGUIDEntityID)
	EXEC @pret = dbo.MetaD_CreateMPropertyWithID @pname,@pname,@pdesc,@pentity,@pvalue,@status
	IF (@@ERROR <> 0  OR @pret <> 0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR('CreateMProperty: Failed to create system property jobcommenthistory', 18, -1)
		RETURN -2
	END
END

SELECT @syspropid = dbo.MetaD_fnGetMPropertyID(N'F5625F7E-117F-41A9-BE0B-835D8BCA3225',N'Job')
IF (@syspropid IS NULL)
BEGIN
	SET @pname = N'F5625F7E-117F-41A9-BE0B-835D8BCA3225'
	SET @pdesc = N'job display as system property used for storing display-as related to each job'
	SELECT @pentity = dbo.MetaD_fnGetEntityID(N'Job')
	SELECT @pvalue = dbo.MetaD_fnGetValueID(N'String')
	SET @pIsSystem = 1
	SET @pIsHidden  = 1
	SET @pIsToBeSynced = 0
	SET @pIsGUIDEntityID = 0
	SELECT @status = dbo.MetaD_fnGetStatusFromOption(@pIsSystem,@pIsHidden,@pIsToBeSynced,@pIsGUIDEntityID)
	EXEC @pret = dbo.MetaD_CreateMPropertyWithID @pname,@pname,@pdesc,@pentity,@pvalue,@status
	IF (@@ERROR <> 0  OR @pret <> 0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR('CreateMProperty: Failed to create system property display-as', 18, -1)
		RETURN -2
	END
END
SELECT @syspropid = dbo.MetaD_fnGetMPropertyID(N'bRemove',N'Computer')
IF (@syspropid IS NULL)
BEGIN
	SELECT @syspropid = N'304930D7-D58B-49C4-BFA7-C658DB341FA0'
	SET @pname = N'bRemove'
	SET @pdesc = N'bRemove system property used by monitoring policy'
	SELECT @pentity = dbo.MetaD_fnGetEntityID(N'Computer')
	SELECT @pvalue = dbo.MetaD_fnGetValueID(N'Integer')
	SET @pIsSystem = 1
	SET @pIsHidden  = 0
	SET @pIsToBeSynced = 0
	SET @pIsGUIDEntityID = 0
	SELECT @status = 0
	SELECT @status = dbo.MetaD_fnGetStatusFromOption(@pIsSystem,@pIsHidden,@pIsToBeSynced,@pIsGUIDEntityID)
	EXEC @pret = dbo.MetaD_CreateMPropertyWithID @syspropid,@pname,@pdesc,@pentity,@pvalue,@status
	IF (@@ERROR <> 0  OR @pret <> 0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR('CreateMProperty: Failed to create system property bRemove', 18, -1)
		RETURN -2
	END
END
SELECT @syspropid = dbo.MetaD_fnGetMPropertyID(N'KSBagType',N'Computer')
IF (@syspropid IS NULL)
BEGIN
	SELECT @syspropid = N'8E35C36F-9329-4D80-92A1-314C4F815FA3'
	SET @pname = N'KSBagType'
	SET @pdesc = N'KSBagType system property used by KSGroup'
	SELECT @pentity = dbo.MetaD_fnGetEntityID(N'Computer')
	SELECT @pvalue = dbo.MetaD_fnGetValueID(N'Integer')
	SET @pIsSystem = 1
	SET @pIsHidden  = 0
	SET @pIsToBeSynced = 0
	SET @pIsGUIDEntityID = 0
	SELECT @status = 0
	SELECT @status = dbo.MetaD_fnGetStatusFromOption(@pIsSystem,@pIsHidden,@pIsToBeSynced,@pIsGUIDEntityID)
	EXEC @pret = dbo.MetaD_CreateMPropertyWithID @syspropid,@pname,@pdesc,@pentity,@pvalue,@status
	IF (@@ERROR <> 0  OR @pret <> 0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR('CreateMProperty: Failed to create system property KSBagType', 18, -1)
		RETURN -2
	END
END
EXEC master..nqp_sp_done @pidx
RETURN 0
END


GO


