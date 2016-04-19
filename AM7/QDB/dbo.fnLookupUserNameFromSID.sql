IF OBJECT_ID ( 'dbo.fnLookupUserNameFromSID', 'FN' ) IS NOT NULL
DROP FUNCTION [dbo].[fnLookupUserNameFromSID]
GO


CREATE FUNCTION [dbo].[fnLookupUserNameFromSID] (@sid varbinary(85))
RETURNS varchar(255)
WITH ENCRYPTION
AS
BEGIN
	DECLARE @username varchar(255)
	SET @username = NULL
	SELECT @username = SName FROM dbo.SUserLookup WHERE SID = @sid
	IF (@username IS NULL) 
		SET @username = SUSER_SNAME(@sid)
	RETURN @username
END


GO


