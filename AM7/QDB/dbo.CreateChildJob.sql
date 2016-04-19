IF OBJECT_ID ( 'dbo.CreateChildJob', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateChildJob]
GO


CREATE PROCEDURE [dbo].[CreateChildJob]
	@jobid int output,
	@parentjobid int, 
	@machineobjid int,
	@dropkpobjid int,		
	@status int,
	@versid int,
	@checkifadmin int = 0,		
	@MasterJobID  int = NULL,		
	@NodeObjID int = NULL,		
	@accountName nvarchar(256) = ''
WITH ENCRYPTION
AS
DECLARE @stime int, @pidx int, @langid int, @ksname varchar(256), @ksversid int, @childpropid int
DECLARE @mt int, @now int, @e_jobname varchar(256) , @e_status int, 
	@iconid int, @dummy int, @p varbinary(16), @crlf varchar(4), @sourceid int, 
	@buildid varchar(20), @adminuser int, @rc int,
	@c_dropkpobjid int, @virtualjobid int,@kpwid int, @val int,
	@machtype int
	
DECLARE @myerror int, @myrowcount int
EXEC master..nqp_sp_try 'CreateChildJob', @pidx output, @stime output
IF (@versid IS NULL)
BEGIN
	SELECT @versid = VersID FROM dbo.MCVersLang WHERE MCMachineObjID = @machineobjid
	IF (@@ROWCOUNT <> 1 OR @@ERROR <> 0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR('CreateChildJob: Failed to get versid for machineobjid %d. ', 18, -1, @machineobjid)
		RETURN -1
	END
END
DECLARE @nq_debug int
EXEC @rc = dbo.GetGlobalPref 9999 , @nq_debug output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN 
	RAISERROR('failed dbo.GetGlobalPref 9999.', 18, -1)
	exec master..nqp_sp_error @pidx
	RETURN -1
END



EXEC @rc = dbo.nqListUserRole
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	EXEC master..nqp_sp_error @pidx
	RAISERROR('CreateChildJob: nqListUserRole err. parentjobid %d, machineobjid %d', 18, -1, @parentjobid, @machineobjid)
	RETURN -1023
END


IF EXISTS (SELECT * FROM dbo.SExRight S, dbo.SUserRole R WHERE S.RoleID = R.RoleID AND MachineObjID = @machineobjid AND RightID = 2001  AND UserName=USER_NAME())
BEGIN
	EXEC master..nqp_sp_error @pidx
	RAISERROR('CreateChildJob: User does not have the right to create Job on the machine with machineobjid equal to %d', 18, -1, @machineobjid)
	RETURN -1023
END
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateChildJob: while IF EXISTS (SELECT * FROM dbo.SExRight S.... parentjobid %d, machineobjid %d', 18, -1, @parentjobid, @machineobjid)
	RETURN -1
END

EXEC master..nq_time @mt output
EXEC master..nq_now @now output
IF (@checkifadmin = 0)
	EXEC @adminuser = dbo.ifadmin 'currentuser'

EXEC @rc = dbo.GetGlobalPref 28 , @val output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	EXEC master..nqp_sp_error @pidx
	RAISERROR('CreateChildJob: failed GetGlobalPref 28', 18, -1)
	RETURN -1
END
 
IF (SELECT Status&0x80000000 FROM dbo.Object where ObjID=@machineobjid AND Status&0x08000000=0) = 0x80000000
	SELECT @machtype = 1	
ELSE
	SELECT @machtype = 0	

SELECT @virtualjobid = VirtualJobID,@iconid=IconID, 
	@e_jobname=KSName, @ksname= KSName 			
	FROM dbo.Job 
	WHERE JobID = @parentjobid AND Status & 0x08000000=0
IF (@@ROWCOUNT <> 1 OR @@ERROR <> 0)
BEGIN
	EXEC master..nqp_sp_error @pidx
	RAISERROR('CreateChildJob: invalid parentjobid %d',18,-1,@parentjobid)
	RETURN -1
END

SELECT  @e_status = Status, @sourceid=SourceID, @buildid=BuildID
	FROM  dbo.KS WHERE  Name = @ksname AND VersID = @versid  
SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
IF (@myerror <> 0)
BEGIN
	EXEC master..nqp_sp_error @pidx
	RAISERROR('CreateChildJob: select from KS failed',18,-1)
	RETURN -1
END
IF (@myrowcount <> 1) 
BEGIN
	SELECT @ksversid = MAX(VersID) FROM dbo.ParentJobProperty WHERE JobID = @parentjobid
	IF (@ksversid > @versid OR @@ERROR <> 0)	
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR('CreateChildJob: version mismatch for ks %s, and machineObjID %d',18,-1, @ksname, @machineobjid)
		RETURN -1039 
	END
	
	SELECT @versid = @ksversid
	SELECT @e_status = Status, @sourceid = SourceID, @buildid= BuildID
		FROM dbo.KS
		WHERE Name = @ksname 
		AND VersID = @versid  
	IF (@@ERROR <> 0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR('CreateChildJob: select from KS failed; ks %s',18,-1, @ksname)
		RETURN -1 
	END
END

IF ((@e_status&0x00100000 ) <> 0x00100000 AND @machtype<>0)
BEGIN
	EXEC master..nqp_sp_error @pidx
	RAISERROR('CreateChildJob: NT KS %s cannot be executed on UNIX machine objid %d',18,-1,@ksname,@machineobjid)
	RETURN -1
END
ELSE
IF ((@e_status&0x00100000 ) = 0x00100000 AND @machtype=0)
BEGIN
	EXEC master..nqp_sp_error @pidx
	RAISERROR('CreateChildJob: UNIX KS %s cannot be executed on NT machine objid %d',18,-1,@ksname,@machineobjid)
	RETURN -1
END

IF ((@e_status&0x1 )=1)
BEGIN
	IF (@adminuser = 0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR('CreateChildJob: non-admin user cannot create adminonly job %s',18,-1,@ksname)
		RETURN -1
	END
	SELECT @status = @status|0x02000000 
END

BEGIN TRANSACTION CreateChildJob
SAVE TRANSACTION CreateChildJob
SELECT @dummy=1 FROM dbo.Job(TABLOCKX)	 
IF (@e_status&4  = 4)
BEGIN  

	DECLARE @sapwd varbinary(255), @netiqpwd varbinary(34), @smspwd varbinary(34), @exchprof varbinary(32), @machname varchar(128), @newsql varchar(255)	
	select @netiqpwd = CONVERT(varbinary(34), 'netiq'), @sapwd= CONVERT(varbinary(34), 0), @smspwd=CONVERT(varbinary(34), 0)
	SELECT @machname=Name FROM dbo.Object WHERE ObjID=@machineobjid
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION CreateChildJob
		COMMIT TRANSACTION CreateChildJob
		EXEC master..nqp_sp_error @pidx
		RAISERROR('CreateChildJob: select from Object failed',18,-1)
		RETURN -1 
	END
	select @exchprof = CONVERT(varbinary(34), 'netiq-'+@machname),@newsql='sql$'+@machname

	IF NOT EXISTS (SELECT * FROM dbo.KPW WHERE MachineObjID=@machineobjid AND Label='sql' AND SubLabel='sa')
	BEGIN
		IF (@@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION CreateChildJob
			COMMIT TRANSACTION CreateChildJob
			EXEC master..nqp_sp_error @pidx
			RAISERROR('CreateChildJob: failed IF NOT EXISTS (SELECT * FROM dbo.KPW WHERE MachineObjID=@machineobjid AND Label=...',18,-1)
			RETURN -1
		END

		EXEC @rc = dbo.UpdateKPWex @kpwid out, @machname, 'sql', 'sa', @sapwd, NULL, NULL, @machtype
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
		BEGIN
			ROLLBACK TRANSACTION CreateChildJob
			COMMIT TRANSACTION CreateChildJob
			EXEC master..nqp_sp_error @pidx
			RAISERROR('CreateChildJob: failed to create KPW for sql/sa for child job of parent job %d',18,-1,@parentjobid)
			RETURN -1
		END
	END
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION CreateChildJob
		COMMIT TRANSACTION CreateChildJob
		EXEC master..nqp_sp_error @pidx
		RAISERROR('CreateChildJob: failed IF NOT EXISTS (SELECT * FROM dbo.KPW WHERE MachineObjID=@machineobjid AND Label=...',18,-1)
		RETURN -1
	END

	IF NOT EXISTS (SELECT * FROM dbo.KPW WHERE MachineObjID=@machineobjid AND Label=@newsql AND SubLabel='sa')
	BEGIN
		IF (@@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION CreateChildJob
			COMMIT TRANSACTION CreateChildJob
			EXEC master..nqp_sp_error @pidx
			RAISERROR('CreateChildJob: failed IF NOT EXISTS (SELECT * FROM dbo.KPW WHERE MachineObjID=@machineobjid AND Label=@newsql AND SubLabel=''sa'')',18,-1)
			RETURN -1
		END

		EXEC @rc = dbo.UpdateKPWex @kpwid out, @machname, @newsql, 'sa', @sapwd, NULL, NULL, @machtype
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
		BEGIN
			ROLLBACK TRANSACTION CreateChildJob
			COMMIT TRANSACTION CreateChildJob
			EXEC master..nqp_sp_error @pidx
			RAISERROR('CreateChildJob: failed to create KPW for sql$xxx/sa for child job of parent job %d',18,-1,@parentjobid)
			RETURN -1
		END
	END
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION CreateChildJob
		COMMIT TRANSACTION CreateChildJob
		EXEC master..nqp_sp_error @pidx
		RAISERROR('CreateChildJob: failed IF NOT EXISTS (SELECT * FROM dbo.KPW WHERE MachineObjID=@machineobjid AND Label=@newsql AND SubLabel=''sa'')',18,-1)
		RETURN -1
	END

	IF NOT EXISTS (SELECT * FROM dbo.KPW WHERE MachineObjID=@machineobjid AND Label='sql' AND SubLabel='netiq')
	BEGIN
		IF (@@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION CreateChildJob
			COMMIT TRANSACTION CreateChildJob
			EXEC master..nqp_sp_error @pidx
			RAISERROR('CreateChildJob: failed IF NOT EXISTS (SELECT * FROM dbo.KPW WHERE MachineObjID=@machineobjid AND Label=''sql'' AND SubLabel=''netiq'')',18,-1)
			RETURN -1
		END
		EXEC @rc = dbo.UpdateKPWex @kpwid out, @machname, 'sql', 'netiq', @netiqpwd, NULL, NULL, @machtype
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
		BEGIN
			ROLLBACK TRANSACTION CreateChildJob
			COMMIT TRANSACTION CreateChildJob
			EXEC master..nqp_sp_error @pidx
			RAISERROR('CreateChildJob: failed to create KPW for sql/netiq for child job of parent job %d',18,-1,@parentjobid)
			RETURN -1
		END
	END
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION CreateChildJob
		COMMIT TRANSACTION CreateChildJob
		EXEC master..nqp_sp_error @pidx
		RAISERROR('CreateChildJob: failed IF NOT EXISTS (SELECT * FROM dbo.KPW WHERE MachineObjID=@machineobjid AND Label=''sql'' AND SubLabel=''netiq'')',18,-1)
		RETURN -1
	END

	IF NOT EXISTS (SELECT * FROM dbo.KPW WHERE MachineObjID=@machineobjid AND Label='sms' AND SubLabel='sa') 
	BEGIN 
		IF (@@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION CreateChildJob
			COMMIT TRANSACTION CreateChildJob
			EXEC master..nqp_sp_error @pidx
			RAISERROR('CreateChildJob: failed IF NOT EXISTS (SELECT * FROM dbo.KPW WHERE MachineObjID=@machineobjid AND Label=''sms'' AND SubLabel=''sa'')',18,-1)
			RETURN -1
		END
		EXEC @rc = dbo.UpdateKPWex @kpwid out, @machname, 'sms', 'sa', @smspwd, NULL, NULL, @machtype
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
		BEGIN
			ROLLBACK TRANSACTION CreateChildJob
			COMMIT TRANSACTION CreateChildJob
			EXEC master..nqp_sp_error @pidx
			RAISERROR('CreateChildJob: failed to create KPW for sms/sa for child job of parent job %d',18,-1,@parentjobid)
			RETURN -1
		END
	END
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION CreateChildJob
		COMMIT TRANSACTION CreateChildJob
		EXEC master..nqp_sp_error @pidx
		RAISERROR('CreateChildJob: failed IF NOT EXISTS (SELECT * FROM dbo.KPW WHERE MachineObjID=@machineobjid AND Label=''sms'' AND SubLabel=''sa'')',18,-1)
		RETURN -1
	END


END 
 
IF ((@e_status&0x40 )=0x40)
	SELECT @status = @status|0x04000000 

SELECT @status = (@status & 0xFF007FFF) | (@e_status & 0x00FF8000) | CASE @machtype WHEN 0 THEN 0 ELSE 0x00100000 END


SELECT	@childpropid = PropID FROM dbo.ParentJobProperty WHERE JobID = @parentjobid AND VersID = @versid
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION CreateChildJob
	COMMIT TRANSACTION CreateChildJob
	EXEC master..nqp_sp_error @pidx
	RAISERROR('CreateChildJob: failed to select from ParentJobProperty @childpropid',18,-1)
	RETURN -1
END


SELECT @langid = LangID FROM dbo.ParentJobScript WHERE JobID = @parentjobid AND VersID = @versid
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION CreateChildJob
	COMMIT TRANSACTION CreateChildJob
	EXEC master..nqp_sp_error @pidx
	RAISERROR('CreateChildJob: failed to select from ParentJobScript @langid',18,-1)
	RETURN -1
END


INSERT 	dbo.Job(KSName, ParentJobID, VirtualJobID, VersID, LangID, Status,
	MachineObjID, DropKPObjID, SubmitUserID, SubmitTime, ModificationTime, 
	PropID,
	IconID,SourceID,BuildID, MasterJobID, NodeID )
	VALUES	(@ksname,@parentjobid,@virtualjobid,@versid,@langid,@status,
	@machineobjid, @dropkpobjid, SUSER_SID(@accountName), @now, @mt,
	@childpropid,
	@iconid, @sourceid, @buildid, @MasterJobID, @NodeObjID)
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION CreateChildJob
	COMMIT TRANSACTION CreateChildJob
	EXEC master..nqp_sp_error @pidx
	RAISERROR('CreateChildJob: failed to create job with name %s',18,-1,@ksname)
	RETURN -1
END

SELECT @jobid = @@IDENTITY



IF (EXISTS(SELECT 1 FROM dbo.ParameterOverrides WHERE entityid = @parentjobid AND
					entitytype = dbo.MPex_fnGetEntityType(N'Job')
					AND parentjobid IS NULL AND versid = @versid
					AND actionkp = ''
					AND (status & dbo.MPex_fnGetOverrideStatusFromName(N'OVERRIDE_STATUS_DELETED') = 0)))
BEGIN
	INSERT dbo.ParameterOverrides (entityid,versid,entitytype,actionkp,
				ksname,propname,proptype,objid,status,valuestamp,
				parentjobid,paramindex,ksgname)
			SELECT @jobid as 'entityid',@versid,entitytype,actionkp,
				ksname,propname,proptype,@machineobjid as 'objid',
				status,null as 'valuestamp',@parentjobid as 'parentjobid',
				paramindex,ksgname
			FROM dbo.ParameterOverrides 
			WHERE entityid = @parentjobid AND versid = @versid AND
				entitytype = dbo.MPex_fnGetEntityType(N'Job')
				AND actionkp = ''
				AND (status & dbo.MPex_fnGetOverrideStatusFromName(N'OVERRIDE_STATUS_DELETED') = 0)
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION CreateChildJob
		COMMIT TRANSACTION CreateChildJob
		EXEC master..nqp_sp_error @pidx
		RAISERROR('CreateChildJob: failed to create override for child job , jobid = %d ',18,-1,@jobid)
		RETURN -1	
	END
END

IF (@val = 1) 
BEGIN
	EXEC @rc = dbo.CreateJobHistory @jobid, @ksname, @status, 'Create', @versid, @buildid, @sourceid
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION CreateChildJob
		COMMIT TRANSACTION CreateChildJob
		EXEC master..nqp_sp_error @pidx
		RAISERROR('CreateChildJob: CreateJobHistory failed, jobid %d',18,-1,@jobid)
		RETURN -1
	END
END

IF (@parentjobid IS NOT NULL)
BEGIN
	EXEC @rc = dbo.set_parentjobrecountstatus @parentjobid, 1
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION CreateChildJob
		COMMIT TRANSACTION CreateChildJob
		EXEC master..nqp_sp_error @pidx
		RAISERROR('CreateChildJob: set_parentjobrecountstatus failed, parentjobid %d',18,-1,@parentjobid)
		RETURN -1
	END
END

IF ((SELECT COUNT(*) FROM dbo.Job WHERE ParentJobID = @parentjobid AND Status & 0x08000000 <> 0x08000000) = 1)
BEGIN
	UPDATE dbo.Job
		SET MachineObjID = @machineobjid,
		DropKPObjID = @dropkpobjid
		WHERE JobID = @parentjobid
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION CreateChildJob
		COMMIT TRANSACTION CreateChildJob
		EXEC master..nqp_sp_error @pidx
		RAISERROR('CreateChildJob: failed to update parent versid/langid/sourceid/buildid of parent job of jobid %d',18,-1,@jobid)
		RETURN -1
	END
END
IF (@@ERROR<>0) 
BEGIN
  ROLLBACK TRANSACTION CreateChildJob
  COMMIT TRANSACTION CreateChildJob
  EXEC master..nqp_sp_error @pidx
  RAISERROR('CreateChildJob: failed in "SELECT COUNT(*) FROM dbo.Job WHERE ParentJobID = ... " jobid %d; parent jobid %d',18,-1,@jobid, @parentjobid )
  RETURN -1
END



UPDATE dbo.Job
	SET	VersID = VersID | @versid,
	LangID = LangID | @langid,
	ModificationTime = @mt
	WHERE JobID = @parentjobid
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION CreateChildJob
	COMMIT TRANSACTION CreateChildJob
	EXEC master..nqp_sp_error @pidx
	RAISERROR('CreateChildJob: failed to update parent versid/langid of parent job of jobid %d',18,-1,@jobid)
	RETURN -1
END

UPDATE dbo.Job
	SET
 	SourceID = CASE WHEN (dbo.IsSingleVersID(VersID) = 0) THEN NULL ELSE @sourceid END,  
 	BuildID  = CASE WHEN (dbo.IsSingleVersID(VersID) = 0) THEN NULL ELSE @buildid END
	WHERE JobID = @parentjobid
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION CreateChildJob
	COMMIT TRANSACTION CreateChildJob
	EXEC master..nqp_sp_error @pidx
	RAISERROR('CreateChildJob: failed to update parent sourceid/buildid of parent job of jobid %d',18,-1,@jobid)
	RETURN -1
END


IF (@nq_debug = 1)
BEGIN
	EXEC dbo.verifyJob @jobid, 'CreateChildJob'
	IF (@@trancount = 0) 
	BEGIN
		exec master..nqp_sp_error @pidx
		RETURN -1
	END
END


Declare @retcode int, @dependentjobid int, @machStatus int,@nodelen int, @len int,  @NodeList nvarchar(4000), @NodeID nvarchar(40)
Select @machStatus = Status & 0x01000000 From Object Where ObjID =@machineobjid 
IF (@machStatus >0 AND @NodeObjID is NULL)
BEGIN
	
	
 	
	


	Update dbo.Job Set Status = Status | 0x00004000 Where JobID = @jobid

	Create Table #NodeInfo (NodeList nvarchar(4000)) 
	Insert INTO #NodeInfo (NodeList)  Exec dbo.GetClusterNodesMProperty @machineobjid	
	
	IF (@@ROWCOUNT <> 1 OR @@ERROR <> 0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR('CreateChildJob: Failed to get Dependent machine list for VM machineobjid %d. ', 18, -1, @machineobjid)
		RETURN -1
	END
	
	Select @nodelen = DataLength(NodeList) from #NodeInfo  
	Select @NodeList = NodeList From #NodeInfo
	Set @nodelen = Len (@NodeList)
	Set @len =CharIndex ( N'[$delimiter$]' , @NodeList)

	While (@len > 0 AND @len is not null)
	Begin
		Select @NodeID = Cast(LEFT( @NodeList, @len-1) AS int)

		Exec @retcode = dbo.CreateChildJob @dependentjobid output, @parentjobid, @machineobjid, @dropkpobjid, @status, @versid, @checkifadmin, @jobid, @NodeID, @accountName
		IF (@@ERROR<>0)
		BEGIN
			ROLLBACK TRANSACTION CreateChildJob
			COMMIT TRANSACTION CreateChildJob
			EXEC master..nqp_sp_error @pidx
			RAISERROR('CreateChildJob: failed to create dependent jobid for %d',18,-1,@jobid)
			RETURN -1
		END

		Set @NodeList = Right( @NodeList, @nodelen- (@len+12))
		Set @len =CharIndex ( N'[$delimiter$]' , @NodeList)
		Set @nodelen = Len (@NodeList)
	End
	Select @NodeID = Cast(@NodeList AS int)
	Exec @retcode = dbo.CreateChildJob @dependentjobid output, @parentjobid, @machineobjid, @dropkpobjid, @status, @versid, @checkifadmin, @jobid, @NodeID, @accountName
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION CreateChildJob
		COMMIT TRANSACTION CreateChildJob
		EXEC master..nqp_sp_error @pidx
		RAISERROR('CreateChildJob: failed to create dependent jobid for %d',18,-1,@jobid)
		RETURN -1
	END

END
COMMIT TRANSACTION CreateChildJob
EXEC master..nqp_sp_done @pidx, @stime
RETURN 0


GO


