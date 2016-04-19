IF OBJECT_ID ( 'dbo.GetNTMSVersID', 'FN' ) IS NOT NULL
DROP FUNCTION [dbo].[GetNTMSVersID]
GO


CREATE FUNCTION [dbo].[GetNTMSVersID]()
RETURNS INT
WITH ENCRYPTION
AS
BEGIN

	DECLARE @versid INT
	SELECT @versid = MAX(VersID)  
		FROM dbo.MCVersLang A (NOLOCK),
		(SELECT ObjID
			FROM dbo.Object  (NOLOCK)
			WHERE TypeID = 2
			AND (Status & 0x08000022 = 0x2  		
				OR Status & 0x08000022 = 0x20)) B	
		WHERE A.MCMachineObjID = B.ObjID
	IF (@versid IS NULL)
		SELECT @versid = MAX(VersID) 
			FROM dbo.MCVersLang A (NOLOCK),
			(SELECT ObjID
				FROM dbo.Object  (NOLOCK)
				WHERE TypeID = 2) B
			WHERE A.MCMachineObjID = B.ObjID
	RETURN (@versid)
END


GO


