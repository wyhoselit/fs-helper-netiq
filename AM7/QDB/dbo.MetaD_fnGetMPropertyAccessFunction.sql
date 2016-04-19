IF OBJECT_ID ( 'dbo.MetaD_fnGetMPropertyAccessFunction', 'FN' ) IS NOT NULL
DROP FUNCTION [dbo].[MetaD_fnGetMPropertyAccessFunction]
GO


CREATE FUNCTION [dbo].[MetaD_fnGetMPropertyAccessFunction](@name nvarchar(40),@entitytype nvarchar(100))
RETURNS nvarchar(200)
WITH ENCRYPTION
AS
BEGIN
DECLARE @sRet	nvarchar(200)
DECLARE @sConst nvarchar(100)
DECLARE @sGID	nvarchar(10)
DECLARE @sParam nvarchar(50)
DECLARE @propid uniqueidentifier
DECLARE @status int
DECLARE @propvaluetype int

SET @sConst = N'dbo.MetaD_fnAllMPropertyValue'
SET @sGID = N''
SET @sRet = N''

SELECT @propid = PropID,@status = Status,@propvaluetype = PropValueType FROM dbo.MProperty(nolock) 
		WHERE PropUName = UPPER(@name) AND PropEntityType = dbo.MetaD_fnGetEntityID(@entitytype)
IF (@@ERROR <> 0 OR (@propid IS NULL))
BEGIN
	RETURN NULL
END	

SET @sParam = N'(''' + CONVERT(nvarchar(40),@propid) + N''')'

IF (dbo.MetaD_fnIsGUIDEntityID(@status) = 1)
BEGIN
	SET @sGID = N'GID'
END

IF (dbo.MetaD_fnGetIntegerValuetypeID() = @propvaluetype)
BEGIN
	SET @sRet = @sConst + N'Int' + @sGID + @sParam
END
ELSE IF (dbo.MetaD_fnGetStringValuetypeID() = @propvaluetype)
BEGIN
	SET @sRet = @sConst + N'String' + @sGID + @sParam
END
ELSE IF (dbo.MetaD_fnGetFloatValuetypeID() = @propvaluetype)
BEGIN
	SET @sRet = @sConst + N'Float' + @sGID + @sParam
END
ELSE IF (dbo.MetaD_fnGetDatetimeValuetypeID() = @propvaluetype)
BEGIN
	SET @sRet = @sConst + N'Datetime' + @sGID + @sParam
END
ELSE IF (dbo.MetaD_fnGetTextValuetypeID() = @propvaluetype)
BEGIN
	SET @sRet = @sConst + N'Text' + @sGID + @sParam
END
ELSE IF (dbo.MetaD_fnGetBinaryValuetypeID() = @propvaluetype)
BEGIN
	SET @sRet = @sConst + N'Binary' + @sGID + @sParam
END
RETURN @sRet
END


GO


