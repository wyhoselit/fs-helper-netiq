IF OBJECT_ID ( 'dbo.fn_AgentDateTime2DateTime', 'FN' ) IS NOT NULL
DROP FUNCTION [dbo].[fn_AgentDateTime2DateTime]
GO


CREATE FUNCTION [dbo].[fn_AgentDateTime2DateTime] (@agentdate INT, @agenttime INT)
RETURNS DATETIME
WITH ENCRYPTION
AS
BEGIN
    DECLARE @date DATETIME,
            @year INT,
            @month INT,
            @day INT,
            @hour INT,
            @min INT,
            @sec INT,
            @datestr NVARCHAR(40)

    SELECT @year = (@agentdate / 10000)
    SELECT @month = (@agentdate - (@year * 10000)) / 100
    SELECT @day = (@agentdate - (@year * 10000) - (@month * 100))
    SELECT @hour = (@agenttime / 10000)
    SELECT @min = (@agenttime - (@hour * 10000)) / 100
    SELECT @sec = (@agenttime - (@hour * 10000) - (@min * 100))

    IF (@hour > 9)
    BEGIN
	    SELECT @datestr =	CONVERT(NVARCHAR(4), @year) + N'-' + 
				CONVERT(NVARCHAR(2), @month) + N'-' + 
				CONVERT(NVARCHAR(4), @day) + N' ' +
				REPLACE(convert(NCHAR(2), @hour) + N':' + 
				CONVERT(NCHAR(2), @min) + N':' + 
				CONVERT(NCHAR(2), @sec), ' ', '')
    END
    ELSE
    BEGIN
	    SELECT @datestr =	CONVERT(NVARCHAR(4), @year) + N'-' + 
				CONVERT(NVARCHAR(2), @month) + N'-' + 
				CONVERT(NVARCHAR(4), @day) + N' ' +
				REPLACE(convert(NCHAR(1), @hour) + N':' + 
				CONVERT(NCHAR(2), @min) + N':' + 
				CONVERT(NCHAR(2), @sec), ' ', '')
    END	
    SELECT @date = CONVERT(DATETIME, @datestr)
    RETURN @date
END


GO


