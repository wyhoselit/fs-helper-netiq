IF OBJECT_ID ( 'dbo.resetPropsReserved', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[resetPropsReserved]
GO




CREATE Procedure [dbo].[resetPropsReserved]
	@propid int
WITH ENCRYPTION
AS
UPDATE dbo.Props
	SET	ReservedInteger1 = NULL,
		ReservedInteger2 = NULL
	WHERE PropID = @propid
IF (@@ERROR <> 0)
BEGIN
	RETURN -1
END
RETURN 0


GO


