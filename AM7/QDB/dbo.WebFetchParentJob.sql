IF OBJECT_ID ( 'dbo.WebFetchParentJob', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[WebFetchParentJob]
GO


CREATE PROCEDURE [dbo].[WebFetchParentJob]
	@rowsperpage int, 
	@pagenum int,
	@viewid int,
	@sqlclause varchar(8000), 
	@orderby varchar (200)

WITH ENCRYPTION
AS
SET NOCOUNT ON

create table #tmp_WebParentJob (
	id INT IDENTITY (1,1) PRIMARY KEY CLUSTERED,
	ParentJobID int NULL
)
create table #tmp_WebParentJob2 (
	ParentJobID int NULL
)
create table #tmp_WebParentJobFinal (
	ParentJobID int NULL
)
create table #tmp_results (
	SortStatus int NOT NULL,
	JobID int NOT NULL ,
	KSName varchar (40) NOT NULL ,	
	Status int NULL ,
	SubmitUserID varbinary (85) NULL ,
	SubmitTime int NULL ,
	PauseTime int NULL ,
	ChildCount int NOT NULL,
	TotalPages int NOT NULL,
	RecordCount int NOT NULL
)
create table #ChildrenJobs (
	JobID int NOT NULL ,
	ParentJobID int NULL ,
	SubmitTime int NULL,
	PauseTime int NULL,
	Status int NULL
)
CREATE TABLE #pjobs (
	ParentJobID int NOT NULL,
	_total int NULL,
	_submittime int NULL,
	_pausetime int NULL,
	_lastruntime int NULL,
	_running int NULL,
	_stop int NULL,
	_close int NULL,
	_error int NULL,
)
DECLARE @rowcounter int
DECLARE @del_rowcounter int
DECLARE @totpages int
DECLARE @mapid int
DECLARE @recordcount int
DECLARE @stime int, @pidx int
DECLARE @szOrderBy varchar(200)
DECLARE @nSearchIdx int

exec master..nqp_sp_try 'WebFetchParentJob', @pidx output, @stime output

SELECT @mapid = v.MapID FROM dbo.Views v(NOLOCK) WHERE v.ViewID = @viewid
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('WebFetchParentJob: Failed to retrieve @mapid for ViewID = %d',18,-1, @viewid)
	RETURN -1
END
IF (@mapid IS NULL)
BEGIN

	SELECT @sqlclause = '
INSERT #tmp_WebParentJob2 (ParentJobID)
 SELECT distinct j.JobID AS ParentJobID
  FROM dbo.Job j(NOLOCK), dbo.Job jj(NOLOCK), JobObject o(NOLOCK), dbo.ViewServerObject v(NOLOCK)
   WHERE jj.JobID = o.JobID
   AND o.RootSrvObjID=v.SrvObjID
   AND jj.ParentJobID=j.JobID
   AND j.Status&0x08000000 <> 0x08000000
   AND v.ViewID = ' + CONVERT(varchar(10), @viewid) + '
' +  @sqlclause + '
SET ROWCOUNT 0'
	IF (@@ERROR<>0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('WebFetchParentJob: Failed to set @sqlclause for @mapid IS NULL',18,-1)
		RETURN -1
	END
END
ELSE
BEGIN

	SELECT @sqlclause = '
INSERT #tmp_WebParentJob2 (ParentJobID)
 SELECT distinct j.JobID AS ParentJobID
  FROM dbo.Job j(NOLOCK), dbo.Job jj(NOLOCK), JobObject jo(NOLOCK), dbo.ViewHierarchy v(NOLOCK)
   WHERE jj.JobID = jo.JobID
   AND jo.TargetObjID=v.ObjID
   AND jj.ParentJobID=j.JobID
   AND j.Status & 0x08000000 <> 0x08000000
   AND v.Status & 0x08000000 <> 0x08000000
   AND v.ViewID = ' + CONVERT(varchar(10), @viewid) + '
' +  @sqlclause + '
SET ROWCOUNT 0'
	IF (@@ERROR<>0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('WebFetchParentJob: Failed to set @sqlclause for @mapid IS NOT NULL',18,-1)
		RETURN -1
	END
END
EXEC (@sqlclause)
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('WebFetchParentJob: Failed to execute @sqlclause insert into tmp_WebParentJob2',18,-1)
	RETURN -1
END

SELECT @sqlclause = '
INSERT INTO #tmp_WebParentJob (ParentJobID)
 select j.JobID
  from #tmp_WebParentJob2 A, Job j(NOLOCK)
   where A.ParentJobID = j.JobID
' + @orderby
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('WebFetchParentJob: Failed to set @sqlclause for insert into tmp_WebParentJob',18,-1)
	RETURN -1
END
EXEC (@sqlclause)
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('WebFetchParentJob: Failed to execute @sqlclause for insert into tmp_WebParentJob',18,-1)
	RETURN -1
END

SELECT @recordcount = COUNT(*)
 FROM #tmp_WebParentJob
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('WebFetchParentJob: Failed to set @recordcount for tmp_WebParentJob',18,-1)
	RETURN -1
END
SELECT @totpages = CEILING(@recordcount*1.0/@rowsperpage*1.0)

IF (@pagenum > @totpages)
BEGIN
	SET @pagenum = @totpages
 END
SET @rowcounter = @rowsperpage * @pagenum
SET @del_rowcounter = @rowcounter - @rowsperpage

trim_step:
BEGIN
	IF (@del_rowcounter > 0)
	BEGIN
		SET ROWCOUNT @del_rowcounter
		DELETE #tmp_WebParentJob 
		IF (@@ERROR<>0)
		BEGIN
			exec master..nqp_sp_error @pidx
			RAISERROR('WebFetchParentJob: Failed to DELETE from tmp_WebParentJob',18,-1)
			RETURN -1
		END
	END
END
set ROWCOUNT @rowsperpage
INSERT into #tmp_WebParentJobFinal
	select ParentJobID from #tmp_WebParentJob

return_step:
BEGIN	
set @sqlclause = 'insert into #tmp_results SELECT distinct SortStatus = 
CASE (j.Status&0xff) WHEN 0 THEN 0 WHEN 1 THEN 8 WHEN 2 THEN 5 WHEN 4 THEN 1 WHEN 8 THEN 6 WHEN 16 THEN 2 WHEN 32 THEN 7 WHEN 64 THEN 3 WHEN 128 THEN 4 ELSE 10 END,
		j.JobID, j.KSName, j.Status, j.SubmitUserID, j.SubmitTime, j.PauseTime, j.ChildCount, ' + CONVERT(varchar(10), @totpages) + ' TotalPages, ' + CONVERT(varchar(10), @recordcount) + ' RecordCount
	 FROM dbo.Job j(NOLOCK), #tmp_WebParentJobFinal B
	  WHERE j.JobID = B.ParentJobID'

exec (@sqlclause)
	IF (@@ERROR<>0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('WebFetchParentJob: Failed to SELECT OUT from #tmp_WebParentJob',18,-1)
		RETURN -1
	END
	SET ROWCOUNT 0
IF (@mapid IS NOT NULL)
BEGIN


  INSERT INTO #ChildrenJobs
    SELECT distinct J.JobID, J.ParentJobID, J.SubmitTime, J.PauseTime, J.Status
    FROM Job J, #tmp_WebParentJobFinal B, ViewHierarchy V(NOLOCK), JobObject O(NOLOCK)
    WHERE J.ParentJobID = B.ParentJobID
      AND V.ViewID = @viewid
      AND V.ObjID = O.TargetObjID
      AND O.JobID = J.JobID
      AND J.Status & 0x08000000 = 0
      AND V.Status & 0x08000000 = 0
INSERT #pjobs (ParentJobID, _total, _submittime, _pausetime,
	_running, _stop, 
	_close, _error)
 SELECT ParentJobID, COUNT(*), MAX(ISNULL(SubmitTime,0)),MAX(ISNULL(PauseTime,0)),
	SUM (CASE WHEN Status&0x080000FF=1 THEN 1 ELSE 0 END),
	SUM (CASE WHEN (Status&0x080000FF=4 OR Status&0x080000FF=0x40) THEN 1 ELSE 0 END),
	SUM (CASE WHEN Status&0x080000FF=0x10 THEN 1 ELSE 0 END),
	SUM (CASE WHEN Status&0x080000FF=0x80 THEN 1 ELSE 0 END)
 FROM #ChildrenJobs 
  WHERE Status&0x08000000=0
  GROUP BY ParentJobID
UPDATE #tmp_results
  SET Status = CASE
		WHEN _running>0 THEN Status&0xDFFFFF00|0x1		
		WHEN _total=_close THEN Status&0xDFFFFF00|0x10	
		WHEN (_total=_error) OR (_total=_error+_close) THEN Status&0xDFFFFF00|0x80 
		WHEN (_total=_stop+_error) OR (_total=_stop+_close+_error) THEN Status&0xDFFFFF00|4 
		ELSE Status&0xDFFFFF00|0x20		
		END,
	ChildCount=_total,
	SubmitTime=CASE WHEN (_submittime=0 OR _submittime IS NULL) THEN SubmitTime ELSE _submittime END,
	PauseTime= CASE WHEN (_pausetime=0 OR _pausetime IS NULL) THEN NULL ELSE _pausetime END
  FROM #tmp_results A, #pjobs B 
  WHERE A.JobID = B.ParentJobID
UPDATE #tmp_results
  SET SortStatus = CASE (Status&0xff) WHEN 0 THEN 0 WHEN 1 THEN 8 WHEN 2 THEN 5 WHEN 4 THEN 1 WHEN 8 THEN 6 WHEN 16 THEN 2 WHEN 32 THEN 7 WHEN 64 THEN 3 WHEN 128 THEN 4 ELSE 10 END


END


SET @szOrderBy  = @orderby
SET @nSearchIdx = CHARINDEX('KSName',@szOrderBy)

IF(@nSearchIdx > 0)
BEGIN
	
	
	SET @szOrderBy = REPLACE(@szOrderBy, 'KSName', 'realKSName')
	SET @sqlclause = 'SELECT SortStatus, JobID, KSName, Status, UserName=dbo.fnLookupUserNameFromSID(SubmitUserID), SubmitTime, PauseTime, ChildCount, TotalPages, RecordCount, realKSName=RIGHT(KSName, LEN(KSName)-CHARINDEX(":",KSName)) FROM #tmp_results j ' + @szOrderBy
END
ELSE	
BEGIN
	SET @sqlclause = 'SELECT SortStatus, JobID, KSName, Status, UserName=dbo.fnLookupUserNameFromSID(SubmitUserID), SubmitTime, PauseTime, ChildCount, TotalPages, RecordCount FROM #tmp_results j ' + @orderby
END



exec (@sqlclause)
	IF (@@ERROR<>0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('WebFetchParentJob: Failed to SELECT OUT from #tmp_results',18,-1)
		RETURN -1
	END
	SET ROWCOUNT 0
END

DROP TABLE #tmp_WebParentJob
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('WebFetchParentJob: Failed to DROP #tmp_WebParentJob',18,-1)
	RETURN -1
END
DROP TABLE #tmp_WebParentJob2
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('WebFetchParentJob: Failed to DROP #tmp_WebParentJob2',18,-1)
	RETURN -1
END
DROP TABLE #tmp_WebParentJobFinal
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('WebFetchParentJob: Failed to DROP #tmp_WebParentJobFinal',18,-1)
	RETURN -1
END
DROP TABLE #tmp_results
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('WebFetchParentJob: Failed to DROP #tmp_WebParentJobFinal',18,-1)
	RETURN -1
END

SET ROWCOUNT 0
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


