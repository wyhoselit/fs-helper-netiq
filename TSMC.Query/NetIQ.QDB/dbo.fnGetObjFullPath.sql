IF OBJECT_ID ( 'dbo.fnGetObjFullPath', 'FN' ) IS NOT NULL
DROP FUNCTION [dbo].[fnGetObjFullPath]
GO


CREATE FUNCTION [dbo].[fnGetObjFullPath] (@objid int, @flag int =0)
RETURNS VARCHAR (4000)
WITH ENCRYPTION
AS
BEGIN
	DECLARE @result varchar(4000)
	DECLARE @rootserverobjid int
	SELECT @rootserverobjid = RootSrvObjID FROM dbo.Object(NOLOCK) WHERE ObjID = @objid

	IF (@rootserverobjid = @objid)
	BEGIN
		IF (@flag =1)
			SELECT @result = CAST(@objid AS VARCHAR)		
		ELSE
			SELECT @result = dbo.fnGetObjNameFromID(@objid) + ':' + CAST(@objid AS VARCHAR)
		RETURN @result
	END
	IF (@flag =1)
		SELECT @result = dbo.fnGetFullPathTo(@objid, @rootserverobjid, @flag)
	ELSE
		SELECT @result = dbo.fnGetFullPathTo(@objid, @rootserverobjid, @flag) + ':' + CAST(@objid AS VARCHAR)
	
	RETURN @result 
END


GO


