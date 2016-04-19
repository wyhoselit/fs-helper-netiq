IF OBJECT_ID ( 'dbo.KSNameString', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[KSNameString]
GO


CREATE PROCEDURE [dbo].[KSNameString]
	@uniqid int,
	@name varchar(255) output
WITH ENCRYPTION
AS


SELECT @name='('+CONVERT(varchar,@uniqid)+',%'


GO


