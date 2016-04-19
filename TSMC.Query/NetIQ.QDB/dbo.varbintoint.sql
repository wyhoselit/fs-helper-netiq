IF OBJECT_ID ( 'dbo.varbintoint', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[varbintoint]
GO


CREATE PROCEDURE [dbo].[varbintoint]
	@varin varbinary(4),
	@varout int output
WITH ENCRYPTION
AS
DECLARE @tmp varbinary(4)

SELECT @tmp = SUBSTRING(@varin,4,1)+SUBSTRING(@varin,3,1)+SUBSTRING(@varin,2,1)+SUBSTRING(@varin,1,1)
SELECT @varout = CONVERT(int,@tmp)


GO


