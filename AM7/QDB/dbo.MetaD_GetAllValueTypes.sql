IF OBJECT_ID ( 'dbo.MetaD_GetAllValueTypes', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[MetaD_GetAllValueTypes]
GO


CREATE PROCEDURE [dbo].[MetaD_GetAllValueTypes]
WITH ENCRYPTION
AS
BEGIN
SET NOCOUNT ON
SELECT PropValueType AS 'ID' , PropValueName As 'Name' FROM dbo.MPropertyValueType(nolock)
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('MetaD_GetAllValueTypes: Failed to get value types',18,-1)
	RETURN -1
END
RETURN 0
END


GO


