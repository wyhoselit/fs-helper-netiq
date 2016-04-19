IF OBJECT_ID ( 'dbo.fnCeilingDateTime', 'FN' ) IS NOT NULL
DROP FUNCTION [dbo].[fnCeilingDateTime]
GO


CREATE FUNCTION [dbo].[fnCeilingDateTime] (
	@starttime datetime,  
	@time datetime, 
	@aggtype varchar(10), 
	@agginterval int
)
RETURNS 
DATETIME 
WITH ENCRYPTION
AS
BEGIN
	DECLARE @tmp int
	IF (@agginterval < 1)
		SET @agginterval = 1
	IF UPPER(@aggtype) = 'MINUTE'
	BEGIN
		SET @starttime = dbo.fnRoundSQLTime (@starttime, 'MINUTE')
		SET @time = dbo.fnRoundSQLTime (@time, 'MINUTE')
		SET @tmp = DATEDIFF(MINUTE, @starttime, @time)
		RETURN
			DATEADD(MINUTE, FLOOR(@tmp/@agginterval)*@agginterval, @starttime) 
	RETURN @starttime
	END
	IF UPPER(@aggtype) = 'HOUR'
	BEGIN
		SET @starttime = dbo.fnRoundSQLTime (@starttime, 'HOUR')
		SET @time = dbo.fnRoundSQLTime (@time, 'HOUR')
		SET @tmp = DATEDIFF(HOUR, @starttime, @time)
		RETURN
			DATEADD(HOUR, FLOOR(@tmp/@agginterval)*@agginterval, @starttime) 
	END
	IF UPPER(@aggtype) = 'DAY'  
	BEGIN
		SET @starttime = dbo.fnRoundSQLTime (@starttime, 'DAY')
		SET @time = dbo.fnRoundSQLTime (@time, 'DAY')
		SET @tmp = DATEDIFF(DAY, @starttime, @time)
		RETURN
			DATEADD(DAY, FLOOR(@tmp/@agginterval)*@agginterval, @starttime) 
	END
	RETURN dbo.fnCeilingDateTime (@starttime, @time, 'HOUR', 1)
	
END


GO


