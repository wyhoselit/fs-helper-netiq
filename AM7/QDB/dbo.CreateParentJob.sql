IF OBJECT_ID ( 'dbo.CreateParentJob', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateParentJob]
GO


CREATE PROCEDURE [dbo].[CreateParentJob]
	@parentjobid int output,
	@virtualjobid int,		
					
	@versid int,			
	@langid int,
	@ksname varchar(256),	
	@machineobjid int,
	@dropkpobjid int,		
	@status int,
	@paramxml text,			
	@schedulexml text,		
	@datasrcxml text,		
	@advcfgxml text,		
	@pvtobjlistxml text,	
	@actiondefxml text,
	@checkifadmin int = 0,	
	@accountName nvarchar(256) = ''
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @rc int, @stime int, @pidx int, @parentpropid int, @temppropid int, @ksscriptpt int
DECLARE @nq_debug int,@vksid int,@ksid int
EXEC master..nqp_sp_try 'CreateParentJob', @pidx output, @stime output

EXEC @rc = dbo.GetGlobalPref 9999 , @nq_debug output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN 
	RAISERROR('failed dbo.GetGlobalPref 9999; @rc %d.', 18, -1, @rc)
	exec master..nqp_sp_error @pidx
	RETURN -1
END


IF EXISTS (SELECT * FROM dbo.ParentJobProperty WHERE JobID = @parentjobid AND VersID = @versid)
BEGIN
	EXEC master..nqp_sp_error @pidx
	RAISERROR('CreateParentJob: parentjobid %d with the versid %d already exists in ParentJobProperty',18,-1, @parentjobid, @versid) 
	RETURN -1 	
END
IF (@@ERROR<>0)
BEGIN
	EXEC master..nqp_sp_error @pidx
	RAISERROR('CreateParentJob: IF EXISTS (SELECT * FROM dbo.ParentJobProperty WHERE JobID = @parentjobid AND VersID = @versid)',
		18, -1)
	RETURN -1
END


EXEC @rc = dbo.nqListUserRole
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	EXEC master..nqp_sp_error @pidx
	RAISERROR('CreateParentJob: nqListUserRole err', 18, -1)
	RETURN -1023
END

IF EXISTS (SELECT * FROM dbo.SExRight S, dbo.SUserRole R WHERE S.RoleID = R.RoleID AND MachineObjID = @machineobjid AND RightID = 2001  AND UserName=USER_NAME())
BEGIN
	EXEC master..nqp_sp_error @pidx
	RAISERROR('CreateParentJob: User does not have the right to create Job on machineobjid %d', 18, -1, @machineobjid)
	RETURN -1023
END
IF (@@ERROR<>0)
BEGIN
	EXEC master..nqp_sp_error @pidx
	RAISERROR('CreateParentJob: IF EXISTS (SELECT * FROM dbo.SExRight S, dbo.SUserRole R WHERE...',
		18, -1)
	RETURN -1
END

DECLARE @mt int, @now int, @e_jobname varchar(256) , @e_status int, @kpwid int, 
	@iconid int, @dummy int, @p varbinary(16), @crlf varchar(4), @sourceid int, @val int, 
	@buildid varchar(20), @adminuser int,@prmxmlpt int, @schdlxmlpt int,
	@datasrcxmlpt int, @advcfgxmlpt int, @pvtobjlistxmlpt int, @actdefxmlpt int,
	@c_dropkpobjid int
EXEC master..nq_time @mt output
EXEC master..nq_now @now output
IF (@checkifadmin = 0)
	EXEC @adminuser = dbo.ifadmin 'currentuser'
EXEC @rc = dbo.GetGlobalPref 28 , @val output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	EXEC master..nqp_sp_error @pidx
	RAISERROR('CreateParentJob: failed GetGlobalPref 28', 18, -1)
	RETURN -1
END
BEGIN TRANSACTION CreateParentJob
SAVE TRANSACTION CreateParentJob




IF (@parentjobid IS NULL) OR (@parentjobid = 0) 
BEGIN 	
	SELECT 	@e_status=Status, @iconid=IconID  
		FROM 	dbo.VirtualKS 
	 	WHERE 	Name = @ksname
	IF (@@ROWCOUNT<>1 OR @@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION CreateParentJob
		COMMIT TRANSACTION CreateParentJob
		EXEC master..nqp_sp_error @pidx
		RAISERROR('CreateParentJob: invalid ksname %s',18,-1,@ksname)
		RETURN -1
	END

	IF (@adminuser = 0 AND @e_status&1=1)
	BEGIN
		ROLLBACK TRANSACTION CreateParentJob
		COMMIT TRANSACTION CreateParentJob
		EXEC master..nqp_sp_error @pidx
		RAISERROR('CreateParentJob: non-admin user cannot create adminonly job %s',18,-1,@ksname)
		RETURN -1
	END
	SELECT @iconid=CASE @iconid WHEN NULL THEN 0 ELSE @iconid END,@status=(@status | CASE WHEN @e_status&1=1 THEN 0x02000000 ELSE 0 END)







	INSERT 	dbo.Job(KSName,VirtualJobID,VersID,LangID,Status,MachineObjID,DropKPObjID,
		SubmitUserID, SubmitTime, ModificationTime, IconID)
		VALUES	(@ksname,@virtualjobid,@versid,@langid,@status,@machineobjid,@dropkpobjid, 
		SUSER_SID(@accountName), @now, @mt, @iconid)
	IF (@@ERROR <> 0)
	BEGIN 
		ROLLBACK TRANSACTION CreateParentJob
		COMMIT TRANSACTION CreateParentJob
		EXEC master..nqp_sp_error @pidx
		RAISERROR('CreateParentJob: failed to create a parent job',18,-1) 
		RETURN -1 
	END
	SELECT @parentjobid = @@IDENTITY
END

ELSE
BEGIN
	UPDATE dbo.Job
		SET VersID = VersID | @versid
		WHERE JobID = @parentjobid
	IF (@@ERROR <> 0)
	BEGIN 
		ROLLBACK TRANSACTION CreateParentJob
		COMMIT TRANSACTION CreateParentJob
		EXEC master..nqp_sp_error @pidx
		RAISERROR('CreateParentJob: failed to update the new version of the ParentJobID=%d',18,-1, @parentjobid) 
		RETURN -1 
	END
END




IF (DATALENGTH(@pvtobjlistxml) = 0)
BEGIN  
	DECLARE @xml varchar(8000)
	EXEC @rc = dbo.CreatePrivateObjectXML @ksname, @versid, @xml OUTPUT
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION CreateParentJob
		COMMIT TRANSACTION CreateParentJob
		EXEC master..nqp_sp_error @pidx
		RAISERROR('CreateParentJob: CreateTextPt execute CreatePrivateObjectXML for ksname %s, virtualjobid %d',18,-1,@ksname,@virtualjobid)
		RETURN -1
	END
	EXEC @rc = dbo.CreateTextPt @xml, @pvtobjlistxmlpt output
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION CreateParentJob
		COMMIT TRANSACTION CreateParentJob
		EXEC master..nqp_sp_error @pidx
		RAISERROR('CreateParentJob: CreateTextPt failed for @pvtobjlistxml, ksname %s, virtualjobid %d',18,-1,@ksname,@virtualjobid)
		RETURN -1
	END
END
ELSE 
BEGIN
	EXEC @rc = dbo.CreateTextPt @pvtobjlistxml, @pvtobjlistxmlpt output
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION CreateParentJob
		COMMIT TRANSACTION CreateParentJob
		EXEC master..nqp_sp_error @pidx
		RAISERROR('CreateParentJob: CreateTextPt failed for @pvtobjlistxml, ksname %s, virtualjobid %d',18,-1,@ksname,@virtualjobid)
		RETURN -1
	END

END



IF @virtualjobid IS NULL  
BEGIN
	EXEC @rc = dbo.CreateTextPt @paramxml, @prmxmlpt output
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION CreateParentJob
		COMMIT TRANSACTION CreateParentJob
		EXEC master..nqp_sp_error @pidx
		RAISERROR('CreateParentJob: CreateTextPt failed for @paramxml, ksname %s, virtualjobid %d',18,-1,@ksname,@virtualjobid)
		RETURN -1
	END

	EXEC @rc = dbo.CreateTextPt @schedulexml, @schdlxmlpt output
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION CreateParentJob
		COMMIT TRANSACTION CreateParentJob
		EXEC master..nqp_sp_error @pidx
		RAISERROR('CreateParentJob: CreateTextPt failed for @schedulexml, ksname %s, virtualjobid %d',18,-1,@ksname,@virtualjobid)
		RETURN -1
	END

	EXEC @rc = dbo.CreateTextPt @datasrcxml, @datasrcxmlpt output
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION CreateParentJob
		COMMIT TRANSACTION CreateParentJob
		EXEC master..nqp_sp_error @pidx
		RAISERROR('CreateParentJob: CreateTextPt failed for @datasrcxml, ksname %s, virtualjobid %d',18,-1,@ksname,@virtualjobid)
		RETURN -1
	END

	EXEC @rc = dbo.CreateTextPt @advcfgxml, @advcfgxmlpt output
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION CreateParentJob
		COMMIT TRANSACTION CreateParentJob
		EXEC master..nqp_sp_error @pidx
		RAISERROR('CreateParentJob: CreateTextPt failed for @advcfgxml, ksname %s, virtualjobid %d',18,-1,@ksname,@virtualjobid)
		RETURN -1
	END

	EXEC @rc = dbo.CreateTextPt @actiondefxml, @actdefxmlpt output
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION CreateParentJob
		COMMIT TRANSACTION CreateParentJob
		EXEC master..nqp_sp_error @pidx
		RAISERROR('CreateParentJob: CreateTextPt failed, ksname %s, virtualjobid %d',18,-1,@ksname,@virtualjobid)
		RETURN -1
	END

END
ELSE  
BEGIN
	SELECT 	@ksid = KSID,@prmxmlpt=KSParameterXMLPt, @schdlxmlpt= KSScheduleXMLPt, 
		@datasrcxmlpt = KSDataSourceXMLPt, @advcfgxmlpt = KSAdvancedXMLPt, 
		@actdefxmlpt = KSActionXMLPt,@vksid = VirtualKSID
		FROM	dbo.KS WHERE Name = @ksname AND VersID = @versid
	IF (@@ROWCOUNT<>1 OR @@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION CreateParentJob
		COMMIT TRANSACTION CreateParentJob
		EXEC master..nqp_sp_error @pidx
		RAISERROR('CreateParentJob: invalid ksname %s, versid %d in KS',18,-1,@ksname, @versid)
		RETURN -1
	END

	EXEC @rc = dbo.CopyTextPt @prmxmlpt, @prmxmlpt output
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION CreateParentJob
		COMMIT TRANSACTION CreateParentJob
		EXEC master..nqp_sp_error @pidx
		RAISERROR('CreateParentJob: CopyTextPt failed for @prmxmlpt, ksname %s, virtualjobid %d',18,-1,@ksname,@virtualjobid)
		RETURN -1
	END

	EXEC @rc = dbo.CopyTextPt @schdlxmlpt, @schdlxmlpt output
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION CreateParentJob
		COMMIT TRANSACTION CreateParentJob
		EXEC master..nqp_sp_error @pidx
		RAISERROR('CreateParentJob: CopyTextPt failed for @schdlxmlpt, ksname %s, virtualjobid %d',18,-1,@ksname,@virtualjobid)
		RETURN -1
	END

	EXEC @rc = dbo.CopyTextPt @datasrcxmlpt, @datasrcxmlpt output
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION CreateParentJob
		COMMIT TRANSACTION CreateParentJob
		EXEC master..nqp_sp_error @pidx
		RAISERROR('CreateParentJob: CopyTextPt failed for @datasrcxmlpt, ksname %s, virtualjobid %d',18,-1,@ksname,@virtualjobid)
		RETURN -1
	END

	EXEC @rc = dbo.CopyTextPt @advcfgxmlpt, @advcfgxmlpt output
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION CreateParentJob
		COMMIT TRANSACTION CreateParentJob
		EXEC master..nqp_sp_error @pidx
		RAISERROR('CreateParentJob: CopyTextPt failed for @advcfgxmlpt, ksname %s, virtualjobid %d',18,-1,@ksname,@virtualjobid)
		RETURN -1
	END

	EXEC @rc = dbo.CopyTextPt @actdefxmlpt, @actdefxmlpt output
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION CreateParentJob
		COMMIT TRANSACTION CreateParentJob
		EXEC master..nqp_sp_error @pidx
		RAISERROR('CreateParentJob: CopyTextPt failed for @actionxmlpt, ksname %s, virtualjobid %d',18,-1,@ksname,@virtualjobid)
		RETURN -1
	END

	
	
	IF (EXISTS(SELECT 1 FROM dbo.ParameterOverrides WHERE entityid = @ksid AND
					entitytype = dbo.MPex_fnGetEntityType(N'Ks') and versid = @versid))
	BEGIN
		INSERT dbo.ParameterOverrides (entityid,versid,entitytype,actionkp,
				ksname,propname,proptype,objid,status,valuestamp,
				parentjobid,paramindex,ksgname)
			SELECT @parentjobid as 'entityid',@versid,dbo.MPex_fnGetEntityType(N'Job') as 'entitytype'
				,actionkp,ksname,propname,proptype,@machineobjid as 'objid',
				status,null as 'valuestamp',null as 'parentjobid',
				paramindex,null as ksgname
			FROM dbo.ParameterOverrides 
			WHERE entityid = @ksid AND 
				entitytype = dbo.MPex_fnGetEntityType(N'Ks') AND versid = @versid
				AND (status & dbo.MPex_fnGetOverrideStatusFromName(N'OVERRIDE_STATUS_DELETED') = 0)
		IF (@@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION CreateParentJob
			COMMIT TRANSACTION CreateParentJob
			EXEC master..nqp_sp_error @pidx
		 	RAISERROR('CreateParentJob: failed to create overrides from ks vksid %d',18,-1,@vksid) 
			RETURN -1 
		END
	END
END
EXEC @parentpropid = dbo.CreatePropID @datasrcxmlpt, @prmxmlpt, @schdlxmlpt, @advcfgxmlpt, @actdefxmlpt, @pvtobjlistxmlpt
IF (@@ERROR<>0 OR @parentpropid = -1 OR @parentpropid IS NULL) 
BEGIN 
	ROLLBACK TRANSACTION CreateParentJob
	COMMIT TRANSACTION CreateParentJob
	EXEC master..nqp_sp_error @pidx
 	RAISERROR('CreateParentJob: failed to create PropID',18,-1) 
	RETURN -1 
END

SELECT @langid = MAX(LangID) FROM dbo.KSScript WHERE Name = @ksname AND VersID = @versid


INSERT 	dbo.ParentJobProperty(JobID,VersID,LangID, PropID)
	VALUES (@parentjobid, @versid, @langid, @parentpropid)
IF (@@ERROR <> 0)
BEGIN 
	ROLLBACK TRANSACTION CreateParentJob
	COMMIT TRANSACTION CreateParentJob
	EXEC master..nqp_sp_error @pidx
 	RAISERROR('CreateParentJob: ParentJobProperty failed',18,-1) 
	RETURN -1 
END


SELECT 	@ksscriptpt = KSScriptXMLPt FROM dbo.KSScript (NOLOCK)
	WHERE 	Name = @ksname AND VersID = @versid AND LangID = @langid
IF (@@ERROR <> 0 OR @@ROWCOUNT <> 1)
BEGIN 
	ROLLBACK TRANSACTION CreateParentJob
	COMMIT TRANSACTION CreateParentJob
	EXEC master..nqp_sp_error @pidx
	RAISERROR('CreateParentJob: failed to get script text ptr for jobid %d, ksname %s, versid %d, langid %d',18,-1, 
		@parentjobid, @ksname, @versid, @langid) 
	RETURN -1 
END
EXEC @rc = dbo.CopyTextPt @ksscriptpt, @ksscriptpt output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	ROLLBACK TRANSACTION CreateParentJob
	COMMIT TRANSACTION CreateParentJob
	EXEC master..nqp_sp_error @pidx
	RAISERROR('CreateParentJob: CopyTextPt failed for @ksscriptpt, ksname %s, virtualjobid %d',18,-1,@ksname,@virtualjobid)
	RETURN -1
END
INSERT dbo.ParentJobScript(JobID,VersID,LangID,JobScriptXMLPt) 
	VALUES (@parentjobid,@versid,@langid,@ksscriptpt)
IF (@@ERROR <> 0)
BEGIN 
	ROLLBACK TRANSACTION CreateParentJob
	COMMIT TRANSACTION CreateParentJob
	EXEC master..nqp_sp_error @pidx
	RAISERROR('CreateParentJob: failed to create a parent job script for jobid %d',18,-1, @parentjobid) 
	RETURN -1 
END
IF (@nq_debug = 1)
BEGIN
	EXEC dbo.verifyJob @parentjobid, 'CreateParentJob'
	IF (@@trancount = 0) 
	BEGIN
		exec master..nqp_sp_error @pidx
		RETURN -1
	END
END
COMMIT TRANSACTION CreateParentJob
EXEC master..nqp_sp_done @pidx, @stime
RETURN 0


GO


