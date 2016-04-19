IF OBJECT_ID ( 'dbo.MetaD_fnUpdateSQL', 'FN' ) IS NOT NULL
DROP FUNCTION [dbo].[MetaD_fnUpdateSQL]
GO


CREATE FUNCTION [dbo].[MetaD_fnUpdateSQL](@oldsql varchar(3800),
					@oldname varchar(40),@newname varchar(40))
RETURNS varchar(3800)
WITH ENCRYPTION
AS
BEGIN
DECLARE @newsql varchar(3800),@findstr varchar(100)
DECLARE @custpart varchar(3800),@newcust varchar(3800)
DECLARE @nidx int,@lenold int,@nidx2 int,@repstr varchar(100)

SELECT @nidx2 = 0
SELECT @lenold = LEN(@oldsql)
SELECT @findstr = '.Name = ''' + @oldname + ''''
SELECT @repstr = '.Name = ''' + @newname + ''''
SELECT @nidx = CHARINDEX('-- custom',@oldsql,0)
IF (@nidx > 0)
BEGIN
	SELECT @nidx2 = CHARINDEX('---',@oldsql,@nidx + 1)
	IF (@nidx2 > 0)
	BEGIN
		SELECT @newsql = LEFT(@oldsql,@nidx - 1)
		SELECT @custpart = SUBSTRING(@oldsql,@nidx,@nidx2 - @nidx)
		
		SELECT @newcust = REPLACE(@custpart,@findstr,@repstr)
		SELECT @newsql = @newsql + @newcust + RIGHT(RTRIM(@oldsql), @lenold - @nidx2 + 1)
		RETURN @newsql
	END
END
RETURN @oldsql
END


GO


