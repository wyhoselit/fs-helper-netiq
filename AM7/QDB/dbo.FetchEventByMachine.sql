IF OBJECT_ID ( 'dbo.FetchEventByMachine', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchEventByMachine]
GO


CREATE PROCEDURE [dbo].[FetchEventByMachine]
	@mt int,
	@machineobjid int,
	@viewid int
WITH ENCRYPTION
AS
IF (@mt < (SELECT ins_upt FROM dbo.modtime (NOLOCK) WHERE tabid=3)) 
BEGIN
	CREATE TABLE #tmp (ObjID int )
	INSERT #tmp (ObjID)
	 SELECT DISTINCT A.ObjID 
	  FROM dbo.Object A, dbo.ViewHierarchy B
	   WHERE B.ViewID = @viewid
	   AND A.RootMachineObjID = @machineobjid
	   AND A.ObjID = B.ObjID
	   AND B.Status & 0x08000000=0
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('FetchEventByMachine: insert into #tmp failed for MachineObjID = %d and ViewID = %d', 18, -1, @machineobjid, @viewid)
		RETURN -1
	END

	SELECT distinct E.EventID,E.ParentEventID,E.JobID,E.Status,E.LastOccurTime,E.ObjID,E.MachineName,
		E.KPName,E.Severity,E.EventMsg,E.Occurrence,E.IconID,E.ModificationTime,E.ChildComment, E.DepJobID
	 FROM dbo.Event E WITH (index=Event_ModificationTime_idx), #tmp V (NOLOCK)
	  WHERE E.ObjID = V.ObjID
	  AND E.ModificationTime > @mt
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('FetchEventByMachine: select failed, mt %d, machineobjid %d, viewid %d', 18, -1, @mt, @machineobjid, @viewid)
		RETURN -1
	END
END
RETURN 0


GO


