IF OBJECT_ID ( 'dbo.MetaD_DeleteMProperty', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[MetaD_DeleteMProperty]
GO


CREATE PROCEDURE dbo.MetaD_DeleteMProperty @propid uniqueidentifier,@force int = 0,@no_msg int = 0
WITH ENCRYPTION
AS
BEGIN
	DECLARE @stime int, @pidx int
	DECLARE @status int,@ncheck int

	SET NOCOUNT ON
	EXEC master..nqp_sp_try 'MetaD_DeleteMProperty', @pidx output, @stime output

	IF (@propid IS NULL)
	BEGIN
		IF (@no_msg = 0)
		BEGIN
			RAISERROR('MetaD_DeleteMProperty: Property id is null', 18, -1)
		END
		EXEC master..nqp_sp_error @pidx
		RETURN -1
	END
		
	BEGIN TRANSACTION
	IF (EXISTS(SELECT 1 FROM dbo.MProperty WITH (updlock,rowlock) WHERE PropID = @propid))
	BEGIN
		SELECT @status = dbo.MetaD_fnGetMPropertyStatus(@propid)
		IF ((@status IS NULL) AND (@force = 0))
		BEGIN
			ROLLBACK TRANSACTION
			IF (@no_msg = 0)
			BEGIN
				RAISERROR('MetaD_DeleteMProperty: Unable to get status for the property',18,-1)
			END
			EXEC master..nqp_sp_error @pidx
			RETURN -3
		END
		ELSE
		BEGIN
			IF (@force = 0)
			BEGIN
				SELECT @ncheck = dbo.MetaD_fnIsSystemMProperty(@status)
				IF (@ncheck = 1)
				BEGIN
					ROLLBACK TRANSACTION
					IF (@no_msg = 0)
					BEGIN
						RAISERROR('MetaD_DeleteMProperty: Cannot delete system property',18,-1)
					END
					EXEC master..nqp_sp_error @pidx
					RETURN -4
				END
			END
		END
		DELETE dbo.MProperty WHERE PropID = @propid
		IF (@@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION
			IF (@no_msg = 0)
			BEGIN
				RAISERROR('MetaD_DeleteMProperty: Failed to delete property', 18, -1)
			END
			EXEC master..nqp_sp_error @pidx
			RETURN -5
		END
		COMMIT TRANSACTION
	END
	ELSE
	BEGIN
		ROLLBACK TRANSACTION
		IF (@no_msg = 0)
		BEGIN
			RAISERROR('MetaD_DeleteMProperty: Property does not exist', 18, -1)
		END
		EXEC master..nqp_sp_error @pidx
		RETURN -2
	END	
	exec master..nqp_sp_done @pidx
	RETURN 0
END


GO


