IF OBJECT_ID ( 'dbo.Object_itr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[Object_itr]
GO


CREATE TRIGGER [dbo].[Object_itr] ON dbo.Object 
WITH ENCRYPTION
FOR INSERT 
AS
IF (@@ROWCOUNT=0) RETURN
DECLARE @mt int
DECLARE @stime int, @pidx int
exec master..nqp_iutrig_try 'Object', @pidx output, @stime output
EXEC master..nq_time @mt output


UPDATE dbo.Object 
  SET dbo.Object.ModificationTime = @mt
  FROM dbo.Object O WITH (index=1), inserted
  WHERE O.ObjID = inserted.ObjID 
  
UPDATE dbo.modtime
  SET ins_upt=CASE WHEN @mt>ins_upt THEN @mt ELSE ins_upt END
  WHERE tabid=3 
exec master..nqp_iutrig_done @pidx, @stime


GO


