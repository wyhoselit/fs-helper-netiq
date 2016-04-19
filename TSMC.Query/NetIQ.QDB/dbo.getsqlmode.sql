IF OBJECT_ID ( 'dbo.getsqlmode', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[getsqlmode]
GO


CREATE PROCEDURE [dbo].[getsqlmode]
	@mode varchar(128) output
WITH ENCRYPTION
AS
CREATE TABLE #login (name varchar(128), config_value varchar(128)) 
INSERT INTO #login EXEC master..xp_loginconfig 'login mode'
SELECT @mode = LOWER(config_value) FROM #login
IF (@mode = 'windows nt authentication')	
  SELECT @mode = 'integrated'


GO


