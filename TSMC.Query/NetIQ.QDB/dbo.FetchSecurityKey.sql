IF OBJECT_ID ( 'dbo.FetchSecurityKey', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchSecurityKey]
GO


CREATE PROCEDURE [dbo].[FetchSecurityKey] @isUnix int, @repositoryKey varchar(255) output, @blobid int output, @blobsize int output
WITH ENCRYPTION
AS

SET @blobid = NULL
SET @repositoryKey = NULL
DECLARE @rowcount int, @error int
DECLARE @pidx int, @stime int

DECLARE @rc int, @SectionName varchar(255)


exec master..nqp_sp_try 'FetchSecurityKey', @pidx output, @stime output

IF (@isUnix = 0)
	SET @SectionName = 'WINDOWSSECCOM'
ELSE
	SET @SectionName = 'UNIXSECCOM'

EXEC @rc = dbo.ifSQLadmin 
IF (@@ERROR<>0) OR (@rc<>1)
BEGIN
	RAISERROR('FetchSecurityKey: permission denied for %s', 18, -1, @SectionName) 
	exec master..nqp_sp_error @pidx
	RETURN -1
END

SELECT	@blobid = ISNULL(CAST(Value as int), -1)
	FROM dbo.Preference 
	WHERE SectionName = @SectionName
	AND KeyName = 'BSR'
SELECT @rowcount = @@ROWCOUNT, @error = @@ERROR
IF (@error <> 0) OR (@rowcount <> 1) OR (@blobid = -1)  
BEGIN
	RAISERROR('FetchSecurityKey: failed to retrieve blobid for %s', 18, -1, @SectionName) 
	exec master..nqp_sp_error @pidx
	RETURN -1
END
SELECT	@repositoryKey = ISNULL(Value, '')
	FROM dbo.Preference 
	WHERE SectionName = @SectionName
	AND KeyName = 'PSR'
SELECT @rowcount = @@ROWCOUNT, @error = @@ERROR
IF (@error <> 0) OR (@rowcount <> 1) 
BEGIN
	RAISERROR('FetchSecurityKey: failed to retrieve psr for %s', 18, -1, @SectionName) 
	exec master..nqp_sp_error @pidx
	RETURN -1
END
SELECT 	@blobsize = DATALENGTH (image)
	FROM dbo.blob
	WHERE blobid = @blobid
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('FetchSecurityKey: failed to retrieve size for %s', 18, -1, @SectionName) 
	exec master..nqp_sp_error @pidx
	RETURN -1
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


