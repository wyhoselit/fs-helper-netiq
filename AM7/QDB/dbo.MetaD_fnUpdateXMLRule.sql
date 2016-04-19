IF OBJECT_ID ( 'dbo.MetaD_fnUpdateXMLRule', 'FN' ) IS NOT NULL
DROP FUNCTION [dbo].[MetaD_fnUpdateXMLRule]
GO


CREATE FUNCTION [dbo].[MetaD_fnUpdateXMLRule](@oldrule varchar(4000),
			@oldname varchar(40),@newname varchar(40))
RETURNS varchar(4000)
WITH ENCRYPTION
AS
BEGIN
DECLARE @newrule varchar(4000)
DECLARE @searchstr varchar(200),@newstr varchar(200)
DECLARE @nidx int,@nidx2 int,@lenold int,@lenoldrule int

SELECT @searchstr = '<Condition Type="CONDITION_CUSTOM_PROPERTY" ObjType="" Name="' + @oldname + '"'
SELECT @lenold = LEN(@searchstr)
SELECT @lenoldrule = LEN(@oldrule)
SELECT @newstr = '<Condition Type="CONDITION_CUSTOM_PROPERTY" ObjType="" Name="' + @newname + '"'
SELECT @newrule = ''

SELECT @nidx = 0
SELECT @nidx2 = 0
SELECT @nidx = CHARINDEX(@searchstr,@oldrule,@nidx)
WHILE (@nidx > 0)
BEGIN
	SELECT @newrule = @newrule + SUBSTRING(@oldrule,@nidx2,@nidx - @nidx2)
	SELECT @newrule = @newrule + @newstr 
	SELECT @nidx2 = @nidx + @lenold
	SELECT @nidx = CHARINDEX(@searchstr,@oldrule,@nidx + 1)
END
SELECT @newrule = @newrule + SUBSTRING(@oldrule,@nidx2,@lenoldrule - @nidx2 + 1)
RETURN @newrule
END


GO


