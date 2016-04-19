IF OBJECT_ID ( 'dbo.fnGetFullPathTo', 'FN' ) IS NOT NULL
DROP FUNCTION [dbo].[fnGetFullPathTo]
GO




CREATE FUNCTION [dbo].[fnGetFullPathTo] (@objid int, @rootserverobjid int, @flag int =0)
RETURNS VARCHAR (4000)
WITH ENCRYPTION
AS
BEGIN
	DECLARE @result varchar(4000)
	IF (@rootserverobjid = @objid)
	BEGIN
		IF (@flag =1)
			RETURN CAST(@objid AS VARCHAR)
		ELSE
			RETURN dbo.fnGetObjNameFromID (@objid)
	END
	
	IF (@flag =1)
		SELECT @result = dbo.fnGetFullPathTo(ParentObjID, @rootserverobjid, @flag) + ':' + CAST(@objid AS VARCHAR)
		FROM dbo.ViewHierarchy (NOLOCK) 
		WHERE ViewID = 0 AND ObjID = @objid
	ELSE
		SELECT @result = dbo.fnGetFullPathTo(ParentObjID, @rootserverobjid, @flag) + ':' + dbo.fnGetObjNameFromID(@objid) 
		FROM dbo.ViewHierarchy (NOLOCK) 
		WHERE ViewID = 0 AND ObjID = @objid

	RETURN @result 
END


GO


