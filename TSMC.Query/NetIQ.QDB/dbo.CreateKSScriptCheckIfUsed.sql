IF OBJECT_ID ( 'dbo.CreateKSScriptCheckIfUsed', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateKSScriptCheckIfUsed]
GO


CREATE PROCEDURE [dbo].[CreateKSScriptCheckIfUsed] 
	@ksname varchar(256)
WITH ENCRYPTION
AS  
DECLARE @stime int, @pidx int

exec master..nqp_sp_try 'CreateKSScriptCheckIfUsed', @pidx output, @stime output

SELECT DISTINCT B.Name UmbrellaKSName, B.VirtualKSID UmbrellaKSID, C.Name KSBagName, C.VirtualKSID KSBagID
	FROM dbo.KS A, dbo.VirtualKS B, dbo.VirtualKS C
	WHERE A.OriginKSName = @ksname
	AND A.VirtualKSID = B.VirtualKSID
	AND B.ParentVKSID = C.VirtualKSID
	AND A.VirtualKSID IS NOT NULL

IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RETURN -1
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


