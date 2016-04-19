IF OBJECT_ID ( 'dbo.Data_itr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[Data_itr]
GO


CREATE TRIGGER [dbo].[Data_itr] ON dbo.Data 
WITH ENCRYPTION
FOR INSERT
AS
IF (@@ROWCOUNT=0) RETURN
DECLARE @mt int, @dataid int
DECLARE @stime int, @pidx int
exec master..nqp_iutrig_try 'Data', @pidx output, @stime output
EXEC master..nq_time @mt output
UPDATE dbo.modtime
  SET ins_upt=CASE WHEN @mt>ins_upt THEN @mt ELSE ins_upt END
  WHERE tabid=5 

  exec master..nqp_iutrig_done @pidx, @stime


GO


