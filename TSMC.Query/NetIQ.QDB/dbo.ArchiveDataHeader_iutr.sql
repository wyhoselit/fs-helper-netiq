IF OBJECT_ID ( 'dbo.ArchiveDataHeader_iutr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[ArchiveDataHeader_iutr]
GO


CREATE TRIGGER [dbo].[ArchiveDataHeader_iutr] ON dbo.ArchiveDataHeader 
WITH ENCRYPTION
FOR INSERT,UPDATE
AS
IF (@@ROWCOUNT=0) RETURN
DECLARE @mt int, @dataid int
DECLARE @stime int, @pidx int
exec master..nqp_iutrig_try 'ArchiveDataHeader', @pidx output, @stime output
EXEC master..nq_time @mt output
UPDATE dbo.ArchiveDataHeader
  SET ModificationTime=@mt
  FROM dbo.ArchiveDataHeader D , inserted
  WHERE D.DataID = inserted.DataID
exec master..nqp_iutrig_done @pidx, @stime


GO


