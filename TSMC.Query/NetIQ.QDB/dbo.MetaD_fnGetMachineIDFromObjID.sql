IF OBJECT_ID ( 'dbo.MetaD_fnGetMachineIDFromObjID', 'FN' ) IS NOT NULL
DROP FUNCTION [dbo].[MetaD_fnGetMachineIDFromObjID]
GO




CREATE FUNCTION [dbo].[MetaD_fnGetMachineIDFromObjID] (@objid int)
RETURNS int
WITH ENCRYPTION
AS
BEGIN
	DECLARE @nRet int
	SELECT @nRet = RootMachineObjID 
		FROM dbo.Object (NOLOCK) 
		WHERE ObjID = @objid
	RETURN @nRet
END


GO


