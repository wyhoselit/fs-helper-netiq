IF OBJECT_ID ( 'dbo.MetaD_GetAllEntityTypes', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[MetaD_GetAllEntityTypes]
GO


CREATE PROCEDURE [dbo].[MetaD_GetAllEntityTypes]
WITH ENCRYPTION
AS
BEGIN
SET NOCOUNT ON
SELECT PropEntityType AS 'ID' , PropEntityName As 'Name' FROM 
		dbo.MPropertyEntityType(nolock)
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('MetaD_GetAllEntityTypes: Failed to get entity types',18,-1)
	RETURN -1
END
RETURN 0
END


GO


