IF OBJECT_ID ( 'dbo.PropagateKSToMemberKS', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[PropagateKSToMemberKS]
GO




CREATE PROCEDURE [dbo].[PropagateKSToMemberKS]
	@vksid int,	
	@datasource int, 
	@parameter int, 
	@schedule int,
	@advanced int,
	@action int,
	@script int,
	@versid int,
	@ksbagid int
WITH ENCRYPTION
AS

DECLARE @targetvksid int,@entitytype int
DECLARE @rc int,@ksidsrc int,@ksiddest int
DECLARE @mt int
DECLARE @stime int, @pidx int
DECLARE @memberksname varchar(256),@ksgname varchar(256)
DECLARE @propksname varchar(256)
DECLARE @testksname varchar(256)
DECLARE @dspt int
DECLARE @parampt int
DECLARE @schedpt int
DECLARE @actionpt int
DECLARE @scriptpt int
DECLARE @advancept int
DECLARE @scriptxmlpt int
DECLARE @pt int
DECLARE @w_ksbagid int

exec master..nqp_sp_try 'PropagateKSToMemberKS', @pidx output, @stime output
EXEC master..nq_time @mt output
BEGIN TRANSACTION PropagateKSToMemberKS
SAVE TRANSACTION PropagateKSToMemberKS
SELECT @propksname = Name 
	FROM dbo.VirtualKS 
	WHERE VirtualKSID = @vksid
IF (@@ERROR <> 0) OR (@@ROWCOUNT <> 1)
BEGIN
	ROLLBACK TRANSACTION PropagateKSToMemberKS
	COMMIT TRANSACTION PropagateKSToMemberKS
	exec master..nqp_sp_error @pidx
	RAISERROR('PropagateKSToMemberKS: Error no (or more than one) Virtual KS with VirtualKSID = %d, (orig)', 18, -1, @vksid)
	RETURN -1
END
IF (@ksbagid = -1)
BEGIN	
	SET @testksname = '%:'+@propksname
	DECLARE ksbagid1_cursor CURSOR FOR
		SELECT DISTINCT ParentVKSID 
		FROM dbo.VirtualKS 
		WHERE ParentVKSID IS NOT NULL 
		AND Name LIKE @testksname
	OPEN ksbagid1_cursor
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION PropagateKSToMemberKS
		COMMIT TRANSACTION PropagateKSToMemberKS
		DEALLOCATE ksbagid1_cursor
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToMemberKS: Error ksbagid1_cursor', 18, -1)
		RETURN -1
	END
	FETCH NEXT FROM ksbagid1_cursor INTO @w_ksbagid
	WHILE (@@FETCH_STATUS = 0)
	BEGIN
		EXEC @rc = dbo.PropagateKSToMemberKS @vksid, @datasource, @parameter, @schedule, @advanced, @action,
			@script, @versid, @w_ksbagid
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
		BEGIN
			DEALLOCATE ksbagid1_cursor
			ROLLBACK TRANSACTION PropagateKSToMemberKS
			COMMIT TRANSACTION PropagateKSToMemberKS
			exec master..nqp_sp_error @pidx
			RAISERROR('PropagateKSToMemberKS: Error executing PropagateKSToMemberKS in recursive form', 18, -1)
			RETURN -1
		END
		FETCH NEXT FROM ksbagid1_cursor INTO @w_ksbagid
	END
	DEALLOCATE ksbagid1_cursor
	COMMIT TRANSACTION PropagateKSToMemberKS
	exec master..nqp_sp_done @pidx, @stime
	RETURN 0
END

SET @memberksname = CONVERT(VARCHAR(10), @ksbagid) + ':'+@propksname
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION PropagateKSToMemberKS
	COMMIT TRANSACTION PropagateKSToMemberKS
	exec master..nqp_sp_error @pidx
	RAISERROR('PropagateKSToMemberKS: Error setting @memberksname', 18, -1)
	RETURN -1
END
SELECT @targetvksid = VirtualKSID 
	FROM dbo.VirtualKS 
	WHERE Name = @memberksname
IF (@@ERROR <> 0) OR (@@ROWCOUNT <> 1)
BEGIN
	ROLLBACK TRANSACTION PropagateKSToMemberKS
	COMMIT TRANSACTION PropagateKSToMemberKS
	exec master..nqp_sp_error @pidx
	RAISERROR('PropagateKSToMemberKS: Error no (or more than one) Virtual KS with Name = %s, (target)', 18, -1, @memberksname)
	RETURN -1
END
IF (@datasource = 1) 
BEGIN	
	SET @pt = NULL
	SELECT @pt = KSDataSourceXMLPt 
		FROM dbo.KS 
		WHERE VirtualKSID = @vksid
		AND VersID = @versid
	IF (@@ERROR<>0) OR (@@ROWCOUNT<>1) 
	BEGIN
		ROLLBACK TRANSACTION PropagateKSToMemberKS
		COMMIT TRANSACTION PropagateKSToMemberKS
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToMemberKS: Error retrieving KSDataSourceXMLPt for VKSID = %d, VersID = %d', 18, -1, @vksid, @versid)
		RETURN -1
	END
	EXEC @rc = dbo.CreateTextPtID @pt, @dspt OUTPUT
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION PropagateKSToMemberKS
		COMMIT TRANSACTION PropagateKSToMemberKS
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToMemberKS: Error executing CreateTextPtID for DataSource', 18, -1)
		RETURN -1
	END
END
IF (@parameter = 1) 
BEGIN	
	SET @pt = NULL
	SELECT @ksidsrc = KSID,@pt = KSParameterXMLPt 
		FROM dbo.KS 
		WHERE VirtualKSID = @vksid
		AND VersID = @versid
	IF (@@ERROR<>0) OR (@@ROWCOUNT<>1) 
	BEGIN
		ROLLBACK TRANSACTION PropagateKSToMemberKS
		COMMIT TRANSACTION PropagateKSToMemberKS
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToMemberKS: Error retrieving KSParameterXMLPt for VKSID = %d, VersID = %d', 18, -1, @vksid, @versid)
		RETURN -1
	END
	EXEC @rc = dbo.CreateTextPtID @pt, @parampt OUTPUT
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION PropagateKSToMemberKS
		COMMIT TRANSACTION PropagateKSToMemberKS
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToMemberKS: Error executing CreateTextPtID for Parameter', 18, -1)
		RETURN -1
	END
	
	
	SELECT @ksiddest = KSID FROM dbo.KS WHERE VersID = @versid
		AND VirtualKSID = @targetvksid
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION PropagateKSToMemberKS
		COMMIT TRANSACTION PropagateKSToMemberKS
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToMemberKS: Error getting ksid , VirtualKSID = %d', 18, -1,@targetvksid)
		RETURN -1
	END
	SELECT @ksgname = Name FROM dbo.VirtualKS WHERE VirtualKSID = @ksbagid
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION PropagateKSToMemberKS
		COMMIT TRANSACTION PropagateKSToMemberKS
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToMemberKS: Error getting ksgname Vksid = %d', 18, -1,@ksbagid)
		RETURN -1
	END
	SELECT @entitytype = dbo.MPex_fnGetEntityType(N'KS')
	EXEC @rc = dbo.MPex_DeleteParamOverrides @ksiddest,@versid,@entitytype
	IF (@rc <> 0)
	BEGIN
		ROLLBACK TRANSACTION PropagateKSToMemberKS
		COMMIT TRANSACTION PropagateKSToMemberKS
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToMemberKS: Error removing overrides ksid = %d', 18, -1,@ksiddest)
		RETURN -1
	END
							
	
	IF EXISTS(SELECT 1 FROM dbo.ParameterOverrides WHERE entityid = @ksidsrc AND
				versid = @versid AND entitytype = @entitytype AND
				(status & dbo.MPex_fnGetOverrideStatusFromName(N'OVERRIDE_STATUS_DELETED') = 0))
	BEGIN
		INSERT dbo.ParameterOverrides (entityid,versid,entitytype,actionkp,
				ksname,propname,proptype,objid,status,valuestamp,
				parentjobid,paramindex,ksgname)
		SELECT @ksiddest,@versid,@entitytype,
					'',@memberksname,propname,proptype,NULL,status,NULL,
					NULL,paramindex,@ksgname
		FROM dbo.ParameterOverrides
		WHERE 
			entityid = @ksidsrc AND
			versid = @versid AND entitytype = @entitytype AND
			(status & dbo.MPex_fnGetOverrideStatusFromName(N'OVERRIDE_STATUS_DELETED') = 0)	
	END
END
IF (@schedule = 1) 
BEGIN	
	SET @pt = NULL
	SELECT @pt = KSScheduleXMLPt 
		FROM dbo.KS 
		WHERE VirtualKSID = @vksid
		AND VersID = @versid
	IF (@@ERROR<>0) OR (@@ROWCOUNT<>1) 
	BEGIN
		ROLLBACK TRANSACTION PropagateKSToMemberKS
		COMMIT TRANSACTION PropagateKSToMemberKS
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToMemberKS: Error retrieving KSScheduleXMLPt for VKSID = %d, VersID = %d', 18, -1, @vksid, @versid)
		RETURN -1
	END
	EXEC @rc = dbo.CreateTextPtID @pt, @schedpt OUTPUT
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION PropagateKSToMemberKS
		COMMIT TRANSACTION PropagateKSToMemberKS
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToMemberKS: Error executing CreateTextPtID for Schedule', 18, -1)
		RETURN -1
	END
END
IF (@advanced = 1) 
BEGIN	
	SET @pt = NULL
	SELECT @pt = KSAdvancedXMLPt 
		FROM dbo.KS 
		WHERE VirtualKSID = @vksid
		AND VersID = @versid
	IF (@@ERROR<>0) OR (@@ROWCOUNT<>1) 
	BEGIN
		ROLLBACK TRANSACTION PropagateKSToMemberKS
		COMMIT TRANSACTION PropagateKSToMemberKS
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToMemberKS: Error retrieving KSAdvancedXMLPt for VKSID = %d, VersID = %d', 18, -1, @vksid, @versid)
		RETURN -1
	END
	EXEC @rc = dbo.CreateTextPtID @pt, @advancept OUTPUT
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION PropagateKSToMemberKS
		COMMIT TRANSACTION PropagateKSToMemberKS
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToMemberKS: Error executing CreateTextPtID for Advanced', 18, -1)
		RETURN -1
	END
END
IF (@action = 1) 
BEGIN	
	SET @pt = NULL
	SELECT @pt = KSActionXMLPt 
		FROM dbo.KS 
		WHERE VirtualKSID = @vksid
		AND VersID = @versid
	IF (@@ERROR<>0) OR (@@ROWCOUNT<>1) 
	BEGIN
		ROLLBACK TRANSACTION PropagateKSToMemberKS
		COMMIT TRANSACTION PropagateKSToMemberKS
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToMemberKS: Error retrieving KSActionXMLPt for VKSID = %d, VersID = %d', 18, -1, @vksid, @versid)
		RETURN -1
	END
	EXEC @rc = dbo.CreateTextPtID @pt, @actionpt OUTPUT
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION PropagateKSToMemberKS
		COMMIT TRANSACTION PropagateKSToMemberKS
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToMemberKS: Error executing CreateTextPtID for Action', 18, -1)
		RETURN -1
	END
END
IF (@script = 1) 
BEGIN  

	DECLARE @buildid varchar(20)
	DECLARE @sourceid int
	SELECT @buildid = BuildID, @sourceid = SourceID
		FROM dbo.KS 
		WHERE Name = @propksname
		AND VersID = @versid
	IF (@@ERROR<>0) OR (@@ROWCOUNT<>1) 
	BEGIN
		ROLLBACK TRANSACTION PropagateKSToJob
		COMMIT TRANSACTION PropagateKSToJob
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToJob: Error retrieving BuildID and SourceID for VKSID = %d, VersID = %d', 18, -1, @vksid, @versid)
		RETURN -1
	END
	SET @pt = NULL
	SELECT @pt = KSScriptXMLPt 
		FROM dbo.KSScript 
		WHERE Name = @propksname
		AND VersID = @versid
	IF (@@ERROR<>0) OR (@@ROWCOUNT<>1) 
	BEGIN
		ROLLBACK TRANSACTION PropagateKSToJob
		COMMIT TRANSACTION PropagateKSToJob
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToJob: Error retrieving KSScriptXMLPt for VKSID = %d, VersID = %d', 18, -1, @vksid, @versid)
		RETURN -1
	END
	EXEC @rc = dbo.CreateTextPtID @pt, @scriptxmlpt OUTPUT
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION PropagateKSToMemberKS
		COMMIT TRANSACTION PropagateKSToMemberKS
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToMemberKS: Error executing CreateTextPtID for Script', 18, -1)
		RETURN -1
	END
	UPDATE dbo.KSScript
		SET KSScriptXMLPt = @scriptxmlpt
		WHERE Name = @memberksname
		AND VersID = @versid
	IF (@@ERROR <> 0) 
	BEGIN
		ROLLBACK TRANSACTION PropagateKSToMemberKS
		COMMIT TRANSACTION PropagateKSToMemberKS
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKSToMemberKS: Error executing CreateTextPtID for Script', 18, -1)
		RETURN -1
	END
END
UPDATE dbo.KS
	SET 	KSDataSourceXMLPt = (CASE WHEN @dspt IS NOT NULL THEN @dspt ELSE KSDataSourceXMLPt END),
	KSParameterXMLPt = (CASE WHEN @parampt IS NOT NULL THEN @parampt ELSE KSParameterXMLPt END),
	KSScheduleXMLPt = (CASE WHEN @schedpt IS NOT NULL THEN @schedpt ELSE KSScheduleXMLPt END),
	KSActionXMLPt = (CASE WHEN @actionpt IS NOT NULL THEN @actionpt ELSE KSActionXMLPt END),
	KSAdvancedXMLPt = (CASE WHEN @advancept IS NOT NULL THEN @advancept ELSE KSAdvancedXMLPt END),
	BuildID = CASE WHEN @script = 1 THEN @buildid ELSE BuildID END,
	SourceID = CASE WHEN @script = 1 THEN @sourceid ELSE SourceID END
	WHERE VirtualKSID = @targetvksid
	AND VersID = @versid
IF (@@ERROR<>0) 
BEGIN
	ROLLBACK TRANSACTION PropagateKSToMemberKS
	COMMIT TRANSACTION PropagateKSToMemberKS
	exec master..nqp_sp_error @pidx
	RAISERROR('PropagateKSToMemberKS: Error KS--XMLPts for dbo.KS for VKSID = %d, VersID = @versid', 18, -1, @targetvksid, @versid)
	RETURN -1
END
EXEC @rc = dbo.UpholdMonitoringPolicyForKSBag @ksbagid
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	ROLLBACK TRANSACTION PropagateKSToMemberKS
	COMMIT TRANSACTION PropagateKSToMemberKS
	exec master..nqp_sp_error @pidx
	RAISERROR('PropagateKSToMemberKS: Error while executing UpholdMonitoringPolicy', 18, -1)
	RETURN -1
END
COMMIT TRANSACTION PropagateKSToMemberKS
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


