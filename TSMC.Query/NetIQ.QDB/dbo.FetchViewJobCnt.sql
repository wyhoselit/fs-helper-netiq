IF OBJECT_ID ( 'dbo.FetchViewJobCnt', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchViewJobCnt]
GO


CREATE PROCEDURE [dbo].[FetchViewJobCnt]
		@viewid int, @modifiedtime int
WITH ENCRYPTION
AS
DECLARE @rc1 int, @rc2 int, @rc int 
DECLARE @stime int, @pidx int, @mapid int
DECLARE @dummy int
SET NOCOUNT ON





IF (@@microsoftversion = 406271) SET FORCEPLAN ON
exec master..nqp_sp_try 'FetchViewJobCnt', @pidx output, @stime output
BEGIN TRANSACTION FetchViewJobCnt
SAVE TRANSACTION FetchViewJobCnt
IF(@modifiedtime<>0)
BEGIN

	Exec @rc = dbo.set_parentjobcount 
	IF (@@error <> 0 Or @rc <> 0 Or @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION FetchViewJobCnt
		COMMIT TRANSACTION FetchViewJobCnt
		exec master..nqp_sp_error @pidx
		RAISERROR('FetchViewJobCnt: set_parentjobcount failed.', 18, -1)
		RETURN -1
	END
END
COMMIT TRANSACTION FetchViewJobCnt
IF (@viewid = 0 AND @modifiedtime = 0)
BEGIN
	
	SELECT @rc = COUNT(DISTINCT J.JobID) 
		FROM dbo.Job J(NOLOCK) 
		WHERE (J.MachineObjID IN (SELECT ObjID 
					FROM dbo.Object 
					WHERE Status & 0x08000000 = 0 
					And TypeID IN (SELECT TypeID from dbo.fnListAllMachineType(0) ))
					
		OR J.MachineObjID = 0
		OR J.ParentJobID IS NULL)
		AND J.Status & 0x08000000 = 0 
	exec master..nqp_sp_done @pidx, @stime
	RETURN @rc
END
CREATE TABLE #tmp (JobID int)
SELECT @mapid = MapID FROM dbo.Views (NOLOCK) WHERE ViewID = @viewid
IF (@@ROWCOUNT <> 1)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('FetchViewJob: invalid viewid %d', 18, -1, @viewid)
	RETURN -1
END
IF (@modifiedtime < (SELECT ins_upt FROM dbo.modtime WITH (NOLOCK) WHERE tabid=1))
BEGIN
  IF (@modifiedtime = 0)
  BEGIN
  	
    IF (@mapid IS NULL)
	BEGIN
		INSERT	#tmp
 		SELECT 	DISTINCT J.JobID
		FROM 	dbo.ViewServerObject V WITH (NOLOCK), dbo.JobObject O WITH (NOLOCK), dbo.Job J WITH (NOLOCK, index=1)
		WHERE 	V.ViewID = @viewid 
		 AND   	V.SrvObjID = O.RootSrvObjID 
		 AND   	O.JobID = J.JobID 
		 AND	J.Status & 0x08000000 = 0
		 AND	V.Status & 0x08000000 = 0
	END
	ELSE
	BEGIN
		INSERT	#tmp
 		SELECT 	DISTINCT J.JobID
		FROM 	dbo.ViewHierarchy V WITH (NOLOCK), dbo.JobObject O WITH (NOLOCK), dbo.Job J WITH (NOLOCK, index=1)
		WHERE 	V.ViewID = @viewid 
		 AND   	V.ObjID = O.TargetObjID 
		 AND   	O.JobID = J.JobID 
		 AND	J.Status & 0x08000000 = 0
		 AND	V.Status & 0x08000000 = 0
	END
	IF (@@ERROR <> 0) 
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('FetchViewJobCnt: modtime=0, cannot insert to #tmp for viewid %d', 18, -1, @viewid)
		RETURN -1
	END
	INSERT 	#tmp
	SELECT 	DISTINCT ParentJobID
	FROM	dbo.Job J WITH (NOLOCK, index=Job_ChildParent_idx), #tmp B 
	WHERE	J.JobID = B.JobID
        AND  ParentJobID <> 0
	  AND	 J.Status & 0x08000000 = 0
	IF (@@ERROR <> 0) 
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('FetchViewJobCnt: modtime=0, cannot insert to #tmp for parent for viewid %d', 18, -1, @viewid)
		RETURN -1
	END
	exec master..nqp_sp_done @pidx, @stime
	select @rc = count(*) from #tmp
	RETURN @rc 
  END
  ELSE
  BEGIN
    IF (@mapid IS NULL)
	BEGIN
		INSERT 	#tmp
		SELECT 	DISTINCT J.JobID
		FROM 	dbo.Job J WITH (index=Job_ModificationTime_idx), dbo.JobObject O WITH (NOLOCK, index=1), dbo.ViewServerObject V WITH (NOLOCK)
		WHERE 	V.ViewID = @viewid 
		 AND	V.SrvObjID = O.RootSrvObjID 
		 AND	O.JobID = J.JobID  
		 AND	J.ModificationTime > @modifiedtime 

	END
	ELSE
	BEGIN
		INSERT 	#tmp
		SELECT 	DISTINCT J.JobID
		FROM 	dbo.Job J WITH (index=Job_ModificationTime_idx), dbo.JobObject O WITH (NOLOCK, index=1), dbo.ViewHierarchy V WITH  (NOLOCK)
		WHERE 	V.ViewID = @viewid 
		 AND	V.ObjID = O.TargetObjID 
		 AND	O.JobID = J.JobID  
		 AND	J.ModificationTime > @modifiedtime 

	END
	IF (@@ERROR <> 0) 
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('FetchViewJobCnt: modtime>0, cannot insert to #tmp for viewid %d', 18, -1, @viewid)
		RETURN -1
	END
	INSERT 	#tmp
	SELECT 	DISTINCT ParentJobID
	FROM 	dbo.Job J WITH (index=Job_ChildParent_idx), #tmp B 
	WHERE 	J.JobID = B.JobID
	IF (@@ERROR <> 0) 
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('FetchViewJobCnt: modtime>0, cannot insert to #tmp for parent for viewid %d', 18, -1, @viewid)
		RETURN -1
	END
	exec master..nqp_sp_done @pidx, @stime
	select @rc = count(*) from #tmp
	RETURN @rc
  END
END
ELSE
  SELECT @rc = 0
exec master..nqp_sp_done @pidx, @stime
RETURN @rc


GO


