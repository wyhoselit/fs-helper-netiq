IF OBJECT_ID ( 'dbo.FetchKPWex', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchKPWex]
GO


CREATE PROCEDURE [dbo].[FetchKPWex]
	@machineobjid int,	
	@label varchar(255),
	@sublabel varchar(255),
	@val1 varbinary(255) out,
	@val2 varbinary(255) out,
	@val3 varbinary(255) out
WITH ENCRYPTION
AS
IF (@machineobjid IS NOT NULL)
  SELECT @val1=Val1, @val2=Val2, @val3=Val3
    FROM dbo.KPW
    WHERE MachineObjID=@machineobjid AND Label=@label AND SubLabel=@sublabel
ELSE
  SELECT @val1=Val1, @val2=Val2, @val3=Val3
    FROM dbo.KPW
    WHERE MachineObjID IS NULL AND Label=@label AND SubLabel=@sublabel
IF (@@ROWCOUNT <> 1)
BEGIN
  IF (@machineobjid IS NOT NULL)
    RAISERROR('FetchKPWex: invalid machineobjid %d or label %s or sublabel %s',
	18, -1, @machineobjid, @label, @sublabel)
  ELSE
    RAISERROR('FetchKPWex: invalid label %s or sublabel %s', 
	18, -1, @label, @sublabel)
  RETURN -1
END
RETURN 0


GO


