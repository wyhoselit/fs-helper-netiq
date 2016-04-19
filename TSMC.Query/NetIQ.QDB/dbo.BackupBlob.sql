IF OBJECT_ID ( 'dbo.BackupBlob', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[BackupBlob]
GO


CREATE PROCEDURE [dbo].[BackupBlob]
WITH ENCRYPTION
AS

BEGIN 
-- Check for existing backup table
IF EXISTS (SELECT * FROM dbo.sysobjects WHERE id = OBJECT_ID(N'[dbo].[blobBACKUP]') AND OBJECTPROPERTY(id, N'IsUserTable') = 1)
	DROP TABLE dbo.blobBACKUP
-- Create new backup table
SELECT * INTO blobBACKUP FROM dbo.blob

END


GO


