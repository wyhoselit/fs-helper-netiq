IF OBJECT_ID ( 'dbo.fnGetObjNameFromID', 'FN' ) IS NOT NULL
DROP FUNCTION [dbo].[fnGetObjNameFromID]
GO




CREATE FUNCTION [dbo].[fnGetObjNameFromID] (@objid int)
RETURNS VARCHAR (128)
WITH ENCRYPTION
AS
BEGIN
	DECLARE @name varchar(128)
	SELECT @name = Name 
		FROM dbo.Object (NOLOCK) 
		WHERE ObjID = @objid
	RETURN @name
END


GO


