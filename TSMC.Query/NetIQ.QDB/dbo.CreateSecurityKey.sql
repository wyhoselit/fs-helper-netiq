IF OBJECT_ID ( 'dbo.CreateSecurityKey', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateSecurityKey]
GO


CREATE PROCEDURE [dbo].[CreateSecurityKey] @isUnix int, @pwdval varchar(255), @checksum varchar(255), @blobval image
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @blobid int
SET @blobid = NULL
DECLARE @rowcount int, @error int
DECLARE @pidx int, @stime int

DECLARE @rc int
DECLARE @currenttime datetime, @SectionName varchar(255)

exec master..nqp_sp_try 'CreateSecurityKey', @pidx output, @stime output

EXEC @rc = dbo.ifSQLadmin 
IF (@@ERROR<>0) OR (@rc<>1) 
BEGIN
	RAISERROR('CreateSecurityKey: permission denied', 18, -1) 
	exec master..nqp_sp_error @pidx
	RETURN -1
END

IF (@isUnix = 0)
	SET @SectionName = 'WINDOWSSECCOM'
ELSE
	SET @SectionName = 'UNIXSECCOM'

BEGIN TRANSACTION CreateSecurityKey
SAVE TRANSACTION CreateSecurityKey
SET @currenttime = GETDATE()
WHILE EXISTS (SELECT 1 FROM dbo.Preference WHERE SectionName = @SectionName + ': '+CONVERT ( varchar (255), @currenttime, 109 ) )
BEGIN
	WAITFOR DELAY '00:00:01'  
	SET @currenttime = GETDATE()
END

UPDATE  dbo.Preference
	SET SectionName = @SectionName + ': ' + CONVERT ( varchar (255), @currenttime, 109 )
	WHERE SectionName = @SectionName
	AND KeyName IN ('PSR', 'BSR')
IF (@@ERROR<>0)                 
BEGIN
	ROLLBACK TRANSACTION CreateSecurityKey
	COMMIT TRANSACTION CreateSecurityKey
	RAISERROR('CreateSecurityKey: update the old SectionName', 18, -1) 
	exec master..nqp_sp_error @pidx
	RETURN -1
END

INSERT	dbo.blob (comment, image)
	VALUES (@checksum, @blobval)
SELECT @blobid = @@IDENTITY, @error = @@ERROR
IF (@error<>0)
BEGIN
	ROLLBACK TRANSACTION CreateSecurityKey
	COMMIT TRANSACTION CreateSecurityKey
	RAISERROR('CreateSecurityKey: failed to insert item into blob table', 18, -1) 
	exec master..nqp_sp_error @pidx
	RETURN -1
END


INSERT dbo.Preference (MachineName, UserID, SectionName, KeyName, Value)
	VALUES ('*', ISNULL(suser_sid(),0), @SectionName, 'PSR' , @pwdval)
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION CreateSecurityKey
	COMMIT TRANSACTION CreateSecurityKey
	RAISERROR('CreateSecurityKey: failed to insert item into Preference table', 18, -1) 
	exec master..nqp_sp_error @pidx
	RETURN -1
END

INSERT dbo.Preference (MachineName, UserID, SectionName, KeyName, Value)
	VALUES ('*', ISNULL(suser_sid(),0), @SectionName, 'BSR' , @blobid)
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION CreateSecurityKey
	COMMIT TRANSACTION CreateSecurityKey
	RAISERROR('CreateSecurityKey: failed to insert item into Preference table2', 18, -1) 
	exec master..nqp_sp_error @pidx
	RETURN -1
END
COMMIT TRANSACTION CreateSecurityKey
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


