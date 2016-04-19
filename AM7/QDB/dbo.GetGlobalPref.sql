IF OBJECT_ID ( 'dbo.GetGlobalPref', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetGlobalPref]
GO


CREATE PROCEDURE [dbo].[GetGlobalPref]
	@id int,
	@val int output,
        @BatchMode INT = 0
WITH ENCRYPTION
AS
SELECT @val = val FROM dbo.GlobalPref WHERE id = @id
IF (@@ERROR <> 0 OR @@ROWCOUNT <> 1)
BEGIN
	IF (@id = 9999 )
	BEGIN
		SELECT @val = 0
		RETURN 0
	END
	IF (@BatchMode = 0)
		RAISERROR('GetGlobalPref: failed to get id %d',18,-1,@id)
	RETURN -1
END
RETURN 0


GO


