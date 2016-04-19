IF OBJECT_ID ( 'dbo.ExtractAndAddXMLSchema', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[ExtractAndAddXMLSchema]
GO

CREATE  PROCEDURE [dbo].[ExtractAndAddXMLSchema]
@op int
WITH ENCRYPTION
AS

DECLARE @a int, @b int, @c int, @d int, @e int,@f int
DECLARE @ptr varbinary(16)
select @c = datalength(string),@a=patindex('%</CDEF>%',string)+7, @b=(patindex('%</TABLE>%',string)-patindex('%</CDEF>%',string)-7) from #tmp_CreateData

SET @d = @a + @b -1
SET @e = @c - @d
SET @f = @a - 1
SELECT @ptr = TEXTPTR(string) from #tmp_CreateData

if(@op = 1)
READTEXT #tmp_CreateData.string @ptr 0 @f 

if(@op = 2)
READTEXT #tmp_CreateData.string @ptr @d @e 

if(@op = 3)
READTEXT #tmp_CreateData.string @ptr @f @b 



GO


