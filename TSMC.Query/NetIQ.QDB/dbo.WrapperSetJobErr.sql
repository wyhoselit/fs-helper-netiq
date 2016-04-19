IF OBJECT_ID ( 'dbo.WrapperSetJobErr', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[WrapperSetJobErr]
GO


CREATE PROCEDURE [dbo].[WrapperSetJobErr]
	@jobid int,
	@machineobjid int,
	@viewname varchar(20)
WITH ENCRYPTION
AS
DECLARE @mt int, @machinename varchar(128), @msg varchar(255), @now int, @rc int, @rc1 int, @jobstatus int, @typename varchar(255)
exec master..nq_time @mt output
SELECT @machinename=Name
  FROM dbo.Object
  WHERE ObjID=@machineobjid
	AND TypeID in (SELECT TypeID from dbo.fnListAllMachineType(0) )

	AND Status&0x08000000=0
IF (@@ROWCOUNT<>1)
BEGIN
  RAISERROR('WrapperSetJobErr: invalid machine objid %d',18,-1,@machineobjid)
  RETURN -1
END
IF NOT (@jobid IS NULL)
BEGIN
  SELECT @jobstatus=Status FROM dbo.Job WHERE JobID=@jobid AND Status&0x08000000=0
  IF (@@ROWCOUNT<>1)
  BEGIN
    RAISERROR('WrapperSetJobErr: invalid jobid %d',18,-1,@jobid)
    RETURN -1
  END
 

END

SELECT @msg = 'Discovery for ' + @viewname + ' failed', @typename=CASE @jobstatus&0x00100000 WHEN 0 THEN 'NT_MachineFolder' ELSE 'UNIX_MachineFolder' END
EXEC master..nq_now @now output
EXEC @rc = dbo.CreateEvent @rc1 output, @rc1 output, @jobid, @machineobjid, @machinename, 
	@now, NULL, @typename, @machinename, NULL, 5, @msg, NULL, @rc1 output,
	1, NULL
IF (@rc<>0)
BEGIN
  RAISERROR('WrapperSetJobErr: failed to create an event for view %s, jobid %d, machinename %s',18,-1,@viewname,@jobid,@machinename)
  RETURN -1
END
RETURN 0


GO


