IF OBJECT_ID ( 'dbo.RestoreBlob', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[RestoreBlob]
GO


CREATE PROCEDURE [dbo].[RestoreBlob]
WITH ENCRYPTION
AS
BEGIN 
	-- Restore the blob table
	-- No need to verify the blob table as it's required but we do want to make sure we have our backup
	IF EXISTS (SELECT * FROM dbo.sysobjects WHERE id = object_id(N'[blob]') and OBJECTPROPERTY(id, N'IsUserTable') = 1)
	DROP TABLE dbo.blob
	-- Restore the table
	SELECT * INTO blob FROM dbo.blobBACKUP

END


GO


