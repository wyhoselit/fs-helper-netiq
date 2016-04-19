IF OBJECT_ID ( 'dbo.FetchOldSecurityKeyByCheckSum', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchOldSecurityKeyByCheckSum]
GO


CREATE PROCEDURE [dbo].[FetchOldSecurityKeyByCheckSum] @isUnix int, @checksum varchar(255), @repositoryKey varchar(255) output, @blobid int output, @blobsize int output
WITH ENCRYPTION
AS
SET @blobid = NULL
SET @repositoryKey = NULL
DECLARE @rowcount int, @error int
DECLARE @pidx int, @stime int
DECLARE @sectioname varchar(255)

DECLARE @rc int

exec master..nqp_sp_try 'FetchOldSecurityKeyByCheckSum', @pidx output, @stime output

EXEC @rc = dbo.ifSQLadmin 
IF (@@ERROR<>0) OR (@rc<>1)
BEGIN
	RAISERROR('FetchOldSecurityKeyByCheckSum: permission denied', 18, -1) 
	exec master..nqp_sp_error @pidx
	RETURN -1
END
SELECT 	@blobid = ISNULL(blobid, -1), @blobsize = DATALENGTH (image)
	FROM dbo.blob
	WHERE ISNULL(comment,'nullvalue') = @checksum
SELECT @rowcount = @@ROWCOUNT, @error = @@ERROR
IF (@error <> 0) OR (@rowcount < 1) OR (@blobid = -1)  
BEGIN
	RAISERROR('FetchOldSecurityKeyByCheckSum: error or no matching checksum', 18, -1) 
	exec master..nqp_sp_error @pidx
	RETURN -1
END
SELECT  @sectioname = SectionName
	FROM dbo.Preference
	WHERE KeyName = 'BSR'
	AND Value = CAST (@blobid as VARCHAR)
SELECT @rowcount = @@ROWCOUNT, @error = @@ERROR
IF (@error <> 0) OR (@rowcount <> 1) 
BEGIN
	RAISERROR('FetchOldSecurityKeyByCheckSum: no matching sectioname from blobid entry', 18, -1) 
	exec master..nqp_sp_error @pidx
	RETURN -1
END
SELECT	@repositoryKey = ISNULL(Value, '')
	FROM dbo.Preference 
	WHERE SectionName = @sectioname
	AND KeyName = 'PSR'
SELECT @rowcount = @@ROWCOUNT, @error = @@ERROR
IF (@error <> 0) OR (@rowcount <> 1) 
BEGIN
	RAISERROR('FetchOldSecurityKeyByCheckSum: failed to retrieve psr', 18, -1) 
	exec master..nqp_sp_error @pidx
	RETURN -1
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


