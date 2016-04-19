IF OBJECT_ID ( 'dbo.licensesum_iudtr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[licensesum_iudtr]
GO


CREATE TRIGGER [dbo].[licensesum_iudtr] ON dbo.licensesum
WITH ENCRYPTION
FOR INSERT,UPDATE,DELETE
AS
DECLARE @stime int, @pidx int
DECLARE @mt int
exec master..nqp_iutrig_try 'licensesum', @pidx output, @stime output
EXEC master..nq_time @mt output
EXEC dbo.QDW_UpdateEndModTime 'licensesum', @mt
exec master..nqp_iutrig_done @pidx, @stime


GO


