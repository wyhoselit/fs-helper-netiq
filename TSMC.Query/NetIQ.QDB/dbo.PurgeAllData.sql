IF OBJECT_ID ( 'dbo.PurgeAllData', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[PurgeAllData]
GO


CREATE PROCEDURE [dbo].[PurgeAllData]
WITH ENCRYPTION
AS
SET NOCOUNT ON

DELETE FROM dbo.DataLogon WHERE DataID IN (SELECT DataID FROM DataHeader WHERE Status & 0x08000000 = 0x08000000)


DELETE FROM dbo.DataRejected WHERE JobID NOT IN (select JobID from dbo.Job)


IF (NOT EXISTS (SELECT * FROM dbo.DataHeader)) RETURN 0

CREATE TABLE #tmp0 (DataID int, DeleteTime int NULL, MaxTime int NULL, LogLimit int NULL)



CREATE TABLE #tmp1 (DataID int NOT NULL PRIMARY KEY, DeleteTime int NULL, ActualDelCount int NULL) 
CREATE TABLE #tmp2 (DataID int, CountUpdate int NULL, AvgUpdate float NULL, MaxUpdate float NULL, MinUpdate float NULL)
CREATE TABLE #tmp3 (DataID int, DeleteTime int)
DECLARE @totcount int , @dataid int, @actualdelcount int, @mt int
DECLARE @val int
DECLARE @UseTodaysDate int
DECLARE @UTCTimeNow int
DECLARE @DefaultDataLogLimit int
DECLARE @BatchSize int

EXEC dbo.GetGlobalPrefByName 'PurgeDataFromToday', @val output, @BatchMode = 1
SELECT @UseTodaysDate = ISNULL(@val,0)
IF (@UseTodaysDate = 1) 
BEGIN
	EXEC master..nq_time @UTCTimeNow OUTPUT
	INSERT #tmp0 (DataID, MaxTime)
	 SELECT DISTINCT DataID, @UTCTimeNow
	  FROM dbo.Data (NOLOCK)
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('PurgeAllData: failed to insert #tmp0 from Data',18,-1)
		RETURN -1
	END
END
ELSE
BEGIN
	INSERT #tmp0 (DataID, MaxTime)
	 SELECT DataID, MAX(Time)
	  FROM dbo.Data (NOLOCK)
	   GROUP BY DataID
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('PurgeAllData: failed to insert #tmp0 from Data',18,-1)
		RETURN -1
	END
END
EXEC dbo.GetGlobalPrefByName 'DefaultDataLogLimit', @val output, @BatchMode = 1
SELECT @DefaultDataLogLimit = ISNULL(@val,8)
UPDATE #tmp0 
 SET LogLimit = ISNULL(B.LogLimit,@DefaultDataLogLimit)
  FROM #tmp0 A, dbo.DataHeader B (NOLOCK)
   WHERE A.DataID = B.DataID
IF (@@ERROR<>0)
BEGIN
	RAISERROR('PurgeAllData: failed to update #tmp0 with LogLimit from DataHeader',18,-1)
	RETURN -1
END
UPDATE #tmp0 
 SET DeleteTime = MaxTime - (LogLimit * 86400)
IF (@@ERROR<>0)
BEGIN
	RAISERROR('PurgeAllData: failed to insert update #tmp0 with DeleteTime',18,-1)
	RETURN -1
END
INSERT #tmp1 (DataID, ActualDelCount)
 SELECT A.DataID, COUNT(A.DataID)
  FROM dbo.Data A (NOLOCK), #tmp0 B
   WHERE A.DataID = B.DataID
   AND A.Time < B.DeleteTime
    GROUP by A.DataID
IF (@@ERROR<>0)
BEGIN
	RAISERROR('PurgeAllData: failed to set actual del count of #tmp1',18,-1)
	RETURN -1
END

UPDATE #tmp1
 SET DeleteTime = B.DeleteTime
  FROM #tmp1 A, #tmp0 B
   WHERE A.DataID = B.DataID
IF (@@ERROR<>0)
BEGIN
  RAISERROR('PurgeAllData: failed to set delete time of #tmp1',18,-1)
  RETURN -1
END

EXEC dbo.GetGlobalPrefByName 'PurgeAllDataBatchSize', @val output, @BatchMode = 1
SELECT @BatchSize = ISNULL(@val,10000)
SELECT @totcount = 0
DECLARE temp_cursor CURSOR FOR SELECT DataID, ActualDelCount FROM #tmp1
OPEN temp_cursor
FETCH NEXT FROM temp_cursor INTO @dataid, @actualdelcount
WHILE (@@FETCH_STATUS = 0)
BEGIN
	INSERT #tmp3 (DataID, DeleteTime)
	 SELECT DataID, DeleteTime 
	  FROM #tmp1
	   WHERE DataID = @dataid

	SELECT @totcount = @totcount + @actualdelcount 

	IF (@totcount >= @BatchSize)
	BEGIN
		SELECT @totcount = 0
		DELETE dbo.Data
		 FROM #tmp3 B
		  WHERE dbo.Data.DataID = B.DataID 
		  AND dbo.Data.Time < B.DeleteTime
		IF (@@ERROR<>0)
		BEGIN
			DEALLOCATE temp_cursor
			RAISERROR('PurgeAllData: failed to delete dbo.Data',18,-1)
			RETURN -1
		END
		
		
		TRUNCATE TABLE #tmp3
	END
	FETCH NEXT FROM temp_cursor INTO @dataid, @actualdelcount
END
DEALLOCATE temp_cursor

IF (SELECT COUNT(DataID) FROM #tmp3)>0
BEGIN
	DELETE dbo.Data
	 FROM #tmp3 B
	  WHERE dbo.Data.DataID = B.DataID 
	  AND dbo.Data.Time < B.DeleteTime
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('PurgeAllData: failed to delete dbo.Data',18,-1)
		RETURN -1
	END
	
	
END

EXEC master..nq_time @mt output

UPDATE dbo.DataHeader
 SET dbo.DataHeader.PtCount = CASE WHEN dbo.DataHeader.PtCount < B.ActualDelCount THEN 0 ELSE dbo.DataHeader.PtCount - B.ActualDelCount END,
	dbo.DataHeader.ModificationTime = @mt
  FROM #tmp1 B
   WHERE dbo.DataHeader.DataID = B.DataID
IF (@@ERROR<>0)
BEGIN
  RAISERROR('PurgeAllData: failed to update PtCount in dbo.DataHeader',18,-1)
  RETURN -1
END


DECLARE @jobstatus int
DECLARE Dataheader_cursor CURSOR FOR
SELECT DataID 
	From dbo.DataHeader 
	Where (PtCount = 0 OR DataID NOT IN 
        (SELECT distinct DataID From dbo.Data)) 
        And Status & 0x08000000=0
Open Dataheader_cursor
Fetch Next From Dataheader_cursor INTO @dataid
While(@@Fetch_Status = 0)
BEGIN
	Select @jobstatus = J.Status 
	From dbo.DataHeader D,dbo.Job J
	Where D.JobID = J.JobID
	And J.Status & 0x08000000 = 0
        And D.DataID = @dataid
	If (@jobstatus & 0xFF <> 1)
	BEGIN  
		Update dbo.DataHeader 
		Set Status = Status | 0x08000000 
		
		Where DataID = @dataid
		IF (@@ERROR<>0)
		BEGIN
		  RAISERROR('PurgeAllData: failed to mark delete DataHeader',18,-1)
		  RETURN -1
		END
	END
	Fetch Next From Dataheader_cursor INTO @dataid
END
Deallocate Dataheader_cursor


DECLARE Dataheader_cursor CURSOR FOR
SELECT DataID From dbo.DataHeader Where Status & 0x08000000 = 0x08000000
Open Dataheader_cursor
Fetch Next From Dataheader_cursor INTO @dataid
While(@@Fetch_Status = 0)
BEGIN
	Delete dbo.Data Where DataID = @dataid	
	IF (@@ERROR<>0)
	BEGIN
	  RAISERROR('PurgeAllData: failed to delete Data where dataid = %d',18,-1,@dataid)
	  RETURN -1
	END
	Delete dbo.DataHeader Where DataID = @dataid
	IF (@@ERROR<>0)
	BEGIN
	  RAISERROR('PurgeAllData: failed to delete DataHeader where dataid = %d',18,-1,@dataid)
	  RETURN -1
	END
	Fetch Next From Dataheader_cursor INTO @dataid
END
Deallocate Dataheader_cursor

EXEC dbo.GetGlobalPref 18 , @val output
IF (@val <> 1)  
	RETURN 0 


INSERT #tmp2 (DataID, CountUpdate, AvgUpdate, MaxUpdate, MinUpdate)
 SELECT B.DataID, COUNT(B.Value), AVG(B.Value), MAX(B.Value), MIN(B.Value)
  FROM #tmp1 A, dbo.Data B (NOLOCK)
   WHERE A.DataID = B.DataID
    GROUP by B.DataID
IF (@@ERROR<>0)
BEGIN
  RAISERROR('PurgeAllData: failed to insert #tmp2',18,-1)
  RETURN -1
END

UPDATE 	dbo.DataHeader
 SET 	dbo.DataHeader.PtCount = B.CountUpdate,
		dbo.DataHeader.StatAvgVal = B.AvgUpdate,
		dbo.DataHeader.StatMaxVal = B.MaxUpdate,
		dbo.DataHeader.StatMinVal = B.MinUpdate,
		dbo.DataHeader.ModificationTime = @mt
  FROM 	#tmp2 B
   WHERE dbo.DataHeader.DataID = B.DataID
IF (@@ERROR<>0)
BEGIN
  RAISERROR('PurgeAllData: failed to update DataHeader w/ stat info',18,-1)
  RETURN -1
END
RETURN 0


GO


