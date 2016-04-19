IF OBJECT_ID ( 'dbo.FetchEventByServerObject', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchEventByServerObject]
GO


CREATE PROCEDURE [dbo].[FetchEventByServerObject]
    @viewid int,
	@serverobjid int,
	@mt int
WITH ENCRYPTION
AS


IF (@mt < (SELECT ins_upt FROM dbo.modtime (NOLOCK) WHERE tabid=3)) 
  SELECT E.EventID,E.ParentEventID,E.JobID,E.Status,E.LastOccurTime,E.ObjID,E.MachineName,
    E.KPName,E.Severity,E.EventMsg,E.Occurrence,E.IconID,E.ModificationTime
    FROM dbo.Event E WITH (index=Event_ModificationTime_idx), dbo.ViewServerObject V WITH (NOLOCK)
    WHERE E.RootSrvObjID = V.SrvObjID
      AND V.ViewID = @viewid
	  AND V.SrvObjID = @serverobjid
	  AND E.ModificationTime > @mt
IF (@@ERROR <> 0)
BEGIN
    RAISERROR('FetchEventByServerObject: select failed', 18, -1)
    RETURN -1
END
RETURN 0


GO


