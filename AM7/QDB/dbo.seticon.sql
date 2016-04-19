IF OBJECT_ID ( 'dbo.seticon', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[seticon]
GO


CREATE PROCEDURE [dbo].[seticon]
	@iconid int output,
	@name varchar(128),
	@description varchar(255),
	@format int,
	@platform int,
	@image image
WITH ENCRYPTION
AS
DECLARE @l_iconid int
SELECT @l_iconid=iconid FROM dbo.icon WHERE name=@name AND iconid = @iconid
IF (@@ROWCOUNT=1)
BEGIN
  UPDATE dbo.icon
    SET	description=@description,
	format=@format,
	platform=@platform,
	image=@image
    WHERE iconid=@iconid
  IF (@@ERROR<>0)
  BEGIN
    RAISERROR('seticon: failed to update icon %s',18,-1,@name)
    RETURN -1
  END
END
ELSE
BEGIN
  IF (@iconid <> 0) 
    BEGIN
        SET IDENTITY_INSERT dbo.icon ON
        INSERT dbo.icon (iconid,name,description,format,platform,image) VALUES (@iconid, @name,@description,@format,@platform,@image)
        IF (@@ROWCOUNT<>1 OR @@ERROR<>0)
          BEGIN
              SET IDENTITY_INSERT dbo.icon OFF
              RAISERROR('seticon: failed to insert icon %s',18,-1,@name)
              RETURN -1
          END
          
          SET IDENTITY_INSERT dbo.icon OFF
    END
  ELSE
    BEGIN
        INSERT dbo.icon (name,description,format,platform,image) VALUES (@name,@description,@format,@platform,@image)
        IF (@@ROWCOUNT<>1 OR @@ERROR<>0)
          BEGIN
              RAISERROR('seticon: failed to insert icon %s',18,-1,@name)
              RETURN -1
          END
        SELECT @iconid = @@IDENTITY
    END
END
RETURN 0


GO


