IF OBJECT_ID ( 'dbo.DeleteDataHeaderEx', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[DeleteDataHeaderEx]
GO


CREATE PROCEDURE [dbo].[DeleteDataHeaderEx]
	@dataid int,
	@force int,
	@others int output,
	@batch int = 1,
	@machinename varchar(128)
WITH ENCRYPTION
AS
DECLARE @pidx int, @stime int
DECLARE @mt int
exec master..nqp_sp_try 'DeleteDataHeaderEx', @pidx output, @stime output

DECLARE @nq_debug int
DECLARE @rc       int
EXEC @rc = dbo.GetGlobalPref 9999 , @nq_debug output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN 
	IF (@batch=0 OR @nq_debug=1)
		RAISERROR('failed dbo.GetGlobalPref 9999.', 18, -1)
	exec master..nqp_sp_error @pidx
	RETURN -1
END




Declare @jobid int, @streamid int, @streamname varchar(1024)
Declare @jobdatainfo Table( JobID int, DataID int)
Select @jobid = JobID, @streamid = StreamID, @streamname= StreamName From dbo.DataHeader Where DataID = @dataid 

IF EXISTS( SELECT * FROM dbo.Job (NOLOCK) Where MasterJobID=@jobid AND Status & 0x08000000=0) 
	INSERT INTO @jobdatainfo (JobID, DataID) 
		SELECT J.JobID, DataID FROM dbo.Job J(NOLOCK), dbo.DataHeader H 
			Where MasterJobID=@jobid AND J.Status & 0x08000000=0 
			AND (StreamID =@streamid OR StreamID IS NULL)
			AND (StreamName = @streamname OR StreamName  is NULL)
			AND J.JobID = H.JobID AND H.Status & 0x08000000=0
	

SELECT @others = 0
IF (@force=1)
BEGIN
  DELETE dbo.DataLogon WHERE DataID =@dataid OR DataID in (Select DataID From @jobdatainfo ) 
  IF (@@ERROR<>0)
  BEGIN
    IF (@batch=0 OR @nq_debug=1)
      RAISERROR('DeleteDataHeaderEx: failed to delete DataLogon for dataid %d',18,-1,@dataid)
    exec master..nqp_sp_error @pidx
    RETURN -1
  END
END
ELSE
BEGIN
  SELECT @others=COUNT(DataID) FROM dbo.DataLogon WHERE (DataID=@dataid  OR DataID in (Select DataID From @jobdatainfo) ) 
			 AND MachineName<>@machinename
  IF (@others <> 0)
  BEGIN
     
    exec master..nqp_sp_done @pidx, @stime
    RETURN 0
  END
  ELSE
  BEGIN
    DELETE dbo.DataLogon WHERE DataID=@dataid OR DataID in (Select DataID From @jobdatainfo ) 
    IF (@@ERROR<>0)
    BEGIN
      IF (@batch=0 OR @nq_debug=1)
        RAISERROR('DeleteDataHeaderEx: failed to delete DataLogon for dataid %d',18,-1,@dataid)
      exec master..nqp_sp_error @pidx
      RETURN -1
    END
  END
END

EXEC master..nq_time @mt output
Update dbo.DataHeader 
	Set Status = Status | 0x08000000,
	StreamID = CASE WHEN StreamID > 900000000 THEN StreamID ELSE StreamID + @mt END
WHERE DataID=@dataid OR DataID in (Select DataID From @jobdatainfo ) 
IF (@@ERROR <> 0)
BEGIN
  IF (@batch=0 OR @nq_debug=1)
    RAISERROR('DeleteDataHeaderEx: fail to mark delete DataHeader for dataid %d',18,-1,@dataid)
  exec master..nqp_sp_error @pidx
  RETURN -1 
END
UPDATE dbo.modtime
  SET del=CASE WHEN @mt>del THEN @mt ELSE del END
  WHERE tabid=4 
IF (@@ERROR <> 0)
BEGIN
  IF (@batch=0 OR @nq_debug=1)
    RAISERROR('DeleteDataHeaderEx: fail to update moditme for mark delete dataid %d',18,-1,@dataid)
  exec master..nqp_sp_error @pidx
  RETURN -1 
END
INSERT dbo.DataHeaderDeleted (DataID, JobID, MCMachineObjID, StreamID, StreamName, ModificationTime)
  SELECT DataID, JobID, MCMachineObjID, StreamID, StreamName, @mt
  FROM dbo.DataHeader where DataID = @dataid OR DataID in (Select DataID From @jobdatainfo ) 
IF (@@ERROR <> 0)
BEGIN
  IF (@batch=0 OR @nq_debug=1)
    RAISERROR('DeleteDataHeaderEx: fail to insert DataHeaderDeleted for dataid %d',18,-1,@dataid)
  exec master..nqp_sp_error @pidx
  RETURN -1 
END

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


