IF OBJECT_ID ( 'dbo.DataHeader_iutr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[DataHeader_iutr]
GO




CREATE TRIGGER [dbo].[DataHeader_iutr] ON dbo.DataHeader 
WITH ENCRYPTION
FOR INSERT,UPDATE
AS
IF (@@ROWCOUNT=0) RETURN
DECLARE @mt int, @dataid int
DECLARE @stime int, @pidx int
exec master..nqp_iutrig_try 'DataHeader', @pidx output, @stime output
EXEC master..nq_time @mt output
UPDATE dbo.DataHeader
  SET dbo.DataHeader.ModificationTime=@mt
  FROM dbo.DataHeader D WITH (index=1), inserted
  WHERE D.DataID = inserted.DataID
UPDATE dbo.modtime
  SET ins_upt=CASE WHEN @mt>ins_upt THEN @mt ELSE ins_upt END
  WHERE tabid=4 

exec master..nqp_iutrig_done @pidx, @stime


GO


