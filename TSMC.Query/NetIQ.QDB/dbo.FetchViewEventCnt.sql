IF OBJECT_ID ( 'dbo.FetchViewEventCnt', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchViewEventCnt]
GO


CREATE PROCEDURE [dbo].[FetchViewEventCnt]
	@viewid int,
	@modifiedtime int,
	@flag int
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @rc int
DECLARE @stime int, @pidx int, @mapid int

IF (@@microsoftversion = 406271) SET FORCEPLAN ON
exec master..nqp_sp_try 'FetchViewEventCnt', @pidx output, @stime output
SELECT @mapid = MapID FROM dbo.Views WHERE ViewID = @viewid
IF (@@ROWCOUNT <> 1)
BEGIN
     exec master..nqp_sp_error @pidx 
     RAISERROR('FetchViewEventCnt: invalid viewid %d', 18, -1,@viewid)
     RETURN -1
END
IF (@modifiedtime < (SELECT ins_upt FROM dbo.modtime (NOLOCK)WHERE tabid=2)) 
BEGIN
  IF (@flag = -1)
  BEGIN
    IF (@modifiedtime > 1)
	  IF (@mapid IS NULL) 
	  BEGIN
		  SELECT @rc = COUNT(E.EventID)
			FROM dbo.Event E WITH (NOLOCK, index=Event_ModificationTime_idx), dbo.ViewServerObject V WITH (NOLOCK)
			WHERE E.ModificationTime > @modifiedtime
			AND V.ViewID = @viewid
			AND E.RootSrvObjID = V.SrvObjID

	  END
	  ELSE
	  BEGIN
		  SELECT @rc = COUNT(E.EventID)
			FROM dbo.Event E WITH (NOLOCK, index=Event_ModificationTime_idx), dbo.ViewHierarchy V WITH (NOLOCK)
			WHERE E.ModificationTime > @modifiedtime
			AND V.ViewID = @viewid
			AND E.ObjID = V.ObjID

	  END
    ELSE IF (@modifiedtime = 1)
	  IF (@mapid IS NULL) 
	  BEGIN
		  SELECT @rc = COUNT(E.EventID)
			FROM dbo.Event E WITH (NOLOCK), dbo.ViewServerObject V WITH (NOLOCK)
			WHERE 
			    V.ViewID = @viewid
			AND E.RootSrvObjID = V.SrvObjID

	  END
	  ELSE
	  BEGIN
		  SELECT @rc = COUNT(E.EventID)
			FROM dbo.Event E WITH (NOLOCK, index=Event_ObjID_idx), dbo.ViewHierarchy V WITH (NOLOCK)
			WHERE 
			    V.ViewID = @viewid
			AND E.ObjID = V.ObjID

	  END
    ELSE 
	  IF (@mapid IS NULL)
	  BEGIN
		  SELECT @rc = COUNT(E.EventID)
			FROM dbo.Event E WITH (NOLOCK), dbo.ViewServerObject V WITH (NOLOCK)
			WHERE V.ViewID = @viewid AND
			E.RootSrvObjID = V.SrvObjID AND
			E.Status & 0x80000000 = 0 AND
			V.Status & 0x08000000 = 0
	  END
	  ELSE
	  BEGIN
		  SELECT @rc = COUNT(E.EventID)
			FROM dbo.Event E WITH (NOLOCK, index=Event_ObjID_idx), dbo.ViewHierarchy V WITH (NOLOCK)
			WHERE V.ViewID = @viewid AND
			E.ObjID = V.ObjID AND
			E.Status & 0x80000000 = 0 AND
			V.Status & 0x08000000 = 0
	  END
	  
	  IF (@@ERROR <> 0)
	  BEGIN
	    exec master..nqp_sp_error @pidx 
	    RAISERROR('FetchViewEventCnt: select failed', 18, -1)
	    RETURN -1
	  END
  END
  ELSE
  BEGIN
    IF (@modifiedtime > 0)
      IF (@mapid IS NULL)
	  BEGIN
		  SELECT @rc=COUNT(E.EventID)
			FROM dbo.Event E WITH (NOLOCK, index=Event_ModificationTime_idx), dbo.ViewServerObject V WITH (NOLOCK)
			WHERE V.ViewID = @viewid
			AND V.SrvObjID = E.RootSrvObjID
			AND E.Status&0xFF = @flag
			AND E.ModificationTime > @modifiedtime

	  END
      ELSE
	  BEGIN
		  SELECT @rc=COUNT(E.EventID)
			FROM dbo.Event E WITH (NOLOCK, index=Event_ModificationTime_idx), dbo.ViewHierarchy V WITH (NOLOCK)
			WHERE V.ViewID = @viewid
			AND V.ObjID = E.ObjID
			AND E.Status&0xFF = @flag
			AND E.ModificationTime > @modifiedtime

	  END
    ELSE
	  IF (@mapid IS NULL)
	  BEGIN
		  SELECT @rc=COUNT(E.EventID)
			FROM dbo.Event E WITH (NOLOCK), dbo.ViewServerObject V WITH (NOLOCK)
			WHERE V.ViewID = @viewid AND
			V.SrvObjID = E.RootSrvObjID AND
			E.Status&0x800000FF = @flag AND
			V.Status & 0x08000000 = 0
	  END
	  ELSE
	  BEGIN
		  SELECT @rc=COUNT(E.EventID)
			FROM dbo.Event E WITH (NOLOCK), dbo.ViewHierarchy V WITH (NOLOCK)
			WHERE V.ViewID = @viewid AND
			V.ObjID = E.ObjID AND
			E.Status&0x800000FF = @flag AND
			V.Status & 0x08000000 = 0
	  END
      IF (@@ERROR <> 0)
      BEGIN
           RAISERROR('FetchViewEventCnt: select failed', 18, -1)
           exec master..nqp_sp_error @pidx
           RETURN -1
      END
  END
END
ELSE
  SELECT @rc = 0
exec master..nqp_sp_done @pidx, @stime 
RETURN @rc


GO


