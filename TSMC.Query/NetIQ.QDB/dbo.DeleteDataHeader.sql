IF OBJECT_ID ( 'dbo.DeleteDataHeader', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[DeleteDataHeader]
GO


CREATE PROCEDURE [dbo].[DeleteDataHeader]
	@dataid int,
	@force int,
	@others int output,
	@machinename varchar(128)
WITH ENCRYPTION
AS
DECLARE @rc int
BEGIN TRANSACTION DeleteDataHeader
SAVE TRANSACTION DeleteDataHeader
EXEC @rc = dbo.DeleteDataHeaderEx @dataid, @force, @others output,0,@machinename
IF (@rc = 0)
BEGIN
  COMMIT TRANSACTION DeleteDataHeader
END
ELSE
BEGIN
  ROLLBACK TRANSACTION DeleteDataHeader
  COMMIT TRANSACTION DeleteDataHeader
END
RETURN @rc


GO


