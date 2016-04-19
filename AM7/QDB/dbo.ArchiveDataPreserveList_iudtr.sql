IF OBJECT_ID ( 'dbo.ArchiveDataPreserveList_iudtr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[ArchiveDataPreserveList_iudtr]
GO


CREATE TRIGGER [dbo].[ArchiveDataPreserveList_iudtr] ON dbo.ArchiveDataPreserveLegend
WITH ENCRYPTION
FOR INSERT,UPDATE,DELETE
AS
DECLARE @stime int, @pidx int
DECLARE @mt int
exec master..nqp_iutrig_try 'ArchiveDataPreserveList', @pidx output, @stime output
EXEC master..nq_time @mt output
if exists (select * from dbo.sysobjects where id = object_id(N'[dbo].[UpdateArchDataPreserveList]') and OBJECTPROPERTY(id, N'IsProcedure') = 1)
exec dbo.UpdateArchDataPreserveList
exec master..nqp_iutrig_done @pidx, @stime


GO


