IF OBJECT_ID ( 'dbo.UpdateSecurityLevel', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateSecurityLevel]
GO


CREATE PROCEDURE [dbo].[UpdateSecurityLevel] @isUnix int, @level int, @rowsdeleted int OUTPUT 
WITH ENCRYPTION 
AS

DECLARE @pidx int, @stime int
DECLARE @blobid int, @error int
DECLARE @orig_seclev varchar(255) 
DECLARE @SectionName varchar(255)

exec master..nqp_sp_try 'UpdateSecurityLevel', @pidx output, @stime output
IF (@isUnix = 0)
	SET @SectionName = 'WINDOWSSECCOM'
ELSE
	SET @SectionName = 'UNIXSECCOM'

SET @rowsdeleted = 0

IF (@level = 2)
BEGIN
	IF NOT EXISTS (SELECT 1 FROM dbo.Preference WHERE SectionName = @SectionName AND KeyName = 'BSR')
	BEGIN
		RAISERROR ( 'UpdateSecurityLevel: need to have a public/private key pair checked in', 18, -1) 
		exec master..nqp_sp_error @pidx
		RETURN -1
	END
END

BEGIN TRANSACTION UpdateSecurityLevel
SAVE TRANSACTION UpdateSecurityLevel

SELECT @orig_seclev = ISNULL(Value, '0')
	FROM dbo.Preference
	WHERE SectionName = @SectionName
	AND KeyName = 'LSR'
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION UpdateSecurityLevel
	COMMIT TRANSACTION UpdateSecurityLevel
	RAISERROR ( 'UpdateSecurityLevel: failed to set orig security level', 18, -1) 
	exec master..nqp_sp_error @pidx
	RETURN -1
END

DELETE 	dbo.Preference 
	WHERE SectionName = @SectionName
	AND KeyName = 'LSR'
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION UpdateSecurityLevel
	COMMIT TRANSACTION UpdateSecurityLevel
	RAISERROR ( 'UpdateSecurityLevel: failed to delete pref entry', 18, -1) 
	exec master..nqp_sp_error @pidx
	RETURN -1
END
IF (@level = 9)
BEGIN
	DELETE dbo.blob
		WHERE blobid IN 
			(SELECT CAST (Value as INT) 
			 FROM dbo.Preference 
			 WHERE SectionName LIKE @SectionName+'%'
			 AND SectionName <> @SectionName
			 AND KeyName = 'BSR'
			)
	SELECT @error = @@ERROR, @rowsdeleted = @@ROWCOUNT
	IF (@error<>0)
	BEGIN
		ROLLBACK TRANSACTION UpdateSecurityLevel
		COMMIT TRANSACTION UpdateSecurityLevel
		RAISERROR ( 'UpdateSecurityLevel: remove historical blobs for key-pairs', 18, -1) 
		exec master..nqp_sp_error @pidx
		RETURN -1
	END

	DELETE dbo.Preference
		WHERE SectionName LIKE @SectionName+'%'
		AND SectionName <> @SectionName
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION UpdateSecurityLevel
		COMMIT TRANSACTION UpdateSecurityLevel
		RAISERROR ( 'UpdateSecurityLevel: remove historical Preferences for key-pairs', 18, -1) 
		exec master..nqp_sp_error @pidx
		RETURN -1
	END

	INSERT 	dbo.Preference (MachineName, UserID, SectionName, KeyName, Value)
		VALUES ('*', SUSER_SID(), @SectionName, 'LSR', @orig_seclev)
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION UpdateSecurityLevel
		COMMIT TRANSACTION UpdateSecurityLevel
		RAISERROR ( 'UpdateSecurityLevel: failed to insert LSR into Preference', 18, -1) 
		exec master..nqp_sp_error @pidx
		RETURN -1
	END

	COMMIT TRANSACTION UpdateSecurityLevel
	exec master..nqp_sp_done @pidx, @stime
	RETURN 0
END
INSERT 	dbo.Preference (MachineName, UserID, SectionName, KeyName, Value)
	VALUES ('*', SUSER_SID(), @SectionName, 'LSR', CAST ( @level AS VARCHAR))
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION UpdateSecurityLevel
	COMMIT TRANSACTION UpdateSecurityLevel
	RAISERROR ( 'UpdateSecurityLevel: failed to insert pref entry', 18, -1) 
	exec master..nqp_sp_error @pidx
	RETURN -1
END
COMMIT TRANSACTION UpdateSecurityLevel
exec master..nqp_sp_done @pidx, @stime

RETURN 0


GO


