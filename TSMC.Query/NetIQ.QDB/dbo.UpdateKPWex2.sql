IF OBJECT_ID ( 'dbo.UpdateKPWex2', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateKPWex2]
GO


CREATE PROCEDURE [dbo].[UpdateKPWex2]
        @kpwid int output,
	@machinename varchar(128),	
	@label varchar(255),
	@sublabel varchar(255),
	@val1 varbinary(255),
	@val2 varbinary(255),
	@val3 varbinary(255),
	@machtype int = 0	
WITH ENCRYPTION
AS

DECLARE @machineobjid int, @rc int

SELECT @kpwid = NULL, @machinename = UPPER(@machinename)

IF (@machinename IS NOT NULL)
BEGIN
  SELECT @machineobjid=ObjID
    FROM dbo.Object
    WHERE Name=@machinename
    AND TypeID in (SELECT TypeID from dbo.fnListAllMachineType(0) )
	
    AND Status&0x08000000 <> 0x08000000
  IF (@@ROWCOUNT <> 1)
  BEGIN
    EXEC @rc = dbo.CreateMachine @machineobjid out, @machinename, NULL, NULL, NULL, 0, @machtype
    IF (@rc <> 0)
    BEGIN
      RAISERROR('UpdateKPWex2: failed to create machine named %s',18,-1,@machinename)
      RETURN -1
    END
  END
  SELECT @kpwid=KPWID FROM dbo.KPW WHERE MachineObjID=@machineobjid AND Label=@label AND SubLabel=@sublabel
END
ELSE
BEGIN
  SELECT @kpwid=KPWID FROM dbo.KPW WHERE MachineObjID IS NULL AND Label=@label AND SubLabel=@sublabel
END
IF (@kpwid IS NOT NULL)
BEGIN
  IF (@machinename IS NOT NULL)
    UPDATE dbo.KPW
	  SET Val1=@val1, Val2=@val2, Val3=@val3
 	  WHERE MachineObjID=@machineobjid AND Label=@label AND SubLabel=@sublabel
  ELSE
    UPDATE dbo.KPW
	  SET Val1=@val1, Val2=@val2, Val3=@val3
 	  WHERE MachineObjID IS NULL AND Label=@label AND SubLabel=@sublabel
  IF (@@ERROR<>0)
  BEGIN 
    IF (@machinename IS NOT NULL)
      RAISERROR('UpdateKPWex2: failed to update the entry for machine %s, label %s, sublabel %s', @machinename, @label, @sublabel)
    ELSE
      RAISERROR('UpdateKPWex2: failed to update the entry for machine NULL, label %s, sublabel %s', @label, @sublabel)
    RETURN -1
  END
END
ELSE
BEGIN
  EXEC @rc = dbo.CreateKPWex @kpwid out, @machineobjid, @label, @sublabel, @val1, @val2, @val3
  IF (@rc <> 0) 
  BEGIN
    IF (@machinename IS NOT NULL)
      RAISERROR('UpdateKPWex2: failed to insert the entry for machine %s, label %s, sublabel %s', @machinename, @label, @sublabel)
    ELSE
      RAISERROR('UpdateKPWex2: failed to insert the entry for machine NULL, label %s, sublabel %s', @label, @sublabel)
    RETURN -1    
  END
END
RETURN 0


GO


