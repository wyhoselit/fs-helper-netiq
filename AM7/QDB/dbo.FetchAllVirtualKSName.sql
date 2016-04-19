IF OBJECT_ID ( 'dbo.FetchAllVirtualKSName', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchAllVirtualKSName]
GO


CREATE PROCEDURE [dbo].[FetchAllVirtualKSName]
	@mt int = 0
WITH ENCRYPTION
AS
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'FetchAllVirtualKSName', @pidx output, @stime output
SELECT 	Name 
	FROM 	dbo.VirtualKS 
	WHERE 	ModificationTime >=@mt
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


