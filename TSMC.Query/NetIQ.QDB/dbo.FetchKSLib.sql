IF OBJECT_ID ( 'dbo.FetchKSLib', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchKSLib]
GO


CREATE PROCEDURE [dbo].[FetchKSLib]  
	@umbrellaksid int, @versid int
WITH ENCRYPTION
AS 
DECLARE @ksid int
SELECT @ksid = KSID FROM dbo.KS WHERE VirtualKSID = @umbrellaksid and VersID = @versid
IF (@@ERROR <> 0)
BEGIN
	
	RAISERROR('FetchKSLib: failed to select KS', 18, -1)
	RETURN -1
END
SELECT DISTINCT A.Name FROM dbo.KS A, dbo.KSLib_KS B WHERE B.KSID = @ksid AND B.KSLibID = A.KSID
IF (@@ERROR <> 0)
BEGIN
	
	RAISERROR('FetchKSLib: failed to select KS, KSLib_KS', 18, -1)
	RETURN -1
END
RETURN 0


GO


