IF OBJECT_ID ( 'dbo.FetchObjectTypeName', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchObjectTypeName]
GO


CREATE PROCEDURE [dbo].[FetchObjectTypeName]
	@objid int,
	@typename varchar(40) output 
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'FetchObjectTypeName', @pidx output, @stime output

SELECT @typename = T.Name
	FROM dbo.Object O (NOLOCK), dbo.ObjectType T (NOLOCK)
	WHERE O.TypeID = T.TypeID
	AND O.ObjID = @objid
	AND O.Status & 0x08000000 = 0
IF (@@ROWCOUNT <> 1)
BEGIN
	RAISERROR('FetchObjectTypeName: invalid objid %d',18,-1,@objid)
	exec master..nqp_sp_error @pidx
	RETURN -1
END
exec master..nqp_sp_done @pidx, @stime

RETURN 0


GO


