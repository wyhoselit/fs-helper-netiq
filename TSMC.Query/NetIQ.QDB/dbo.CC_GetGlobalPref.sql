IF OBJECT_ID ( 'dbo.CC_GetGlobalPref', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_GetGlobalPref]
GO


CREATE PROCEDURE [dbo].[CC_GetGlobalPref]
	@id int,
	@val int output
WITH ENCRYPTION
AS
SELECT @val = ValueInt FROM dbo.CC_Parameter WHERE ParamID = @id
IF (@@ERROR <> 0 OR @@ROWCOUNT <> 1)
BEGIN
	RAISERROR('CC_GetGlobalPref: failed to get for ParamID %d.',18,-1,@id)
	RETURN -1
END
RETURN 0


GO


