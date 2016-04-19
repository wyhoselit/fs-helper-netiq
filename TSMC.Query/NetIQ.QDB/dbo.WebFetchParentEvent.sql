IF OBJECT_ID ( 'dbo.WebFetchParentEvent', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[WebFetchParentEvent]
GO


CREATE PROCEDURE [dbo].[WebFetchParentEvent]
	@rowsperpage int, 
	@pagenum int,
	@viewid int,
	@sqlclause varchar(8000), 
	@orderby varchar (100)

WITH ENCRYPTION
AS
SET NOCOUNT ON

create table #tmp_WebParentEvent (
	id INT IDENTITY (1,1) PRIMARY KEY CLUSTERED,
	ParentEventID int NULL
)
create table #tmp_WebParentEvent2 (
	ParentEventID int NULL
)
create table #tmp_WebParentEventFinal (
	ParentEventID int NULL
)

DECLARE @rowcounter int
DECLARE @del_rowcounter int
DECLARE @totpages int
DECLARE @mapid int
DECLARE @recordcount int
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'WebFetchParentEvent', @pidx output, @stime output

SELECT @mapid = v.MapID FROM dbo.Views v(NOLOCK) WHERE v.ViewID = @viewid
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('WebFetchParentEvent: Failed to set @mapid for ViewID = %d',18,-1, @viewid)
	RETURN -1
END
IF (@mapid IS NULL)
BEGIN

	SELECT @sqlclause = '
INSERT #tmp_WebParentEvent (ParentEventID)
 SELECT e.EventID AS ParentEventID
  FROM dbo.Event e (NOLOCK), dbo.ViewServerObject v(NOLOCK)
   WHERE e.RootSrvObjID = v.SrvObjID
   AND e.ParentEventID IS NULL  
   AND e.Status & 0x80000000 <> 0x80000000
   AND v.ViewID = ' + CONVERT(varchar(10), @viewid) + '
' +  @sqlclause + '
' + @orderby + '
SET ROWCOUNT 0'
	IF (@@ERROR<>0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('WebFetchParentEvent: Failed to set @sqlclause for @mapid IS NULL',18,-1)
		RETURN -1
	END
END
ELSE
BEGIN

	SELECT @sqlclause = '
INSERT #tmp_WebParentEvent2 (ParentEventID)
 SELECT DISTINCT e.EventID as ParentEventID
   FROM dbo.Event e (NOLOCK), dbo.Event ee(NOLOCK), ViewHierarchy v(NOLOCK)
    WHERE ee.ParentEventID = e.EventID
    AND ee.ObjID = v.ObjID
    AND e.Status & 0x80000000 <> 0x80000000
    AND v.Status & 0x08000000 <> 0x08000000
    AND v.ViewID = ' + CONVERT(varchar(10), @viewid) + '
' +  @sqlclause + '
SET ROWCOUNT 0'
	IF (@@ERROR<>0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('WebFetchParentEvent: Failed to set @sqlclause for @mapid IS NOT NULL',18,-1)
		RETURN -1
	END

	EXEC (@sqlclause)

	IF (@@ERROR<>0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('WebFetchParentEvent: Failed to EXECUTE @sqlclause for @mapid IS NOT NULL',18,-1)
		RETURN -1
	END
	SELECT @sqlclause = '
INSERT INTO #tmp_WebParentEvent (ParentEventID)
 SELECT A.ParentEventID
  FROM #tmp_WebParentEvent2 A, Event e(NOLOCK)
   WHERE A.ParentEventID = e.EventID 
' + @orderby
	IF (@@ERROR<>0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('WebFetchParentEvent: Failed to set @sqlclause for @mapid IS NOT NULL (second time)',18,-1)
		RETURN -1
	END

END

EXEC (@sqlclause)
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('WebFetchParentEvent: Failed to EXECUTE @sqlclause for insert into tmp_WebParentEvent',18,-1)
	RETURN -1
END

SELECT @recordcount = COUNT(*)
 FROM #tmp_WebParentEvent
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('WebFetchParentEvent: Failed to set @recordcount from tmp_WebParentEvent',18,-1)
	RETURN -1
END
SELECT @totpages = CEILING(@recordcount*1.0/@rowsperpage*1.0)
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('WebFetchParentEvent: Failed to set @totpages from @recordcount and @rowsperpage',18,-1)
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
		DELETE #tmp_WebParentEvent 
		IF (@@ERROR<>0)
		BEGIN
			exec master..nqp_sp_error @pidx
			RAISERROR('WebFetchParentEvent: Failed to delete from tmp_WebParentEvent',18,-1)
			RETURN -1
		END
		SET ROWCOUNT 0
	END
END
set ROWCOUNT @rowsperpage
INSERT into #tmp_WebParentEventFinal
	select ParentEventID from #tmp_WebParentEvent
return_step:

BEGIN	
	SET ROWCOUNT @rowsperpage
select @sqlclause = 'SELECT e.Status, e.Status & 0x40000000 as EventCommentExists, e.JobID, e.EventID, e.MachineObjID, e.EventMsg, e.KPName, e.LastOccurTime, e.MachineName, e.Severity, e.ParentEventID, e.Occurrence, e.ChildComment, ' + CONVERT(varchar(10), @totpages) + ' TotalPages, ' + CONVERT(varchar(10), @recordcount) + ' as RecordCount
	 FROM dbo.Event e(NOLOCK), #tmp_WebParentEventFinal B
	  WHERE e.EventID = B.ParentEventID
' + @orderby
exec (@sqlclause)
	IF (@@ERROR<>0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('WebFetchParentEvent: Failed to SELECT OUT from tmp_WebParentEvent',18,-1)
		RETURN -1
	END
	SET ROWCOUNT 0
END
DROP TABLE #tmp_WebParentEvent
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('WebFetchParentEvent: Failed to DROP #tmp_WebParentEvent',18,-1)
	RETURN -1
END
DROP TABLE #tmp_WebParentEvent2
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('WebFetchParentEvent: Failed to DROP #tmp_WebParentEvent2',18,-1)
	RETURN -1
END
DROP TABLE #tmp_WebParentEventFinal
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('WebFetchParentEvent: Failed to DROP #tmp_WebParentEventFinal',18,-1)
	RETURN -1
END
SET ROWCOUNT 0
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


