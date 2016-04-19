IF OBJECT_ID ( 'dbo.QDW_UpdateObjectReturn', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[QDW_UpdateObjectReturn]
GO


CREATE PROCEDURE [dbo].[QDW_UpdateObjectReturn]
WITH ENCRYPTION
AS

DECLARE @mt INT
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'QDW_UpdateObjectReturn', @pidx output, @stime output
EXEC dbo.QDW_FetchEndModTime 'Object', @mt OUTPUT

UPDATE dbo.Object 
 SET QDW_Flag = 0 
  FROM dbo.QDW_Object A, dbo.Object B
   WHERE A.NQObjID = B.ObjID
   AND B.ModificationTime <= @mt 
   AND B.QDW_Flag IS NULL
IF (@@ERROR <> 0)
BEGIN
  RAISERROR('QDW_UpdateObjectReturn: failed',18,-1)
  exec master..nqp_sp_error @pidx
  RETURN -1 
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


