IF OBJECT_ID ( 'dbo.MetaD_ChangeMPropertyValidation', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[MetaD_ChangeMPropertyValidation]
GO

CREATE PROCEDURE dbo.MetaD_ChangeMPropertyValidation @propid uniqueidentifier,
			@newvalidation nvarchar(2500),@no_msg int =0
WITH ENCRYPTION
AS
BEGIN
DECLARE @stime int, @pidx int,@btran int

SET NOCOUNT ON
EXEC master..nqp_sp_try 'MetaD_ChangeMPropertyValidation', @pidx output, @stime output

IF (@@TRANCOUNT = 0)
BEGIN
	BEGIN TRANSACTION 
	SELECT @btran = 1
END
ELSE
	SELECT @btran = 0
IF (EXISTS(SELECT 1 FROM dbo.MProperty WITH (rowlock,updlock) WHERE PropID = @propid))
BEGIN
	UPDATE dbo.MProperty SET PropValidation = @newvalidation WHERE PropID = @propid
	IF (@@ERROR <> 0)
	BEGIN
		IF (@btran > 0)
			ROLLBACK TRANSACTION
		IF (@no_msg = 0)
		BEGIN
			RAISERROR('MetaD_ChangeMPropertyValidation: Failed to update property', 18, -1)
		END
		EXEC master..nqp_sp_error @pidx
		RETURN -1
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
		RAISERROR('MetaD_ChangeMPropertyValidation: Property not found',18, -1)
	END
	EXEC master..nqp_sp_error @pidx
	RETURN -2
END
exec master..nqp_sp_done @pidx
RETURN 0
END


GO


