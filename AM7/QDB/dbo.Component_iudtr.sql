IF OBJECT_ID ( 'dbo.Component_iudtr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[Component_iudtr]
GO


CREATE TRIGGER [dbo].[Component_iudtr] ON dbo.Component
WITH ENCRYPTION
FOR INSERT,UPDATE,DELETE
AS
DECLARE @stime int, @pidx int
DECLARE @mt int
exec master..nqp_iutrig_try 'Component', @pidx output, @stime output
EXEC master..nq_time @mt output
EXEC dbo.QDW_UpdateEndModTime 'Component', @mt
exec master..nqp_iutrig_done @pidx, @stime


GO


