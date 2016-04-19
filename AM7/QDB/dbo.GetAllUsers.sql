IF OBJECT_ID ( 'dbo.GetAllUsers', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetAllUsers]
GO


CREATE PROCEDURE [dbo].[GetAllUsers]
WITH ENCRYPTION
AS

DECLARE @mode varchar(128), @f int
EXEC dbo.getsqlmode @mode out
SELECT @f = CASE @mode WHEN 'mixed' THEN 2
                       WHEN 'integrated' THEN 1
                       ELSE 0
            END
SELECT UserName, LoginName, Status, SQLMode
	FROM dbo.SUser
	WHERE SQLMode = @f

RETURN 0


GO


