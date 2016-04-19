IF OBJECT_ID ( 'dbo.ObjectType_iudtr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[ObjectType_iudtr]
GO


CREATE TRIGGER [dbo].[ObjectType_iudtr] ON dbo.ObjectType
WITH ENCRYPTION
FOR INSERT,UPDATE,DELETE
AS
DECLARE @stime int, @pidx int
DECLARE @mt int
exec master..nqp_iutrig_try 'ObjectType', @pidx output, @stime output
EXEC master..nq_time @mt output
EXEC dbo.QDW_UpdateEndModTime 'ObjectType', @mt
exec master..nqp_iutrig_done @pidx, @stime


GO


