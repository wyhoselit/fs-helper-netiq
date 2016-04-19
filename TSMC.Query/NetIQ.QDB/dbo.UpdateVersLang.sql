IF OBJECT_ID ( 'dbo.UpdateVersLang', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateVersLang]
GO


CREATE PROCEDURE [dbo].[UpdateVersLang]
	@name varchar(40), 
	@type int 
WITH ENCRYPTION
AS
select 1


GO


