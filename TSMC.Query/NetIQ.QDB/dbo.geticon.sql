IF OBJECT_ID ( 'dbo.geticon', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[geticon]
GO


CREATE PROCEDURE [dbo].[geticon]
	@iconid int,
	@name varchar(128) output,
	@description varchar(255) output,
	@format int output,
	@platform int output,
	@image_size int output
WITH ENCRYPTION
AS
SELECT @name=name,@description=description,@format=format,@platform=platform,@image_size=DATALENGTH(image)
  FROM dbo.icon
  WHERE iconid=@iconid
IF (@@ROWCOUNT<>1 OR @@ERROR<>0)
BEGIN
  RAISERROR('geticon: invalid iconid %d',18,-1,@iconid)
  RETURN -1
END
RETURN 0


GO


