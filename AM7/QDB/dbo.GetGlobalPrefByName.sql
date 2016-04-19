IF OBJECT_ID ( 'dbo.GetGlobalPrefByName', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetGlobalPrefByName]
GO








CREATE PROCEDURE [dbo].[GetGlobalPrefByName]
	@name varchar(255),
	@val int output,
        @BatchMode int = 0
WITH ENCRYPTION
AS
SELECT @val = val FROM dbo.GlobalPref WHERE name=@name
IF (@@ERROR <> 0 OR @@ROWCOUNT <> 1)
BEGIN
	IF (@name = 'NQ_DEBUG')
	BEGIN
		SELECT @val = 0
		RETURN 0
	END
	IF (@BatchMode = 0)
		RAISERROR('GetGlobalPrefByName: failed to get GlobalPref value for %s',18,-1,@name)
	RETURN -1
END
RETURN 0


GO


