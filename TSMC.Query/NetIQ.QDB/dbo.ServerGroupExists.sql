IF OBJECT_ID ( 'dbo.ServerGroupExists', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[ServerGroupExists]
GO


CREATE PROCEDURE [dbo].[ServerGroupExists]
   @grpobjid int,
   @name varchar(128)
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @stime int, @pidx int, @rc int
exec master..nqp_sp_try 'ServerGroupExists', @pidx output, @stime output

SELECT @rc = 1
  FROM dbo.Object (NOLOCK)
  WHERE ObjID = @grpobjid
   AND Name = @name 
   AND Status & 0x08000000 <> 0x08000000
IF (@@ROWCOUNT <> 1)
BEGIN
  exec master..nqp_sp_done @pidx, @stime
  RAISERROR('ServerGroupExists: failed to retrieve <objid %d, name %s> from dbo.Object',
	18, -1, @grpobjid, @name)
  RETURN -1 
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


