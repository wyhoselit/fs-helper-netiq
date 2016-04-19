IF OBJECT_ID ( 'dbo.CC_FetchAllActionKS', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_FetchAllActionKS]
GO


CREATE Procedure [dbo].[CC_FetchAllActionKS] 
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'CC_FetchAllActionKS', @pidx output, @stime output

SELECT v.Name, k.VersID, v.VirtualKSID, k.Status, k.Platform, t.TextField as kpp, k.Description 
FROM dbo.VirtualKS v, dbo.KS k, dbo.TextPt t 
WHERE k.Status & 0x00000008 <> 0 AND v.Name = k.Name AND v.VersID & k.VersID <> 0 AND k.KSParameterXMLPt = t.TextPointerID

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


