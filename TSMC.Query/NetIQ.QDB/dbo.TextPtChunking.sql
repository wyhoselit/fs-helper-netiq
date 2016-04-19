IF OBJECT_ID ( 'dbo.TextPtChunking', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[TextPtChunking]
GO


CREATE PROCEDURE dbo.TextPtChunking @textpointerid int, @showsql int = 0
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @str nvarchar(4000)
DECLARE @strlen int
DECLARE @i      int
DECLARE @lenToGet int

TRUNCATE TABLE #chunks

SET @i = 1
WHILE (1=1)
BEGIN
    SELECT @str = SUBSTRING(TextField, @i, 4000) FROM dbo.TextPt WHERE TextPointerID = @textpointerid
    SELECT @strlen = LEN(@str)
    
    IF (@strlen = 0 OR @strlen IS NULL)
        BREAK
    ELSE
    BEGIN
        IF (@strlen = 4000)
        BEGIN
            
            
            
            
            
            
            
            
            
            
            SELECT @lenToGet = 4000

            WHILE (SUBSTRING(@str, @lenToGet, 1) <> ' ')
            BEGIN
                SELECT @lenToGet = @lenToGet - 1
            END

            SELECT @str = SUBSTRING(TextField, @i, @lenToGet - 1) FROM dbo.TextPt WHERE TextPointerID = @textpointerid
        END
        ELSE
        BEGIN
            SELECT @lenToGet = 4000
        END

        INSERT INTO #chunks (chunk) VALUES(@str)
        SET @i = @i + @lenToGet
    END
END
IF @showsql = 1
    SELECT * FROM #chunks ORDER BY id

RETURN


GO


