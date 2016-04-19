IF OBJECT_ID ( 'dbo.MetaD_GetAllMProperties', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[MetaD_GetAllMProperties]
GO


CREATE PROCEDURE [dbo].[MetaD_GetAllMProperties] @entitytype nvarchar(100) = NULL
WITH ENCRYPTION
AS
BEGIN
SELECT A.PropName AS 'Name', A.PropDesc AS 'Description', 
B.PropEntityName AS 'EntityType', 
C.PropValueName AS 'ValueType', A.Status AS 'Status'
FROM dbo.MProperty AS A WITH (nolock)
	INNER JOIN dbo.MPropertyEntityType AS B WITH (nolock)
		ON A.PropEntityType = B.PropEntityType
	INNER JOIN dbo.MPropertyValueType AS C WITH (nolock)
		ON A.PropValueType = C.PropValueType
WHERE
	((A.Status & dbo.MetaD_fnGetMPropertyStatusFromName('PROP_STATUS_HIDDEN') = 0) AND 
	(A.Status & dbo.MetaD_fnGetMPropertyStatusFromName('PROP_STATUS_SYSTEM') = 0) AND
	(UPPER(B.PropEntityName) = UPPER(ISNULL(@entitytype,B.PropEntityName))))
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('MetaD_GetAllMProperties: Failed to get properties',18,-1)
	RETURN -1
END
RETURN 0
END


GO


