IF OBJECT_ID ( 'dbo.UpdateDynamicView', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateDynamicView]
GO




CREATE PROCEDURE [dbo].[UpdateDynamicView]
	@viewid int = NULL,		
	@rootsrvobjid int = NULL	
WITH ENCRYPTION
AS

RETURN 0


GO


