IF OBJECT_ID ( 'dbo.CreateKPWex', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateKPWex]
GO


CREATE PROCEDURE [dbo].[CreateKPWex]
	@kpwid int output,
	@machineobjid int, 
	@label varchar(255),
	@sublabel varchar(255),
	@val1 varbinary(255),
	@val2 varbinary(255),
	@val3 varbinary(255)
WITH ENCRYPTION
AS
DECLARE @now int
EXEC @kpwid = dbo.GetNextTabID 11 
IF (@kpwid IS NULL)
BEGIN
  SELECT @kpwid = 0
  RAISERROR('CreateKPWex: failed to get id for kpw entry with label %s, sublabel %s', @label, @sublabel)
  RETURN -1
END
EXEC master..nq_now @now output
INSERT dbo.KPW (KPWID, MachineObjID, CreateUserID, CreateTime, 
	Label, SubLabel, Val1, Val2, Val3)
  VALUES(@kpwid, @machineobjid, SUSER_SID(), @now,
	@label, @sublabel, @val1, @val2, @val3)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('CreateKPWex: failed to create kpw entry with label %s, sublabel %s', @label, @sublabel)
  RETURN -1
END
RETURN 0


GO


