IF OBJECT_ID ( 'dbo.fnComputeCheckSumNTEXT', 'FN' ) IS NOT NULL
DROP FUNCTION [dbo].[fnComputeCheckSumNTEXT]
GO


CREATE FUNCTION dbo.[fnComputeCheckSumNTEXT] (@buffer NTEXT)
RETURNS int
WITH ENCRYPTION
AS
BEGIN
IF @buffer is null
    RETURN 0
    
DECLARE @tmpBuffer  NVARCHAR(4000)
DECLARE @pos        int
DECLARE @dataLen    int
DECLARE @result     BIGINT
SET @result = 0
SET @pos    = 1
SELECT @dataLen = DATALENGTH(@buffer)


WHILE (@pos < @dataLen)
BEGIN
   SELECT @tmpBuffer=SUBSTRING(@buffer,@pos,4000)
   SELECT @result = @result + BINARY_CHECKSUM(@tmpBuffer)   
   SELECT @pos = @pos + 4000
END 

RETURN CAST ( (@result & 0xfffffff)  as int)
END


GO


