IF OBJECT_ID ( 'dbo.SetGlobalPref', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[SetGlobalPref]
GO


CREATE PROCEDURE [dbo].[SetGlobalPref]
	@id int,
	@val int
WITH ENCRYPTION
AS
DECLARE @now int, @mt int, @operation varchar(40)
EXEC master..nq_time @mt out
EXEC master..nq_now @now output

UPDATE dbo.GlobalPref
  SET val = @val
  WHERE id = @id
IF (@@ERROR <> 0 OR @@ROWCOUNT <> 1)
BEGIN
  RAISERROR('SetGlobalPref: failed to set id %d to %d in GlobalPref',18,-1,@id,@val)
  RETURN -1
END

Declare @sqlstr varchar(256)
IF @id=150 
 BEGIN  
 	IF EXISTS (select * from msdb.dbo.sysobjects where name = 'sysschedules')       
	BEGIN		
		SET @sqlstr='UPDATE msdb..sysschedules set freq_subday_interval='+ convert(varchar(100),@val) +' where name LIKE ''NetIQ%'' AND name LIKE ''%PurgeData%'''
		EXEC(@sqlstr)
	END
 	ELSE
	BEGIN
		SET @sqlstr='UPDATE msdb..sysjobschedules set freq_subday_interval='+ convert(varchar(100),@val) +' where name LIKE ''NetIQ%'' AND name LIKE ''%PurgeData%'''
  		
		Exec(@sqlstr)
	END
END


IF (@val = 1)
	SELECT @operation = 'Auditing-ON'
ELSE
	SELECT @operation = 'Auditing-OFF'		

IF (@id = 28)  
BEGIN
  INSERT INTO dbo.JobHistory (JobID, LogTime, Operation, UserID, ModificationTime)
  VALUES (0, @now, @operation, SUSER_SID(), @mt)
  IF (@@ERROR<>0)
  BEGIN
    RAISERROR('SetGlobalPref: failed to insert into dbo.JobHistory',18,-1)
    RETURN -1
  END
END

IF (@id = 29)  
BEGIN
  INSERT dbo.ActionHistory(ActionID, OwnerJobID, ActionIdx, LogTime, Operation, ModificationTime)
  VALUES (0, 0, 0, @now, @operation, @mt)
  IF (@@ERROR<>0)
  BEGIN
    RAISERROR('SetGlobalPref: failed to insert into dbo.ActionHistory',18,-1)
    RETURN -1
  END
END

IF (@id = 72)  
BEGIN
INSERT INTO dbo.EventHistory (EventID, UserID, LogTime, Operation, ModificationTime)
  VALUES (0, SUSER_SID(), @now, @operation, @mt)
  IF (@@ERROR<>0)
  BEGIN
    RAISERROR('SetGlobalPref: failed to insert into dbo.EventHistory',18,-1)
    RETURN -1
  END
END

RETURN 0


GO


