IF OBJECT_ID ( 'dbo.CC_SetGlobalPref', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_SetGlobalPref]
GO


CREATE PROCEDURE [dbo].[CC_SetGlobalPref]
	@id int,
	@name nvarchar(40),
	@val int
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @isAdmin int
SET @isAdmin = 0
EXEC @isAdmin = dbo.ifadmin
IF (@isAdmin <> 1)
BEGIN
	RAISERROR('CC_SetGlobalPref: You need to be an admin.',18,-1)
	RETURN -1
END


IF EXISTS (SELECT 1 FROM dbo.CC_Parameter WHERE ParamID = @id)
BEGIN
	UPDATE dbo.CC_Parameter
		  SET	ValueInt = @val,
			ParamName = @name
		  WHERE ParamID = @id
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('CC_SetGlobalPref: failed to update for ParamID(%d) ParamName(%s).',18,-1,@id, @name)
		RETURN -1
	END
END
ELSE
BEGIN
	INSERT INTO dbo.CC_Parameter (ParamID, ParamName, ValueInt)
		  VALUES(@id, @name, @val)
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('CC_SetGlobalPref: failed to INSERT for ParamID(%d) ParamName(%s).',18,-1,@id, @name)
		RETURN -1
	END
END

RETURN 0


GO


