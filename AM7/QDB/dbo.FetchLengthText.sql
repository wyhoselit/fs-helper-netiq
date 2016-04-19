IF OBJECT_ID ( 'dbo.FetchLengthText', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchLengthText]
GO


CREATE PROCEDURE [dbo].[FetchLengthText]
	@propid int,
	@ds int OUT,
	@ds_len int OUT,
	@param int OUT,
	@param_len int OUT,
	@sched int OUT,
	@sched_len int OUT,
	@advance int OUT,
	@advance_len int OUT,
	@actiondef int OUT,
	@actiondef_len int OUT,
	@privateobj int OUT,
	@privateobj_len int OUT
WITH ENCRYPTION
AS

SELECT @ds=DataSourceXMLPt, @param=ParameterXMLPt, @sched=ScheduleXMLPt, @advance=AdvanceXMLPt,@actiondef=ActionDefXMLPt, @privateobj=PrivateObjListXMLPt
	FROM dbo.Props
	WHERE PropID=@propid
IF (@@ROWCOUNT<>1)
BEGIN
	RAISERROR('FetchLengthText: invalid propid %d',18,-1,@propid)
	RETURN -1
END

SELECT @ds_len = ISNULL(DATALENGTH(TextField),0) FROM dbo.TextPt WHERE TextPointerID = @ds
SELECT @param_len = ISNULL(DATALENGTH(TextField),0) FROM dbo.TextPt WHERE TextPointerID = @param
SELECT @sched_len = ISNULL(DATALENGTH(TextField),0) FROM dbo.TextPt WHERE TextPointerID = @sched
SELECT @advance_len = ISNULL(DATALENGTH(TextField),0) FROM dbo.TextPt WHERE TextPointerID = @advance
SELECT @actiondef_len = ISNULL(DATALENGTH(TextField),0) FROM dbo.TextPt WHERE TextPointerID = @actiondef
SELECT @privateobj_len = ISNULL(DATALENGTH(TextField),0) FROM dbo.TextPt WHERE TextPointerID = @privateobj

RETURN 0



GO


