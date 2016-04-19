IF OBJECT_ID ( 'dbo.FetchViewEvent', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchViewEvent]
GO


CREATE PROCEDURE [dbo].[FetchViewEvent]
	@viewid int,
	@modifiedtime int,
	@flag int
WITH ENCRYPTION
AS
DECLARE @stime int, @pidx int, @mapid int

IF (@@microsoftversion = 406271) SET FORCEPLAN ON
exec master..nqp_sp_try 'FetchViewEvent', @pidx output, @stime output
SELECT @mapid = MapID FROM dbo.Views (NOLOCK) WHERE ViewID = @viewid
IF (@@ROWCOUNT <> 1)
BEGIN
  exec master..nqp_sp_error @pidx 
  RAISERROR('FetchViewEvent: invalid viewid %d', 18, -1, @viewid)
  RETURN -1
END

IF (@flag = -1)

  IF (@modifiedtime > 1)
    IF (@mapid IS NULL)
	BEGIN
		SELECT E.EventID,E.ParentEventID,E.JobID,
		E.Status,
		E.LastOccurTime,E.ObjID,E.MachineObjID,E.MachineName,
		E.KPName,E.Severity,E.EventMsg,E.Occurrence,E.IconID,E.ChildComment,E.ModificationTime ,E.DepJobID
		FROM dbo.Event E WITH (NOLOCK,index=Event_ModificationTime_idx), dbo.ViewServerObject V WITH (NOLOCK)
		WHERE E.ModificationTime > @modifiedtime
		AND V.ViewID = @viewid
		AND E.RootSrvObjID = V.SrvObjID

		ORDER BY E.EventID
	END
	ELSE
	BEGIN
		
		
		
		
		SELECT E.EventID,E.ParentEventID,E.JobID,
		CASE WHEN V.Status & 0x08000000 = 0 THEN E.Status ELSE E.Status|0x80000000 END,
		E.LastOccurTime,E.ObjID,E.MachineObjID,E.MachineName,
		E.KPName,E.Severity,E.EventMsg,E.Occurrence,E.IconID,E.ChildComment,E.ModificationTime, E.DepJobID
		FROM dbo.Event E WITH (NOLOCK, index=Event_ModificationTime_idx), dbo.ViewHierarchy V WITH (NOLOCK)
		WHERE E.ModificationTime > @modifiedtime
		AND V.ViewID = @viewid
		AND E.ObjID = V.ObjID

		ORDER BY E.EventID
	END
  ELSE   IF (@modifiedtime = 1)
    IF (@mapid IS NULL)
	BEGIN
		SELECT E.EventID,E.ParentEventID,E.JobID,
		E.Status,
		E.LastOccurTime,E.ObjID,E.MachineObjID,E.MachineName,
		E.KPName,E.Severity,E.EventMsg,E.Occurrence,E.IconID,E.ChildComment,E.ModificationTime, E.DepJobID
		FROM dbo.Event E WITH (NOLOCK), dbo.ViewServerObject V WITH (NOLOCK)
		WHERE 
		    V.ViewID = @viewid
		AND E.RootSrvObjID = V.SrvObjID

		ORDER BY E.EventID
	END
	ELSE
	BEGIN
		
		
		
		
		SELECT E.EventID,E.ParentEventID,E.JobID,
		CASE WHEN V.Status & 0x08000000 = 0 THEN E.Status ELSE E.Status|0x80000000 END,
		E.LastOccurTime,E.ObjID,E.MachineObjID,E.MachineName,
		E.KPName,E.Severity,E.EventMsg,E.Occurrence,E.IconID,E.ChildComment,E.ModificationTime, E.DepJobID
		FROM dbo.Event E WITH (NOLOCK, index=Event_ObjID_idx), dbo.ViewHierarchy V WITH (NOLOCK)
		WHERE 
		    V.ViewID = @viewid
		AND E.ObjID = V.ObjID

		ORDER BY E.EventID
	END
  ELSE 
    IF (@mapid  IS NULL)
	BEGIN
		SELECT E.EventID,E.ParentEventID,E.JobID,
		E.Status,
		E.LastOccurTime,E.ObjID,E.MachineObjID,E.MachineName,
		E.KPName,E.Severity,E.EventMsg,E.Occurrence,E.IconID,E.ChildComment,E.ModificationTime, E.DepJobID
		FROM dbo.Event E WITH (NOLOCK), dbo.ViewServerObject V WITH (NOLOCK)
		WHERE V.ViewID = @viewid AND
		E.RootSrvObjID = V.SrvObjID AND
		E.Status & 0x80000000 = 0 AND
		V.Status & 0x08000000 = 0
		ORDER BY E.EventID
	END
	ELSE
	BEGIN
		SELECT E.EventID,E.ParentEventID,E.JobID,
		E.Status,
		E.LastOccurTime,E.ObjID,E.MachineObjID,E.MachineName,
		E.KPName,E.Severity,E.EventMsg,E.Occurrence,E.IconID,E.ChildComment,E.ModificationTime, E.DepJobID
		FROM dbo.Event E WITH (NOLOCK, index=Event_ObjID_idx), dbo.ViewHierarchy V WITH (NOLOCK)
		WHERE V.ViewID = @viewid AND
		E.ObjID = V.ObjID AND
		E.Status & 0x80000000 = 0 AND
		V.Status & 0x08000000 = 0
		ORDER BY E.EventID
	END
ELSE

  IF (@modifiedtime > 0)
   IF (@mapid IS NULL)
   BEGIN
	  SELECT E.EventID,E.ParentEventID,E.JobID,
		E.Status,
		E.LastOccurTime,E.ObjID,E.MachineObjID,E.MachineName,
		E.KPName,E.Severity,E.EventMsg,E.Occurrence,E.IconID,E.ChildComment,0 , E.DepJobID
		FROM dbo.Event E WITH (NOLOCK, index=Event_ModificationTime_idx), dbo.ViewServerObject V  WITH (NOLOCK)
		WHERE V.ViewID = @viewid
		AND E.RootSrvObjID = V.SrvObjID
		AND E.Status&0xFF = @flag
		AND E.ModificationTime > @modifiedtime

		ORDER BY E.EventID
	END
	ELSE
	BEGIN
		
		
		
		
	  SELECT E.EventID,E.ParentEventID,E.JobID,
		CASE WHEN V.Status & 0x08000000 = 0 THEN E.Status ELSE E.Status|0x80000000 END,
		E.LastOccurTime,E.ObjID,E.MachineObjID,E.MachineName,
		E.KPName,E.Severity,E.EventMsg,E.Occurrence,E.IconID,E.ChildComment,0 , E.DepJobID
		FROM dbo.Event E WITH (NOLOCK, index=Event_ModificationTime_idx), dbo.ViewHierarchy V WITH (NOLOCK)
		WHERE V.ViewID = @viewid
		AND E.ObjID = V.ObjID
		AND E.Status&0xFF = @flag
		AND E.ModificationTime > @modifiedtime

		ORDER BY E.EventID
	END
  ELSE
  IF (@mapid IS NULL)
  BEGIN
	  SELECT E.EventID,E.ParentEventID,E.JobID,
		E.Status,
		E.LastOccurTime,E.ObjID,E.MachineObjID,E.MachineName,
		E.KPName,E.Severity,E.EventMsg,E.Occurrence,E.IconID,E.ChildComment,E.ModificationTime, E.DepJobID
		FROM dbo.Event E WITH (NOLOCK), dbo.ViewServerObject V WITH (NOLOCK)
		WHERE V.ViewID = @viewid AND
		E.RootSrvObjID = V.SrvObjID AND
		E.Status&0x800000FF = @flag AND
		V.Status & 0x08000000 = 0
		ORDER BY E.EventID
  END
  ELSE
  BEGIN
	  SELECT E.EventID,E.ParentEventID,E.JobID,
		E.Status,
		E.LastOccurTime,E.ObjID,E.MachineObjID,E.MachineName,
		E.KPName,E.Severity,E.EventMsg,E.Occurrence,E.IconID,E.ChildComment,E.ModificationTime, E.DepJobID
		FROM dbo.Event E WITH (NOLOCK), dbo.ViewHierarchy V WITH (NOLOCK)
		WHERE V.ViewID = @viewid AND
		E.ObjID = V.ObjID AND
		E.Status&0x800000FF = @flag AND
		V.Status & 0x08000000 = 0
		ORDER BY E.EventID
  END
IF (@@ERROR <> 0)
BEGIN
  exec master..nqp_sp_error @pidx 
  RAISERROR('FetchViewEvent: select failed', 18, -1)
  RETURN -1
END

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


