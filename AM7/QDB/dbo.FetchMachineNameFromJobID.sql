IF OBJECT_ID ( 'dbo.FetchMachineNameFromJobID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchMachineNameFromJobID]
GO


CREATE PROCEDURE [dbo].[FetchMachineNameFromJobID]
	@jobid int,
	@machinename varchar(128 ) out
WITH ENCRYPTION
AS
DECLARE @machineobjid int
SELECT @machineobjid = MachineObjID
 FROM dbo.Job (NOLOCK)
  WHERE JobID = @jobid
IF (@@ROWCOUNT<>1)
BEGIN
  RAISERROR('FetchMachineNameFromJobID: invalid jobid %d',18,-1,@jobid)
  RETURN -1
END
SELECT @machinename=Name
  FROM dbo.Object (NOLOCK)
  WHERE ObjID=@machineobjid
	AND TypeID in (SELECT TypeID from dbo.fnListAllMachineType(0) )

	AND Status&0x08000000=0
IF (@@ROWCOUNT<>1)
BEGIN
  RAISERROR('FetchMachineNameFromJobID: invalid machineobjid %d',18,-1,@machineobjid)
  RETURN -1
END
RETURN 0


GO


