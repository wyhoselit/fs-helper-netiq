IF OBJECT_ID ( 'dbo.FetchViewJobCustomView', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchViewJobCustomView]
GO


CREATE PROCEDURE [dbo].[FetchViewJobCustomView]
WITH ENCRYPTION
AS


DECLARE @stime int, @pidx int

exec master..nqp_sp_try 'FetchViewJobCustomView', @pidx output, @stime output

CREATE TABLE #pjobs (
	ParentJobID int NOT NULL,
	_stopuserid varbinary (85) NULL ,
	_submituserid varbinary (85) NULL ,
	_pauseuserid varbinary (85) NULL ,
	_dropkpobjid int NULL,
	_machineobjid int NULL,
	_deleted int NULL,
	_total int NULL,
	_submittime int NULL,
	_pausetime int NULL,
	_lastruntime int NULL,
	_running int NULL,
	_stop int NULL,
	_close int NULL,
	_error int NULL,
	_greyout int NULL,
	_p_greyout int NULL
)

INSERT #pjobs (ParentJobID, 
	_stopuserid,
	_submituserid,
	_pauseuserid,
	_dropkpobjid,
	_machineobjid,
	_deleted, 
	_total, 
	_submittime, 
	_pausetime, 
	_lastruntime, 
	_running, _stop, 
	_close, _error, 
	_greyout)
 SELECT ParentJobID, 
	MAX( CASE WHEN Status&0x08000000 = 0x08000000 THEN 0x0 ELSE ISNULL(StopUserID,0) END),
	MAX( CASE WHEN Status&0x08000000 = 0x08000000 THEN 0x0 ELSE ISNULL(SubmitUserID,0) END),
	MAX( CASE WHEN Status&0x08000000 = 0x08000000 THEN 0x0 ELSE ISNULL(PauseUserID,0) END),
	MAX( CASE WHEN Status&0x08000000 = 0x08000000 THEN 0 ELSE ISNULL(DropKPObjID,0) END),
	MAX( CASE WHEN Status&0x08000000 = 0x08000000 THEN 0 ELSE ISNULL(MachineObjID,0) END),
	SUM (CASE WHEN Status&0x08000000 = 0x08000000 THEN 1 ELSE 0 END),
	COUNT(*), 
	MAX(CASE WHEN Status & 0x08000000=0x08000000 THEN 0 ELSE ISNULL(SubmitTime,0) END),
	MAX(CASE WHEN Status & 0x08000000=0x08000000 THEN 0 ELSE ISNULL(PauseTime,0) END),
	MAX(CASE WHEN Status & 0x08000000=0x08000000 THEN 0 ELSE ISNULL(LastRunTime,0) END),
	SUM (CASE WHEN Status&0x080000FF=1 THEN 1 ELSE 0 END),
	SUM (CASE WHEN (Status&0x080000FF=4 OR Status&0x080000FF=0x40) THEN 1 ELSE 0 END),
	SUM (CASE WHEN Status&0x080000FF=0x10 THEN 1 ELSE 0 END),
	SUM (CASE WHEN Status&0x080000FF=0x80 THEN 1 ELSE 0 END),
	SUM (CASE WHEN Status&0xA8000000=0x20000000 THEN 1 ELSE 0 END)
  FROM #jobs 
  WHERE ParentJobID IS NOT NULL
  GROUP BY ParentJobID

UPDATE #pjobs 
 SET _p_greyout = CASE WHEN _greyout>0 AND _greyout=_total-_deleted THEN 0x20000000 ELSE 0 END,
     _machineobjid = CASE WHEN _total-_deleted>1 THEN NULL ELSE _machineobjid END,
     _stopuserid = CASE WHEN _stopuserid = 0x0 THEN NULL ELSE _stopuserid END,
     _pauseuserid = CASE WHEN _pauseuserid = 0x0 THEN NULL ELSE _pauseuserid END,
     _submituserid = CASE WHEN _submituserid = 0x0 THEN NULL ELSE _submituserid END



create index temp_jobs on #jobs (JobID)
create index temp_pjobs on #pjobs (ParentJobID)


UPDATE #jobs
  SET Status = CASE
		WHEN _total=_deleted THEN 0x08000000
		WHEN _running>0 THEN Status&0xDFFFFF00|_p_greyout|0x1		
		WHEN _total=_close+_deleted THEN Status&0xDFFFFF00|_p_greyout|0x10	
		WHEN (_total=_error+_deleted) OR (_total=_error+_close+_deleted) THEN Status&0xDFFFFF00|_p_greyout|0x80 
		WHEN (_total=_stop+_error+_deleted) OR (_total=_stop+_close+_error+_deleted) THEN Status&0xDFFFFF00|_p_greyout|4 
		ELSE Status&0xDFFFFF00|_p_greyout|0x20		
		END,
	ChildCount=_total - _deleted,
	ChildRunningCount=_running,
	ChildOpenCount=_total-_close-_deleted,
	ChildStopCount=_stop,
	ChildErrorCount=_error,
	SubmitTime=CASE WHEN (_submittime=0 OR _submittime IS NULL) THEN SubmitTime ELSE _submittime END,
	PauseTime= CASE WHEN (_pausetime=0 OR _pausetime IS NULL) THEN NULL ELSE _pausetime END,
	LastRunTime=CASE WHEN (_lastruntime=0 OR _lastruntime IS NULL) THEN LastRunTime ELSE _lastruntime END,
	MachineObjID = _machineobjid,
	DropKPObjID = _dropkpobjid,
	StopUserID = _stopuserid,
	PauseUserID = _pauseuserid,
	SubmitUserID = _submituserid

  FROM #jobs A, #pjobs B 
  WHERE A.JobID = B.ParentJobID
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('FetchViewJobCustomView: error in (UPDATE dbo.Job Set Status = ...); ', 18, -1)
	exec master..nqp_sp_error @pidx
	RETURN -1
END

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


