IF OBJECT_ID ( 'dbo.updateicon', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[updateicon]
GO


CREATE PROCEDURE [dbo].[updateicon]
	@iconid int,
	@name varchar(128),
	@description varchar(255),
	@format int,
	@platform int,
	@image image
WITH ENCRYPTION
AS
UPDATE dbo.icon
  SET	name=@name,
	description=@description,
	format=@format,
	platform=@platform, 
	image=@image
  WHERE iconid=@iconid
IF (@@ROWCOUNT<>1 OR @@ERROR<>0)
BEGIN
  RAISERROR('updateicon: failed to update iconid %d',18,-1,@iconid)
  RETURN -1
END
RETURN 0


GO


