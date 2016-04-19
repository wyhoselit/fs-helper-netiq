IF OBJECT_ID ( 'dbo.msFetchRunningJob', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[msFetchRunningJob]
GO


CREATE PROCEDURE [dbo].[msFetchRunningJob]
	@machinename varchar (128) 
WITH ENCRYPTION
AS
DECLARE @pidx int, @stime int, @machineobjid int
exec master..nqp_sp_try 'msFetchRunningJob', @pidx output, @stime output

SELECT @machinename=UPPER(@machinename)
SELECT @machineobjid=ObjID from dbo.Object (NOLOCK) WHERE Name = @machinename 
	AND TypeID IN (SELECT TypeID From fnListAllMachineType(0)) 
	 AND Status & 0x08000000=0
IF (@machineobjid IS NULL)
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR('msFetchRunningJob: Invalid machine name %s', 18, -1, @machinename)
  RETURN -1
END

SELECT J.JobID,O.Name,J.MachineObjID,O.Status,J.Status&0xFF,J.ModificationTime
  FROM dbo.Job J (NOLOCK),dbo.Object O (NOLOCK)
 WHERE O.ObjID = @machineobjid 
   AND J.MachineObjID = @machineobjid
   AND J.Status&0x08000001=1
   AND J.ParentJobID IS NOT NULL

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


