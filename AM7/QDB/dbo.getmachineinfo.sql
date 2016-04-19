IF OBJECT_ID ( 'dbo.getmachineinfo', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[getmachineinfo]
GO


CREATE PROCEDURE [dbo].[getmachineinfo]
	@machineobjid int,
	@machinename varchar(128),
	@msobjid int output,
	@daylight int output,
	@status int out,
	@ms2objid int out
WITH ENCRYPTION
AS
IF (@machinename IS NOT NULL)
BEGIN
  SELECT @machinename = UPPER(@machinename)
  SELECT @machineobjid = ObjID FROM dbo.Object WHERE Name=@machinename 	
	AND TypeID in (SELECT TypeID from dbo.fnListAllMachineType(0) )
	
	AND Status&0x08000000=0
  IF (@@ROWCOUNT<>1)
  BEGIN
    RAISERROR('getmachtimezone: invalid machinename %s',18,-1,@machinename)
    RETURN -1
  END
END
SELECT @msobjid=msobjid, @daylight=daylight, @ms2objid=ms2objid, @status=status FROM dbo.machineinfo WHERE objid=@machineobjid
IF (@@ROWCOUNT<>1) 
BEGIN
  RAISERROR('getmachineinfo: invalid machineobjid %d',18,-1,@machineobjid)
  RETURN -1
END
RETURN 0


GO


