IF OBJECT_ID ( 'dbo.search_pattern', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[search_pattern]
GO


CREATE PROCEDURE [dbo].[search_pattern]
	@instr varchar(255),
	@outstr varchar(255) output
WITH ENCRYPTION
AS

DECLARE @i int, @len int, @c char(1)
SELECT @i=1, @len=DATALENGTH(@instr), @outstr='%'
WHILE (@i <= @len)
BEGIN
  SELECT @c = SUBSTRING(@instr, @i, 1)
  SELECT @i = @i+1, @outstr = CASE @c WHEN ' ' THEN @outstr+' ' WHEN '_' THEN @outstr+'[_]' WHEN '[' THEN @outstr+'[[]' WHEN '%' THEN @outstr+'[%]' ELSE @outstr+@c END
END
SELECT @outstr=@outstr+'%'


GO


