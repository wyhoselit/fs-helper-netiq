IF OBJECT_ID ( 'dbo.fn_convIpInt', 'FN' ) IS NOT NULL
DROP FUNCTION [dbo].[fn_convIpInt]
GO


CREATE FUNCTION dbo.[fn_convIpInt] (@ipStr VARCHAR(15)) 
RETURNS BIGINT
WITH ENCRYPTION
AS
BEGIN
	DECLARE @tmpStr VARCHAR(15)
	DECLARE @val1 VARCHAR(3), @val2 VARCHAR(3), @val3 VARCHAR(3), @val4 VARCHAR(3)
	DECLARE @ipNum BIGINT
	
	SELECT @tmpStr = @ipStr
	
	SELECT @val1 = RIGHT('000' + SUBSTRING(@tmpStr,1,CHARINDEX('.',@tmpStr)-1),3)
	SELECT @tmpStr = SUBSTRING(@tmpStr,CHARINDEX('.',@tmpStr)+1 ,LEN(@tmpStr)-CHARINDEX('.',@tmpStr))
	
	SELECT @val2 = RIGHT('000' + SUBSTRING(@tmpStr,1,CHARINDEX('.',@tmpStr)-1),3)
	SELECT @tmpStr = SUBSTRING(@tmpStr,CHARINDEX('.',@tmpStr)+1,LEN(@tmpStr)-CHARINDEX('.',@tmpStr))
	
	SELECT @val3 = RIGHT('000' + SUBSTRING(@tmpStr,1,CHARINDEX('.',@tmpStr)-1),3)
	SELECT @tmpStr = SUBSTRING(@tmpStr,CHARINDEX('.',@tmpStr)+1,LEN(@tmpStr)-CHARINDEX('.',@tmpStr))
	
	SELECT @val4 = RIGHT('000' + @tmpStr, 3)
	
	SELECT @ipNum = CONVERT(BIGINT,'1' + @val1 + @val2 + @val3 + @val4) 
	RETURN @ipNum
END


GO


