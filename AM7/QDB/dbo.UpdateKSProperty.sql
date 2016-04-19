IF OBJECT_ID ( 'dbo.UpdateKSProperty', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateKSProperty]
GO


CREATE PROCEDURE [dbo].[UpdateKSProperty]
	@umbrellaksid int,
	@versid int, 
	@updateds bit,
	@ksdatasourcexml text,
	@updateparam bit,
	@ksparameterxml text,
	@updatesched bit,
	@ksschedulexml text,
	@updateaction bit,
	@ksactionxml text,
	@updateadvance bit,
	@ksadvancedxml text, 
	@ksdatasourcexmlid int = -1,
	@ksparameterxmlid int = -1,
	@ksschedulexmlid int = -1,
	@ksactionxmlid int = -1,
	@ksadvancedxmlid int = -1
WITH ENCRYPTION
AS
DECLARE @rc int 
DECLARE @del_ksdatasourcexmlid int, @del_ksparameterxmlid int, @del_ksschedulexmlid int, @del_ksactionxmlid int, @del_ksadvancedxmlid int
DECLARE @mt int
DECLARE @stime int, @pidx int
DECLARE @ksbagid int

exec master..nqp_sp_try 'UpdateKSProperty', @pidx output, @stime output

SELECT 	@del_ksdatasourcexmlid = KSDataSourceXMLPt , @del_ksparameterxmlid = KSParameterXMLPt, @del_ksschedulexmlid = KSScheduleXMLPt, 
	@del_ksactionxmlid = KSActionXMLPt, @del_ksadvancedxmlid = KSAdvancedXMLPt
	FROM dbo.KS 
	WHERE VirtualKSID = @umbrellaksid AND VersID = @versid 
IF (@@ROWCOUNT<>1 OR @@ERROR <> 0)
BEGIN
	RAISERROR('UpdateKSProperty: invalid ksid %d, versid %d', 18,-1,@umbrellaksid,@versid)
	exec master..nqp_sp_error @pidx
	RETURN -1
END

EXEC master..nq_time @mt output
BEGIN TRANSACTION UpdateKSProperty
SAVE TRANSACTION UpdateKSProperty

IF (@updateds = 1)
BEGIN
     IF (@ksdatasourcexmlid=-1)
     Begin
	EXEC @rc = dbo.CreateTextPt @ksdatasourcexml, @ksdatasourcexmlid OUT
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION UpdateKSProperty
		COMMIT TRANSACTION UpdateKSProperty
		exec master..nqp_sp_error @pidx
		RAISERROR('UpdateKSProperty: failed to update datasource, Umbrella KSID %d', 18, -1, @umbrellaksid)
		RETURN -1
	END
     END 
END
ELSE
	SELECT	@ksdatasourcexmlid = @del_ksdatasourcexmlid 

IF (@updateparam=1)
BEGIN
     IF (@ksparameterxmlid=-1)
     Begin
	EXEC @rc = dbo.CreateTextPt @ksparameterxml, @ksparameterxmlid OUT
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION UpdateKSProperty
		COMMIT TRANSACTION UpdateKSProperty
		exec master..nqp_sp_error @pidx
		RAISERROR('UpdateKSProperty: failed to update parameter, Umbrella KSID %d', 18, -1, @umbrellaksid)
		RETURN -1
	END
     END 
END
ELSE
	SELECT	@ksparameterxmlid = @del_ksparameterxmlid 

IF (@updatesched=1)
BEGIN
     IF (@ksschedulexmlid=-1)
     Begin
	EXEC @rc = dbo.CreateTextPt @ksschedulexml, @ksschedulexmlid OUT
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION UpdateKSProperty
		COMMIT TRANSACTION UpdateKSProperty
		exec master..nqp_sp_error @pidx
		RAISERROR('UpdateKSProperty: failed to update schedule, Umbrella KSID %d', 18, -1, @umbrellaksid)
		RETURN -1
	END
     END 
END
ELSE
	SELECT	@ksschedulexmlid = @del_ksschedulexmlid 

IF (@updateaction=1)
BEGIN
     IF (@ksactionxmlid=-1)
     Begin
	EXEC @rc = dbo.CreateTextPt @ksactionxml, @ksactionxmlid OUT
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION UpdateKSProperty
		COMMIT TRANSACTION UpdateKSProperty
		exec master..nqp_sp_error @pidx
		RAISERROR('UpdateKSProperty: failed to update action, Umbrella KSID %d', 18, -1, @umbrellaksid)
		RETURN -1
	END
     END 
END
ELSE
	SELECT	@ksactionxmlid = @del_ksactionxmlid 

IF (@updateadvance=1)
BEGIN
     IF (@ksadvancedxmlid=-1)
     Begin
	EXEC @rc = dbo.CreateTextPt @ksadvancedxml, @ksadvancedxmlid OUT
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION UpdateKSProperty
		COMMIT TRANSACTION UpdateKSProperty
		exec master..nqp_sp_error @pidx
		RAISERROR('UpdateKSProperty: failed to update advanced, Umbrella KSID %d', 18, -1, @umbrellaksid)
		RETURN -1
	END
     END 
END
ELSE
	SELECT	@ksadvancedxmlid = @del_ksadvancedxmlid 

UPDATE 	dbo.KS
	SET	KSDataSourceXMLPt = @ksdatasourcexmlid,
		KSParameterXMLPt = @ksparameterxmlid, 
		KSScheduleXMLPt = @ksschedulexmlid, 
		KSActionXMLPt = @ksactionxmlid, 
		KSAdvancedXMLPt = @ksadvancedxmlid,
		ModificationTime = @mt
	WHERE 	VirtualKSID = @umbrellaksid AND VersID = @versid 
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION UpdateKSProperty
	COMMIT TRANSACTION UpdateKSProperty
	exec master..nqp_sp_error @pidx
	RAISERROR('UpdateKSProperty: failed to update Instantiated KS with Umbrella KSID %d', 18, -1, @umbrellaksid)
	RETURN -1
END


SELECT @ksbagid = ParentVKSID 
	FROM VirtualKS 
	WHERE VirtualKSID = @umbrellaksid 
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION UpdateKSProperty
	COMMIT TRANSACTION UpdateKSProperty
	exec master..nqp_sp_error @pidx
	RAISERROR('UpdateKSProperty: failed to select ParentVKSID for VirtualKSID = %d', 18, -1, @umbrellaksid)
	RETURN -1
END
IF (@ksbagid IS NOT NULL)  
BEGIN
	IF EXISTS (SELECT 1 FROM dbo.MonitoringPolicy (NOLOCK) WHERE VirtualKSID = @ksbagid)  
	BEGIN
		WAITFOR DELAY '0:0:1.1'
		EXEC @rc = dbo.UpholdMonitoringPolicyForKSBag @ksbagid
		IF (@rc <>0) OR (@@ERROR<>0) OR (@rc IS NULL)
		BEGIN
			ROLLBACK TRANSACTION UpdateKSProperty
			COMMIT TRANSACTION UpdateKSProperty
			exec master..nqp_sp_error @pidx
			RAISERROR('UpdateKSProperty: failed to update advanced, Umbrella KSID %d', 18, -1, @umbrellaksid)
			RETURN -1
		END
	END
END

COMMIT TRANSACTION UpdateKSProperty
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


