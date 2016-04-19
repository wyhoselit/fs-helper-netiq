IF OBJECT_ID ( 'dbo.FetchKSProperty', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchKSProperty]
GO


CREATE PROCEDURE [dbo].[FetchKSProperty]  
	@umbrellaksid int,
	@versid int,
	@ksdsxmlpt int OUT,
	@ds_len int OUT,
	@ksparamxmlpt int OUT,
	@param_len int OUT,
	@ksschedxmlpt int OUT,
	@sched_len int OUT,
	@ksactionxmlpt int OUT,
	@action_len int OUT,
	@ksadvancexmlpt int OUT,
	@advance_len int OUT
WITH ENCRYPTION
AS


DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'FetchKSProperty', @pidx output, @stime output

SELECT 	@ksdsxmlpt = KSDataSourceXMLPt, @ksparamxmlpt = KSParameterXMLPt, 
	@ksschedxmlpt = KSScheduleXMLPt, @ksactionxmlpt = KSActionXMLPt, @ksadvancexmlpt = KSAdvancedXMLPt
	FROM 	dbo.KS 
	WHERE 	VirtualKSID = @umbrellaksid
	AND 	VersID = @versid 
IF (@@ROWCOUNT<>1 OR @@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('FetchKSProperty: invalid ksid %d, versid %d',18,-1,@umbrellaksid,@versid)
	RETURN -1
END

SELECT @ds_len = ISNULL(DATALENGTH(TextField),0) FROM dbo.TextPt WHERE TextPointerID = @ksdsxmlpt
IF (@@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('FetchKSProperty: select TextPt for @ds_len',18,-1)
	RETURN -1
END
SELECT @param_len = ISNULL(DATALENGTH(TextField),0) FROM dbo.TextPt WHERE TextPointerID = @ksparamxmlpt
IF (@@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('FetchKSProperty: select TextPt for @param_len',18,-1)
	RETURN -1
END
SELECT @sched_len = ISNULL(DATALENGTH(TextField),0) FROM dbo.TextPt WHERE TextPointerID = @ksschedxmlpt
IF (@@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('FetchKSProperty: select TextPt for @sched_len',18,-1)
	RETURN -1
END
SELECT @action_len = ISNULL(DATALENGTH(TextField),0) FROM dbo.TextPt WHERE TextPointerID = @ksactionxmlpt
IF (@@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('FetchKSProperty: select TextPt for @action_len',18,-1)
	RETURN -1
END
SELECT @advance_len = ISNULL(DATALENGTH(TextField),0) FROM dbo.TextPt WHERE TextPointerID = @ksadvancexmlpt
IF (@@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('FetchKSProperty: select TextPt for @advance_len',18,-1)
	RETURN -1
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0 


GO


