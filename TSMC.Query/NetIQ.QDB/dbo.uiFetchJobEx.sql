IF OBJECT_ID ( 'dbo.uiFetchJobEx', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[uiFetchJobEx]
GO


CREATE PROCEDURE [dbo].[uiFetchJobEx]
	@jobid int,
	@versid int,
	@ksname varchar(256) output,
	@status int output,
	@param int output,
	@param_len int output,
	@sched int output,
	@sched_len int output,
	@ds int output,
	@ds_len int output,
	@advance int output,
	@advance_len int output,
	@action int output,
	@action_len int output,
	@privateobj int output,
	@privateobj_len int output,
	@cjob_versid int output
WITH ENCRYPTION
AS
DECLARE @stime int, @pidx int, @pjobid int, @propid int, @rc int
EXEC master..nqp_sp_try 'uiFetchJobEx', @pidx output, @stime output

SELECT @pjobid = ParentJobID, @status = Status, @ksname = KSName, @propid = PropID, @cjob_versid = VersID
 FROM dbo.Job WHERE JobID = @jobid AND Status & 0x08000000=0
IF (@@ROWCOUNT <> 1)
BEGIN
	EXEC master..nqp_sp_error @pidx
	RAISERROR('uiFetchJobEx: invalid jobid %d', 18, -1, @jobid)
	RETURN -1011 
END

IF (@pjobid IS NOT NULL) 
BEGIN
	
	EXEC @rc = dbo.FetchLengthText @propid, @ds OUT, @ds_len OUT, @param OUT, @param_len OUT, @sched OUT, @sched_len OUT,
		@advance OUT, @advance_len OUT, @action OUT, @action_len OUT, @privateobj OUT, @privateobj_len OUT
	IF (@rc<>0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR('uiFetchJobEx: can not fetch the textpt and textlen for Child JobID = %d', 18, -1, @jobid)
		RETURN -1
	END
END
ELSE  
BEGIN
	SELECT @propid = PropID FROM dbo.ParentJobProperty WHERE JobID = @jobid AND VersID = @versid
	IF (@@ROWCOUNT <> 1)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR('uiFetchJobEx: ParentJobID= %d, has corrupt PropID', 18, -1, @jobid)
		RETURN -1
	END

	EXEC @rc = dbo.FetchLengthText @propid, @ds OUT, @ds_len OUT, @param OUT, @param_len OUT, @sched OUT, @sched_len OUT,
		@advance OUT, @advance_len OUT, @action OUT, @action_len OUT, @privateobj OUT, @privateobj_len OUT
	IF (@rc<>0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR('uiFetchJobEx: can not fetch the textpt and textlen for Parent JobID = %d', 18, -1, @jobid)
		RETURN -1
	END
END

EXEC master..nqp_sp_done @pidx, @stime
RETURN 0


GO


