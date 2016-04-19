IF OBJECT_ID ( 'dbo.WebFetchChildrenJob', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[WebFetchChildrenJob]
GO


CREATE PROCEDURE [dbo].[WebFetchChildrenJob]
	@rowsperpage int, 
	@pagenum int,
	@viewid int,
	@sqlclause varchar(8000), 
	@orderby varchar(200)
WITH ENCRYPTION
AS
SET NOCOUNT ON

create table #tmp_WebChildrenJob (
	id INT IDENTITY (1,1) PRIMARY KEY CLUSTERED,
	JobID int NULL
)
create table #tmp_WebChildrenJobFinal (
	JobID int NULL
)

DECLARE @rowcounter int
DECLARE @del_rowcounter int
DECLARE @totpages int
DECLARE @mapid int
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'WebFetchChildrenJob', @pidx output, @stime output

SELECT @mapid = v.MapID FROM dbo.Views v(NOLOCK) WHERE v.ViewID = @viewid
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('WebFetchChildrenJob: Failed to retrieve @mapid for ViewID = %d',18,-1, @viewid)
	RETURN -1
END
IF (@mapid IS NULL)
BEGIN

	SELECT @sqlclause = '
INSERT #tmp_WebChildrenJob (JobID)
 SELECT j.JobID
  FROM dbo.Job j(NOLOCK), dbo.JobObject jo(NOLOCK), dbo.ViewServerObject v(NOLOCK)
   WHERE j.JobID = jo.JobID
   AND jo.RootSrvObjID = v.SrvObjID
   AND j.Status & 0x08000000 = 0
   AND v.Status & 0x08000000 = 0
   AND v.ViewID = ' + CONVERT(varchar(10), @viewid) + '
' +  @sqlclause + '
' +  @orderby
	IF (@@ERROR<>0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('WebFetchChildrenJob: Failed to set @sqlclause for insert into tmp_WebChildrenJob for @mapid IS NULL',18,-1)
		RETURN -1
	END
END
ELSE
BEGIN

	SELECT @sqlclause = '
INSERT #tmp_WebChildrenJob (JobID)
 SELECT j.JobID
  FROM dbo.Job j(NOLOCK), dbo.JobObject jo(NOLOCK), dbo.ViewHierarchy v(NOLOCK)
   where j.JobID = jo.JobID
   AND jo.TargetObjID = v.ObjID
   AND j.Status & 0x08000000 <> 0x08000000
   AND v.Status & 0x08000000 <> 0x08000000
   AND v.ViewID = ' + CONVERT(varchar(10), @viewid) + '
' +  @sqlclause + '
' +  @orderby
	IF (@@ERROR<>0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('WebFetchChildrenJob: Failed to set @sqlclause for insert into tmp_WebChildrenJob for @mapid IS NOT NULL',18,-1)
		RETURN -1
	END
END
EXEC (@sqlclause)
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('WebFetchChildrenJob: Failed to EXECUTE @sqlclause for insert into tmp_WebChildrenJob',18,-1)
	RETURN -1
END
SET ROWCOUNT 0

SELECT @totpages = CEILING((COUNT(*)*1.0) / (@rowsperpage*1.0))
 FROM #tmp_WebChildrenJob
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('WebFetchChildrenJob: Failed to set @totpages from tmp_WebChildrenJob',18,-1)
	RETURN -1
END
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
		DELETE #tmp_WebChildrenJob
		IF (@@ERROR<>0)
		BEGIN
			exec master..nqp_sp_error @pidx
			RAISERROR('WebFetchChildrenJob: Failed DELETE from tmp_WebChildrenJob',18,-1)
			RETURN -1
		END
		SET ROWCOUNT 0
	END
END
set ROWCOUNT @rowsperpage
INSERT into #tmp_WebChildrenJobFinal
	select JobID from #tmp_WebChildrenJob
return_step:
BEGIN	
select @sqlclause = 'SELECT distinct SortStatus = CASE (j.Status&0xff) WHEN 0 THEN 0 WHEN 1 THEN 8 WHEN 2 THEN 5 WHEN 4 THEN 1 WHEN 8 THEN 6 WHEN 16 THEN 2 WHEN 32 THEN 7 WHEN 64 THEN 3 WHEN 128 THEN 4 ELSE 10 END,
		j.JobID, j.KSName, j.Status, UserName=dbo.fnLookupUserNameFromSID(j.SubmitUserID), j.SubmitTime, j.PauseTime, e.EventID, o.Name, ' + CONVERT(varchar(10), @totpages) + ' TotalPages 
	 FROM dbo.Job j(NOLOCK) LEFT OUTER JOIN dbo.Event e(NOLOCK) 
	  ON j.JobID=e.JobID, 
	   Object o, #tmp_WebChildrenJobFinal A
	    WHERE A.JobID = j.JobID
            AND j.MachineObjID = o.ObjID
	    AND e.ParentEventID IS NULL
' + @orderby

exec (@sqlclause)
	IF (@@ERROR<>0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('WebFetchChildrenJob: Failed SELECT OUT from tmp_WebChildrenJob',18,-1)
		RETURN -1
	END
	SET ROWCOUNT 0
END
DROP TABLE #tmp_WebChildrenJob
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('WebFetchChildrenJob: Failed to DROP #tmp_WebChildrenJob',18,-1)
	RETURN -1
END
DROP TABLE #tmp_WebChildrenJobFinal
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('WebFetchChildrenJob: Failed to DROP #tmp_WebChildrenJobFinal',18,-1)
	RETURN -1
END
SET ROWCOUNT 0
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


