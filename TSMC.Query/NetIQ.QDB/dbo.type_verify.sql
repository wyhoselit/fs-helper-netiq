IF OBJECT_ID ( 'dbo.type_verify', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[type_verify]
GO


CREATE PROCEDURE [dbo].[type_verify]
	@filename varchar(255)
WITH ENCRYPTION
AS
LOAD HEADERONLY FROM DISK=@filename


GO


