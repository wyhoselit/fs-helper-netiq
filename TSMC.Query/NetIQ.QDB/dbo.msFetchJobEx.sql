IF OBJECT_ID ( 'dbo.msFetchJobEx', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[msFetchJobEx]
GO


CREATE PROCEDURE [dbo].[msFetchJobEx]
	@jobid int,	
	@machineobjid int output,
	@bagid int output,
	@ksname varchar(256) output,
    @langid int output,
	@status int output,
	@sourceid int output,
	@buildid varchar(20) output,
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
	@jobscript_pt int output,
	@jobscript_len int output
WITH ENCRYPTION
AS
DECLARE @stime int, @pidx int, @pjobid int, @propid int, @rc int, @versid int
exec master..nqp_sp_try 'msFetchJobEx', @pidx output, @stime output

SELECT 	@machineobjid = MachineObjID, @bagid = VirtualJobID, @pjobid = ParentJobID, @status = Status,
		@ksname = KSName, @langid = LangID, @buildid = BuildID, @sourceid = SourceID,
		@propid = PropID, @versid = VersID
	FROM    dbo.Job 
	WHERE 	JobID = @jobid
	AND Status & 0x08000000 = 0
	AND ParentJobID IS NOT NULL
IF (@@ROWCOUNT <> 1 OR (@status&0x08000000 = 0x08000000)) 
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('msFetchJobEx: invalid child jobid %d', 18, -1, @jobid)
	RETURN -1011 
END


Declare @machStatus int
Select @machStatus = Status & 0x01000000 From Object Where ObjID =@machineobjid 
IF (@machStatus >0)
	Select @machineobjid = NodeID From dbo.Job Where JobID = @jobid

EXEC @rc = dbo.FetchLengthText @propid, @ds OUT, @ds_len OUT, @param OUT, @param_len OUT, @sched OUT, @sched_len OUT,
	@advance OUT, @advance_len OUT, @action OUT, @action_len OUT, @privateobj OUT, @privateobj_len OUT
IF (@rc<>0)
BEGIN
	EXEC master..nqp_sp_error @pidx
	RAISERROR('msFetchJobEx: can not fetch the textpt and textlen for ChildJobID = %d', 18, -1, @jobid)
	RETURN -1
END
SELECT @jobscript_pt = S.JobScriptXMLPt, @jobscript_len = ISNULL(DATALENGTH(T.TextField),0)
 FROM dbo.TextPt T, dbo.ParentJobScript S (NOLOCK)
  WHERE S.VersID = @versid
  AND S.LangID = @langid
  AND S.JobID = @pjobid
  AND S.JobScriptXMLPt = T.TextPointerID
IF (@@ROWCOUNT <> 1)
BEGIN
	EXEC master..nqp_sp_error @pidx
	RAISERROR('msFetchJobEx: failed to get textpt of the parent job %d of childJobID= %d', 18, -1, @pjobid,@jobid)
	RETURN -1
END

EXEC master..nqp_sp_done @pidx, @stime
RETURN 0


GO


