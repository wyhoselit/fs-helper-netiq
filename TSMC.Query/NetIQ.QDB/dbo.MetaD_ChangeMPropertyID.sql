IF OBJECT_ID ( 'dbo.MetaD_ChangeMPropertyID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[MetaD_ChangeMPropertyID]
GO


CREATE PROCEDURE [dbo].[MetaD_ChangeMPropertyID] @oldid uniqueidentifier , @newid uniqueidentifier = null,@no_msg int = 0
WITH ENCRYPTION
AS
BEGIN
DECLARE @stime int, @pidx int,@btran int
DECLARE @computenewid uniqueidentifier
DECLARE @idstr varchar(40)

SET NOCOUNT ON
	EXEC master..nqp_sp_try 'MetaD_ChangeMPropertyID', @pidx output, @stime output

	IF (@newid IS NULL) 
		SET @computenewid = NEWID() 
	ELSE
		SET @computenewid = @newid
	IF (EXISTS(SELECT 1 FROM dbo.MProperty WHERE PropID = @newid))
	BEGIN
		IF (@no_msg = 0)
		BEGIN
			SET @idstr = CONVERT(varchar(40),@newid)
			RAISERROR('MetaD_ChangeMPropertyID: Property with that id already exists %s', 18, -1, @idstr)
		END
		EXEC master..nqp_sp_error @pidx
		RETURN -1
	END
	IF (@@TRANCOUNT = 0)
	BEGIN
		BEGIN TRANSACTION 
		SELECT @btran = 1
	END
	ELSE
		SELECT @btran = 0
	IF (EXISTS(SELECT 1 FROM dbo.MProperty WITH (updlock,rowlock) WHERE PropID = @oldid))
	BEGIN
		UPDATE dbo.MProperty SET PropID = @computenewid WHERE PropID = @oldid 
		IF (@@ERROR <> 0)
		BEGIN
			IF (@btran > 0)
				ROLLBACK TRANSACTION
			IF (@no_msg = 0)
			BEGIN
				SET @idstr = CONVERT(varchar(40),@computenewid)
				RAISERROR('MetaD_ChangeMPropertyID: update failed with new id %s', 18, -1,@idstr)
			END
			EXEC master..nqp_sp_error @pidx
			RETURN -2
		END
		IF (@btran > 0)
			COMMIT TRANSACTION 
	END
	ELSE
	BEGIN
		IF (@btran > 0)
			ROLLBACK TRANSACTION
		IF (@no_msg = 0)
		BEGIN
			SET @idstr = CONVERT(varchar(40),@oldid)
			RAISERROR('MetaD_ChangeMPropertyID: old property does not exist id %s ', 18, -1,@idstr)
		END
		EXEC master..nqp_sp_error @pidx
		RETURN -3
	END
	exec master..nqp_sp_done @pidx
	RETURN 0
END


GO


