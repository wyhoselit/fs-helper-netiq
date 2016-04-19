IF OBJECT_ID ( 'dbo.FetchViewJob', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchViewJob]
GO


CREATE PROCEDURE [dbo].[FetchViewJob]
		@viewid int,
		@modificationtime int
WITH ENCRYPTION
AS
SET NOCOUNT ON




DECLARE @stime int, @pidx int,@mapid int
exec master..nqp_sp_try 'FetchViewJob', @pidx output, @stime output
DECLARE @rc int
DECLARE @dummy int





BEGIN TRANSACTION FetchViewJob
SAVE TRANSACTION FetchViewJob
IF (@modificationtime<>0)
BEGIN

	Exec @rc = dbo.set_parentjobcount 
	IF (@@error <> 0 Or @rc <> 0 Or @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION FetchViewJob
		COMMIT TRANSACTION FetchViewJob
		exec master..nqp_sp_error @pidx
		RAISERROR('FetchViewJob: set_parentjobcount failed.', 18, -1)
		RETURN -1
	END
END
COMMIT TRANSACTION FetchViewJob
 
IF (@viewid = 0 AND @modificationtime = 0)  
BEGIN
	SELECT DISTINCT JobID, KSName, VersID, MachineObjID, DropKPObjID, BuildID, SourceID, LastRunTime,
	SubmitUserName = dbo.fnLookupUserNameFromSID(SubmitUserID), SubmitTime, StopUserName = dbo.fnLookupUserNameFromSID(StopUserID), StopTime, PauseUserName = dbo.fnLookupUserNameFromSID(PauseUserID), PauseTime,
	J.Status, IconID, ParentJobID,
	ChildCount, ChildRunningCount, ChildOpenCount, ChildStopCount, ChildErrorCount, VirtualJobID, J.ModificationTime, J.NodeID 
	FROM 	dbo.Job J (NOLOCK)
	WHERE (J.MachineObjID IN (SELECT ObjID 
					FROM dbo.Object 
					WHERE Status & 0x08000000 = 0 
					And TypeID IN (SELECT TypeID from dbo.fnListAllMachineType(0) ))
				
		OR J.MachineObjID = 0
		OR J.ParentJobID IS NULL)
		AND J.Status & 0x08000000 = 0 
	ORDER BY JobID
	exec master..nqp_sp_done @pidx, @stime
	RETURN 0
END
CREATE TABLE #tmp (JobID int, Flag int null)
CREATE TABLE #tmp2 (JobID int, Flag int null)
CREATE TABLE #jobs (
	JobID int NOT NULL ,
	KSName varchar (256) NULL ,
	VersID int NULL ,
	MachineObjID int NULL ,
	DropKPObjID int NULL ,
	BuildID varchar (20) NULL ,
	SourceID int NULL ,
	LastRunTime int NULL ,
	SubmitUserID varbinary (85) NULL ,
	SubmitTime int NULL ,
	StopUserID varbinary (85) NULL ,
	StopTime int NULL ,
	PauseUserID varbinary (85) NULL ,
	PauseTime int NULL ,
	Status int NULL ,
	IconID int NULL ,
	ParentJobID int NULL ,
	ChildCount int NULL, 
	ChildRunningCount int NULL ,
	ChildOpenCount int NULL ,
	ChildStopCount int NULL ,
	ChildErrorCount int NULL ,
	VirtualJobID int NULL ,
	ModificationTime int NULL ,
	NodeID int NULL 
)

SELECT @mapid = MapID FROM dbo.Views (NOLOCK) WHERE ViewID = @viewid
IF (@@ROWCOUNT <> 1)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('FetchViewJob: invalid viewid %d', 18, -1, @viewid)
	RETURN -1
END




IF (@mapid IS NULL)  

BEGIN 
	IF (@modificationtime = 0)  
	BEGIN
		INSERT 	#tmp2 (JobID)
		SELECT	distinct J.JobID
		FROM	dbo.ViewServerObject V WITH (NOLOCK), dbo.JobObject O WITH (NOLOCK),  dbo.Job J WITH (NOLOCK, index=1)
		WHERE	V.ViewID = @viewid 
		 AND	V.SrvObjID = O.RootSrvObjID 
		 AND	O.JobID = J.JobID
		 AND	J.Status & 0x08000000 = 0
		 AND V.Status & 0x08000000 = 0 
		IF (@@ERROR <> 0) 
		BEGIN
			exec master..nqp_sp_error @pidx
			RAISERROR('FetchViewJob: modtime=0, cannot insert to #tmp2 for viewid %d', 18, -1, @viewid)
			RETURN -1
		END
		
		INSERT 	#tmp (JobID)
		SELECT 	DISTINCT ParentJobID
		FROM	dbo.Job J WITH (NOLOCK, index=Job_ChildParent_idx), #tmp2 B 
		WHERE	J.JobID = B.JobID
		AND J.Status & 0x08000000 = 0
		IF (@@ERROR <> 0) 
		BEGIN
			exec master..nqp_sp_error @pidx
			RAISERROR('FetchViewJob: cannot insert ParentJobID to #tmp for viewid %d', 18, -1, @viewid)
			RETURN -1
		END
		INSERT 	#tmp (JobID) SELECT JobID FROM #tmp2
		IF (@@ERROR <> 0) 
		BEGIN
			exec master..nqp_sp_error @pidx
			RAISERROR('FetchViewJob: cannot insert #tmp2 to #tmp for viewid %d', 18, -1, @viewid)
			RETURN -1
		END
		SELECT	J.JobID, J.KSName, J.VersID, J.MachineObjID, J.DropKPObjID, J.BuildID, J.SourceID, J.LastRunTime,
			dbo.fnLookupUserNameFromSID(J.SubmitUserID), J.SubmitTime, dbo.fnLookupUserNameFromSID(J.StopUserID), J.StopTime, dbo.fnLookupUserNameFromSID(J.PauseUserID), J.PauseTime,
			J.Status, J.IconID, J.ParentJobID,
			J.ChildCount, J.ChildRunningCount, J.ChildOpenCount, J.ChildStopCount, J.ChildErrorCount, J.VirtualJobID, J.ModificationTime, J.NodeID 
		FROM 	#tmp B, dbo.Job J WITH (NOLOCK)
		WHERE 	J.JobID = B.JobID
		ORDER 	BY J.JobID
	END
	ELSE  
	BEGIN
		IF (@modificationtime = 1)
			INSERT 	#tmp2 (JobID, Flag)
				SELECT	distinct J.JobID, 0
				FROM	dbo.Job J, dbo.JobObject O WITH (NOLOCK, index=1), dbo.ViewServerObject V WITH (NOLOCK) 
				WHERE	V.ViewID = @viewid 
				 AND	V.SrvObjID = O.RootSrvObjID 
				 AND	O.JobID = J.JobID 
		ELSE 
			INSERT 	#tmp2 (JobID, Flag)
				SELECT	distinct J.JobID, 0
				FROM	dbo.Job J WITH (index=Job_ModificationTime_idx), dbo.JobObject O WITH (NOLOCK, index=1), dbo.ViewServerObject V WITH (NOLOCK) 
				WHERE	V.ViewID = @viewid 
				 AND	V.SrvObjID = O.RootSrvObjID 
				 AND	O.JobID = J.JobID 
				 AND	J.ModificationTime > @modificationtime 

		IF (@@ERROR <> 0) 
		BEGIN
			exec master..nqp_sp_error @pidx
			RAISERROR('FetchViewJob: modtime>0, cannot insert to #tmp2 for viewid %d', 18, -1, @viewid)
			RETURN -1
		END
		
		
		INSERT 	#tmp (JobID, Flag)
		SELECT 	ParentJobID, SUM(B.Flag)
		FROM	dbo.Job J WITH (index=Job_ChildParent_idx), #tmp2 B 
		WHERE	J.JobID = B.JobID
		GROUP BY J.ParentJobID
		IF (@@ERROR <> 0) 
		BEGIN
			exec master..nqp_sp_error @pidx
			RAISERROR('FetchViewJob: cannot insert ParentJobID to #tmp for viewid %d', 18, -1, @viewid)
			RETURN -1
		END
		INSERT 	#tmp (JobID, Flag) SELECT JobID, Flag FROM #tmp2
		IF (@@ERROR <> 0) 
		BEGIN
			exec master..nqp_sp_error @pidx
			RAISERROR('FetchViewJob: cannot insert #tmp2 to #tmp for viewid %d', 18, -1, @viewid)
			RETURN -1
		END
	
		SELECT	J.JobID, J.KSName, J.VersID, J.MachineObjID, J.DropKPObjID, J.BuildID, J.SourceID, J.LastRunTime,
			dbo.fnLookupUserNameFromSID(J.SubmitUserID), J.SubmitTime, dbo.fnLookupUserNameFromSID(J.StopUserID), J.StopTime, dbo.fnLookupUserNameFromSID(J.PauseUserID), J.PauseTime,
			J.Status, J.IconID, J.ParentJobID,
			J.ChildCount, J.ChildRunningCount, J.ChildOpenCount, J.ChildStopCount, J.ChildErrorCount, J.VirtualJobID, J.ModificationTime, J.NodeID 
		FROM 	#tmp B, dbo.Job J
		WHERE 	J.JobID = B.JobID
		ORDER BY J.JobID
	END  
END  
ELSE 	
BEGIN

	IF (@modificationtime = 0) 
	BEGIN
		INSERT 	#tmp2 (JobID)
		SELECT	distinct J.JobID
		FROM	dbo.ViewHierarchy V WITH (NOLOCK), dbo.JobObject O WITH (NOLOCK),  dbo.Job J WITH (NOLOCK, index=1)
		WHERE	V.ViewID = @viewid 
		 AND	V.ObjID = O.TargetObjID
		 AND	O.JobID = J.JobID
		 AND	J.Status & 0x08000000 = 0
		 AND V.Status & 0x08000000 = 0 
		IF (@@ERROR <> 0) 
		BEGIN
			ROLLBACK TRANSACTION FetchViewJob
			COMMIT TRANSACTION FetchViewJob
			exec master..nqp_sp_error @pidx
			RAISERROR('FetchViewJob: modtime=0, cannot insert to #tmp2 for viewid %d', 18, -1, @viewid)
			RETURN -1
		END
		
		INSERT 	#tmp (JobID)
		SELECT 	DISTINCT ParentJobID
		FROM	dbo.Job J WITH (NOLOCK, index=Job_ChildParent_idx), #tmp2 B 
		WHERE	J.JobID = B.JobID
		AND J.Status & 0x08000000 = 0
		IF (@@ERROR <> 0) 
		BEGIN
			ROLLBACK TRANSACTION FetchViewJob
			COMMIT TRANSACTION FetchViewJob
			exec master..nqp_sp_error @pidx
			RAISERROR('FetchViewJob: cannot insert ParentJobID to #tmp for viewid %d', 18, -1, @viewid)
			RETURN -1
		END
		INSERT 	#tmp (JobID) SELECT JobID FROM #tmp2
		IF (@@ERROR <> 0) 
		BEGIN
			ROLLBACK TRANSACTION FetchViewJob
			COMMIT TRANSACTION FetchViewJob
			exec master..nqp_sp_error @pidx
			RAISERROR('FetchViewJob: cannot insert #tmp2 to #tmp for viewid %d', 18, -1, @viewid)
			RETURN -1
		END
		SET ROWCOUNT 0
		INSERT #jobs(JobID, KSName, VersID, MachineObjID, DropKPObjID, BuildID, SourceID, LastRunTime, SubmitUserID, SubmitTime, StopUserID, StopTime, PauseUserID, PauseTime, Status, IconID, ParentJobID, ChildCount,  ChildRunningCount, ChildOpenCount, 
			ChildStopCount, ChildErrorCount, VirtualJobID, ModificationTime, NodeID) 
		SELECT	J.JobID, J.KSName, J.VersID, J.MachineObjID, J.DropKPObjID, J.BuildID, J.SourceID, J.LastRunTime,
			J.SubmitUserID, J.SubmitTime, J.StopUserID, J.StopTime, J.PauseUserID, J.PauseTime,
			J.Status, J.IconID, J.ParentJobID,
			J.ChildCount, J.ChildRunningCount, J.ChildOpenCount, J.ChildStopCount, J.ChildErrorCount, J.VirtualJobID, J.ModificationTime, J.NodeID 
		FROM 	#tmp B, dbo.Job J WITH (NOLOCK)
		WHERE 	J.JobID = B.JobID
		ORDER 	BY J.JobID
	END
	ELSE  
	BEGIN

		
		
		
		
		
		
		IF (@modificationtime = 1)
			INSERT 	#tmp2 (JobID)
				SELECT	J.JobID
				FROM	dbo.Job J, dbo.JobObject O WITH (NOLOCK, index=1), dbo.ViewHierarchy V WITH (NOLOCK) 
				WHERE	V.ViewID = @viewid 
				 AND	V.ObjID = O.TargetObjID 
				 AND	O.JobID = J.JobID
		
				GROUP BY J.JobID
		ELSE
			INSERT 	#tmp2 (JobID)
				SELECT	J.JobID
				FROM	dbo.Job J WITH (index=Job_ModificationTime_idx), dbo.JobObject O WITH (NOLOCK, index=1), dbo.ViewHierarchy V WITH (NOLOCK) 
				WHERE	V.ViewID = @viewid 
				 AND	V.ObjID = O.TargetObjID 
				 AND	O.JobID = J.JobID
				 AND	J.ModificationTime > @modificationtime
		
				GROUP BY J.JobID
		IF (@@ERROR <> 0) 
		BEGIN
			ROLLBACK TRANSACTION FetchViewJob
			COMMIT TRANSACTION FetchViewJob
			exec master..nqp_sp_error @pidx
			RAISERROR('FetchViewJob: modtime>0, cannot insert to #tmp2 for viewid %d', 18, -1, @viewid)
			RETURN -1
		END


		
		
		INSERT #tmp (JobID)
		 SELECT ParentJobID
		  FROM dbo.Job J WITH (index=Job_ChildParent_idx), #tmp2 B 
		   WHERE J.JobID = B.JobID
		    GROUP BY J.ParentJobID
		IF (@@ERROR <> 0) 
		BEGIN
			ROLLBACK TRANSACTION FetchViewJob
			COMMIT TRANSACTION FetchViewJob
			exec master..nqp_sp_error @pidx
			RAISERROR('FetchViewJob: cannot insert ParentJobID to #tmp for viewid %d', 18, -1, @viewid)
			RETURN -1
		END

		SET ROWCOUNT 0


		INSERT #jobs (JobID, Status)
		 SELECT #tmp.JobID, 0  
		  FROM #tmp
		UNION

		 SELECT J.JobID, CASE WHEN SUM(CASE V.Status & 0x08000000 WHEN 0 THEN 0 ELSE 1 END)=COUNT(V.ObjID) THEN 0x08000000 ELSE MAX(J.Status) END
		  FROM	#tmp B, dbo.Job J WITH (index=Job_ModificationTime_idx), 
			dbo.JobObject O WITH (NOLOCK, index=1), dbo.ViewHierarchy V WITH (NOLOCK) 
		   WHERE B.JobID = J.ParentJobID
		   AND  V.ViewID = @viewid 
		   AND V.ObjID = O.TargetObjID 
		   AND O.JobID = J.JobID
		    GROUP BY J.JobID




		UPDATE #jobs
		 SET KSName = J.KSName, VersID = J.VersID, MachineObjID = J.MachineObjID, 
		     DropKPObjID = J.DropKPObjID, BuildID = J.BuildID, SourceID = J.SourceID, 
		     LastRunTime = J.LastRunTime, SubmitUserID = J.SubmitUserID, SubmitTime = J.SubmitTime, 
		     StopUserID = J.StopUserID, StopTime = J.StopTime, PauseUserID = J.PauseUserID, PauseTime = J.PauseTime, 
		     IconID = J.IconID, ParentJobID = J.ParentJobID, ChildCount = J.ChildCount,  
		     ChildRunningCount = J.ChildRunningCount, ChildOpenCount = J.ChildOpenCount, ChildStopCount = J.ChildStopCount, ChildErrorCount = J.ChildErrorCount, 
		     VirtualJobID = J.VirtualJobID, ModificationTime = J.ModificationTime, NodeID =J.NodeID 
		  FROM dbo.Job J
		   WHERE #jobs.JobID = J.JobID
	END



	EXEC dbo.FetchViewJobCustomView
	IF (@modificationtime>0)  
	BEGIN
		
		
		DELETE A
			from #jobs A FULL JOIN #tmp2 B
			ON A.JobID = B.JobID
			WHERE A.JobID IS NULL
			AND A.ParentJobID IS NOT NULL
	END
	SELECT	JobID, KSName, VersID, MachineObjID, DropKPObjID, BuildID, SourceID, LastRunTime,
		dbo.fnLookupUserNameFromSID(SubmitUserID), SubmitTime, dbo.fnLookupUserNameFromSID(StopUserID), StopTime, dbo.fnLookupUserNameFromSID(PauseUserID), PauseTime,
		Status, IconID, ParentJobID,
		ChildCount, ChildRunningCount, ChildOpenCount, ChildStopCount, ChildErrorCount, VirtualJobID, ModificationTime, NodeID 
	FROM 	#jobs
	ORDER BY JobID

END

exec master..nqp_sp_done @pidx, @stime
COMMIT TRANSACTION FetchViewJob
RETURN 0



GO


