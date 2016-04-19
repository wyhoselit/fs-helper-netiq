IF OBJECT_ID ( 'dbo.REfGetFact', 'FN' ) IS NOT NULL
DROP FUNCTION [dbo].[REfGetFact]
GO


CREATE FUNCTION dbo.[REfGetFact] 
(@idRule        uniqueidentifier,
 @idExpression  int,
 @idMachine     int)
RETURNS BIT
WITH ENCRYPTION
AS
BEGIN

RETURN CASE WHEN EXISTS (SELECT idMachine FROM dbo.REMachineFacts WITH (NOLOCK)
            WHERE @idRule=idRule AND @idExpression=idExpression AND @idMachine=idMachine)
	THEN 1
	ELSE 0 END

END


GO


