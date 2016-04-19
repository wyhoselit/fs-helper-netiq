IF OBJECT_ID ( 'dbo.WebFetchChildrenEvent', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[WebFetchChildrenEvent]
GO


CREATE PROCEDURE [dbo].[WebFetchChildrenEvent]
	@rowsperpage int, 
	@pagenum int,
	@viewid int,
	@sqlclause varchar(8000), 
	@orderby varchar(100)

WITH ENCRYPTION
AS
SET NOCOUNT ON

create table #tmp_WebChildrenEvent (
	id INT IDENTITY (1,1) PRIMARY KEY CLUSTERED,
	EventID int NULL
)
create table #tmp_WebChildrenEventFinal (
	EventID int NULL
)

DECLARE @rowcounter int
DECLARE @del_rowcounter int
DECLARE @totpages int
DECLARE @mapid int
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'WebFetchChildrenEvent', @pidx output, @stime output
SELECT @mapid = v.MapID FROM dbo.Views v(NOLOCK) WHERE v.ViewID = @viewid
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('WebFetchChildrenEvent: Failed to set @mapid for ViewID = %d',18,-1, @viewid)
	RETURN -1
END
IF (@mapid IS NULL)
BEGIN

	SELECT @sqlclause = '
INSERT #tmp_WebChildrenEvent (EventID)
 SELECT e.EventID
  FROM dbo.Event e(NOLOCK), dbo.ViewServerObject v(NOLOCK)
   WHERE e.RootSrvObjID = v.SrvObjID
   AND e.Status & 0x80000000 <> 0x80000000
   AND v.ViewID = ' + CONVERT(varchar(10), @viewid) + '
' +  @sqlclause + '
' + @orderby + '
SET ROWCOUNT 0'
	IF (@@ERROR<>0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('WebFetchChildrenEvent: Failed to set @sqlclause for @mapid IS NULL',18,-1)
		RETURN -1
	END
END
ELSE
BEGIN

	SELECT @sqlclause = '
INSERT #tmp_WebChildrenEvent (EventID)
 SELECT e.EventID
   FROM dbo.Event e(NOLOCK), dbo.ViewHierarchy v(NOLOCK)
    WHERE e.ObjID = v.ObjID
    AND e.Status & 0x80000000 <> 0x80000000
    AND v.Status & 0x08000000 <> 0x08000000
    AND v.ViewID = ' + CONVERT(varchar(10), @viewid) + '
' + @sqlclause + '
' + @orderby + '
SET ROWCOUNT 0'
	IF (@@ERROR<>0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('WebFetchChildrenEvent: Failed to set @sqlclause for @mapid IS NOT NULL',18,-1)
		RETURN -1
	END

END

EXEC (@sqlclause)
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('WebFetchChildrenEvent: Failed to execute @sqlclause for insert into tmp_WebChildrenEvent',18,-1)
	RETURN -1
END
SELECT @totpages = CEILING((COUNT(*)*1.0) / (@rowsperpage*1.0))
 FROM #tmp_WebChildrenEvent
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('WebFetchChildrenEvent: Failed to set @totpages',18,-1)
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
		DELETE #tmp_WebChildrenEvent
		IF (@@ERROR<>0)
		BEGIN
			exec master..nqp_sp_error @pidx
			RAISERROR('WebFetchChildrenEvent: Failed to delete from tmp_WebChildrenEvent',18,-1)
			RETURN -1
		END
		SET ROWCOUNT 0
	END
END
set ROWCOUNT @rowsperpage
INSERT into #tmp_WebChildrenEventFinal
	select EventID from #tmp_WebChildrenEvent
return_step:
BEGIN	
	SET ROWCOUNT @rowsperpage
select @sqlclause = 'SELECT e.Status, e.Status & 0x40000000 as EventCommentExists, e.JobID, e.EventID, e.MachineObjID, e.EventMsg, e.KPName, e.LastOccurTime, e.MachineName, e.Severity, e.ParentEventID, e.Occurrence, e.ChildComment, ' + CONVERT(varchar(10), @totpages) + ' TotalPages
	 FROM dbo.Event e(NOLOCK), #tmp_WebChildrenEventFinal B
	  WHERE e.EventID = B.EventID
' + @orderby
exec (@sqlclause)
	IF (@@ERROR<>0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('WebFetchChildrenEvent: Failed to SELECT OUT from tmp_WebChildrenEvent',18,-1)
		RETURN -1
	END
	SET ROWCOUNT 0
END
DROP TABLE #tmp_WebChildrenEvent
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('WebFetchChildrenEvent: Failed to DROP #tmp_WebChildrenEvent',18,-1)
	RETURN -1
END
DROP TABLE #tmp_WebChildrenEventFinal
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('WebFetchChildrenEvent: Failed to DROP #tmp_WebChildrenEventFinal',18,-1)
	RETURN -1
END

SET ROWCOUNT 0
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


