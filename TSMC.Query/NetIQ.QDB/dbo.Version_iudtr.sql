IF OBJECT_ID ( 'dbo.Version_iudtr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[Version_iudtr]
GO


CREATE TRIGGER [dbo].[Version_iudtr] ON dbo.Version
WITH ENCRYPTION
FOR INSERT,UPDATE,DELETE
AS
DECLARE @stime int, @pidx int
DECLARE @mt int
exec master..nqp_iutrig_try 'Version', @pidx output, @stime output
EXEC master..nq_time @mt output
EXEC dbo.QDW_UpdateEndModTime 'Version', @mt
exec master..nqp_iutrig_done @pidx, @stime


GO


