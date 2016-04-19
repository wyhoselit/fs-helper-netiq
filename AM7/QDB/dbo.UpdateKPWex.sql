IF OBJECT_ID ( 'dbo.UpdateKPWex', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateKPWex]
GO


CREATE PROCEDURE [dbo].[UpdateKPWex]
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

DECLARE @rc int, @xval1 varbinary(255), @xval2 varbinary(255), @xval3 varbinary(255)
SELECT @machinename=UPPER(@machinename)

EXEC @rc = master..nqsql_binencrypt @val1, @xval1 out   
IF (@rc<>0)
BEGIN
  RAISERROR('UpdateKPWex: nqsql_binencrypt failed with val1, label %s, sublabel %s',18,-1,@label, @sublabel)
  RETURN -1
END
EXEC @rc = master..nqsql_binencrypt @val2, @xval2 out   
IF (@rc<>0)
BEGIN
  RAISERROR('UpdateKPWex: nqsql_binencrypt failed with val2, label %s, sublabel %s',18,-1,@label, @sublabel)
  RETURN -1
END
EXEC @rc = master..nqsql_binencrypt @val3, @xval3 out   
IF (@rc<>0)
BEGIN
  RAISERROR('UpdateKPWex: nqsql_binencrypt failed with val3, label %s, sublabel %s',18,-1,@label, @sublabel)
  RETURN -1
END
EXEC @rc = dbo.UpdateKPWex2 @kpwid out, @machinename, @label, @sublabel, @xval1, @xval2, @xval3, @machtype
IF (@rc <> 0)
BEGIN
  IF (@machinename IS NOT NULL)
    RAISERROR('UpdateKPWex: failed for machine %s, label %s, sublabel %s', @machinename, @label, @sublabel)
  ELSE
    RAISERROR('UpdateKPWex: failed for machine NULL, label %s, sublabel %s', @label, @sublabel)
  RETURN -1    
END
RETURN 0


GO


