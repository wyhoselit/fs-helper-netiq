IF OBJECT_ID ( 'dbo.FetchKSBagMemberCnt', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchKSBagMemberCnt]
GO


CREATE PROCEDURE [dbo].[FetchKSBagMemberCnt]
	@ksbagid INTEGER
WITH ENCRYPTION
AS

DECLARE @rc int, @f int
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'FetchKSBagMemberCnt', @pidx output, @stime output

EXEC @f = dbo.ifadmin

IF (@f = 1)
  	SELECT 	@rc = COUNT(*) 
		FROM 	dbo.VirtualKS (NOLOCK) 
		WHERE 	ParentVKSID = @ksbagid
ELSE
	SELECT 	@rc = COUNT(*) 
		FROM 	dbo.VirtualKS (NOLOCK) 
		WHERE 	Status&1 = 0
		AND 	ParentVKSID = @ksbagid

exec master..nqp_sp_done @pidx, @stime
RETURN @rc


GO


