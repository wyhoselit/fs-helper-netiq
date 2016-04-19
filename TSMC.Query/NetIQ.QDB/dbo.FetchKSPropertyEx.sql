IF OBJECT_ID ( 'dbo.FetchKSPropertyEx', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchKSPropertyEx]
GO


CREATE PROCEDURE [dbo].[FetchKSPropertyEx]
	@vksid int,
	@versid int,
	@ksname varchar(256) OUT,
	@status int OUT,
	@platform int OUT,
	@langmask int OUT,
	@desc varchar(255) OUT,
	@help varchar(255) OUT,
	@buildid varchar(20) OUT,
	@sourceid int OUT,
	@delim varchar(10) OUT,
	@pathdelim varchar(10) OUT,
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
exec master..nqp_sp_try 'FetchKSPropertyEx', @pidx output, @stime output
IF EXISTS (SELECT 1 FROM dbo.KS WHERE VirtualKSID = @vksid AND VersID = @versid)
BEGIN
	SELECT 	@ksdsxmlpt = KSDataSourceXMLPt, @ksparamxmlpt = KSParameterXMLPt, 
		@ksschedxmlpt = KSScheduleXMLPt, @ksactionxmlpt = KSActionXMLPt, @ksadvancexmlpt = KSAdvancedXMLPt,
		@ksname=Name, @platform=Platform, @status=Status, @langmask=LangID, @desc=Description, @help=Help, 
		@buildid=BuildID, @sourceid=SourceID, @delim=Delimiter, @pathdelim=PathDelimiter
		FROM 	dbo.KS 
		WHERE 	VirtualKSID = @vksid
		AND 	VersID = @versid 
	IF (@@ROWCOUNT <> 1)
	BEGIN
	  exec master..nqp_sp_error @pidx
	  RAISERROR('FetchKSPropertyEx: invalid virtualksid %d, versid %d',18,-1,@vksid,@versid)
	  RETURN -1
	END
END
ELSE IF EXISTS (SELECT 1 FROM dbo.__KS WHERE VirtualKSID = @vksid AND VersID = @versid)
BEGIN
	SELECT 	@ksdsxmlpt = KSDataSourceXMLPt, @ksparamxmlpt = KSParameterXMLPt, 
		@ksschedxmlpt = KSScheduleXMLPt, @ksactionxmlpt = KSActionXMLPt, @ksadvancexmlpt = KSAdvancedXMLPt,
		@ksname=Name, @platform=Platform, @status=Status, @langmask=LangID, @desc=Description, @help=Help, 
		@buildid=BuildID, @sourceid=SourceID, @delim=Delimiter, @pathdelim=PathDelimiter
		FROM 	dbo.__KS 
		WHERE 	VirtualKSID = @vksid
		AND 	VersID = @versid 
	IF (@@ROWCOUNT <> 1)
	BEGIN
	  exec master..nqp_sp_error @pidx
	  RAISERROR('FetchKSPropertyEx: invalid __virtualksid %d, __versid %d',18,-1,@vksid,@versid)
	  RETURN -1
	END
END
ELSE IF EXISTS (SELECT 1 FROM dbo.__KS WHERE VirtualKSID = @vksid)
BEGIN
	SELECT 	@ksdsxmlpt = KSDataSourceXMLPt, @ksparamxmlpt = KSParameterXMLPt, 
		@ksschedxmlpt = KSScheduleXMLPt, @ksactionxmlpt = KSActionXMLPt, @ksadvancexmlpt = KSAdvancedXMLPt,
		@ksname=Name, @platform=Platform, @status=Status, @langmask=LangID, @desc=Description, @help=Help, 
		@buildid=BuildID, @sourceid=SourceID, @delim=Delimiter, @pathdelim=PathDelimiter
		FROM 	dbo.__KS 
		WHERE 	VirtualKSID = @vksid
	IF (@@ROWCOUNT <> 1)
	BEGIN
	  exec master..nqp_sp_error @pidx
	  RAISERROR('FetchKSPropertyEx: invalid __virtualksid %d, no restriction on VersID',18,-1,@vksid)
	  RETURN -1
	END
END
ELSE 
BEGIN
	SELECT 	@ksdsxmlpt = KSDataSourceXMLPt, @ksparamxmlpt = KSParameterXMLPt, 
		@ksschedxmlpt = KSScheduleXMLPt, @ksactionxmlpt = KSActionXMLPt, @ksadvancexmlpt = KSAdvancedXMLPt,
		@ksname=Name, @platform=Platform, @status=Status, @langmask=LangID, @desc=Description, @help=Help, 
		@buildid=BuildID, @sourceid=SourceID, @delim=Delimiter, @pathdelim=PathDelimiter
		FROM 	dbo.KS 
		WHERE 	VirtualKSID = @vksid
	IF (@@ROWCOUNT <> 1)
	BEGIN
	  exec master..nqp_sp_error @pidx
	  RAISERROR('FetchKSPropertyEx: invalid virtualksid %d, no restriction on VersID',18,-1,@vksid)
	  RETURN -1
	END
END

SELECT @ds_len = ISNULL(DATALENGTH(TextField),0) FROM dbo.TextPt WHERE TextPointerID = @ksdsxmlpt
SELECT @param_len = ISNULL(DATALENGTH(TextField),0) FROM dbo.TextPt WHERE TextPointerID = @ksparamxmlpt
SELECT @sched_len = ISNULL(DATALENGTH(TextField),0) FROM dbo.TextPt WHERE TextPointerID = @ksschedxmlpt
SELECT @action_len = ISNULL(DATALENGTH(TextField),0) FROM dbo.TextPt WHERE TextPointerID = @ksactionxmlpt
SELECT @advance_len = ISNULL(DATALENGTH(TextField),0) FROM dbo.TextPt WHERE TextPointerID = @ksadvancexmlpt
exec master..nqp_sp_done @pidx, @stime
RETURN 0 



GO


