IF OBJECT_ID ( 'dbo.buildversion', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[buildversion]
GO


CREATE PROCEDURE [dbo].[buildversion]
	@buildid varchar(20),
	@sourceid int,
	@string varchar(255) output
WITH ENCRYPTION
AS
SELECT @string = '
Const AppManID = "'+@buildid+'"
Const KSVerID = "'+LTRIM(STR((@sourceid&0xFFFF0000)/65536))+'.'+LTRIM(STR(@sourceid&0x0000FFFF))+'"
'


GO


