IF OBJECT_ID ( 'dbo.MetaD_UpdateMProperty', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[MetaD_UpdateMProperty]
GO

CREATE PROCEDURE dbo.MetaD_UpdateMProperty @propid uniqueidentifier,
			@newdesc nvarchar(200),@newvalidation nvarchar(2500),@no_msg int = 0
WITH ENCRYPTION
AS
BEGIN
DECLARE @stime int, @pidx int,@pret int
DECLARE @desc nvarchar(200),@val nvarchar(2500)

SET NOCOUNT ON
EXEC master..nqp_sp_try 'MetaD_UpdateMProperty', @pidx output, @stime output
SELECT @pret = 0
SELECT @desc = PropDesc,@val = PropValidation FROM MProperty WHERE PropID = @propid
IF (@desc <> @newdesc)
BEGIN
	EXEC @pret = dbo.MetaD_ChangeMPropertyDescription @propid,@newdesc,@no_msg
	IF (@pret <> 0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		IF (@no_msg = 0)
		BEGIN
			RAISERROR('MetaD_UpdateMProperty: Failed to update description for property', 18, -1)
		END
		return @pret
	END
END
IF (@val <> @newvalidation)
BEGIN
	EXEC @pret = dbo.MetaD_ChangeMPropertyValidation @propid,@newvalidation,@no_msg
	IF (@pret <> 0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		IF (@no_msg = 0)
		BEGIN
			RAISERROR('MetaD_UpdateMProperty: Failed to update validation for property', 18, -1)
		END
		return @pret
	END
END
exec master..nqp_sp_done @pidx
RETURN @pret
END


GO


