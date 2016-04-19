IF OBJECT_ID ( 'dbo.geticonidbyname', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[geticonidbyname]
GO


CREATE PROCEDURE [dbo].[geticonidbyname]
	@name varchar(128),
	@iconid int output
WITH ENCRYPTION
AS
SELECT @iconid=iconid FROM dbo.icon WHERE name=@name
IF (@@ERROR<>0 OR @@ROWCOUNT<>1)
BEGIN
  RAISERROR('geticonidbyname: invalid icon name %s',18,-1,@name)
  RETURN -1
END
RETURN 0


GO


