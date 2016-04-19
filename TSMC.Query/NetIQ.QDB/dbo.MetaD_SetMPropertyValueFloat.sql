IF OBJECT_ID ( 'dbo.MetaD_SetMPropertyValueFloat', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[MetaD_SetMPropertyValueFloat]
GO


CREATE PROCEDURE [dbo].[MetaD_SetMPropertyValueFloat] @propid uniqueidentifier,
			@entityid int,@propvalue float = null,@sync int = 1
WITH ENCRYPTION
AS
BEGIN
DECLARE @pidx int,@stime int
SET NOCOUNT ON
EXEC master..nqp_sp_try 'MetaD_SetMPropertyValueFloat', @pidx output, @stime output

IF (@propid IS NULL)
BEGIN
	EXEC master..nqp_sp_error @pidx
	RAISERROR('MetaD_SetMPropertyValueFloat: Property ID is null', 18, -1)
	RETURN -1
END

BEGIN TRANSACTION
IF EXISTS(SELECT 1 FROM dbo.MPropertyValueFloat WITH (updlock,rowlock) WHERE PropID = @propid 
		AND PropEntityID = @entityid)
BEGIN
	IF (@propvalue IS NULL)
	BEGIN
		UPDATE dbo.MPropertyValueFloat SET Status = Status | 
		dbo.MetaD_fnGetMPropertyValueStatusFromName(N'PROPVALUE_STATUS_DELETED'),
		ValueSynced = @sync,
		ModTime = GETUTCDATE()
		WHERE PropID = @propid AND PropEntityID = @entityid
		IF (@@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION
			EXEC master..nqp_sp_error @pidx
			RAISERROR('MetaD_SetMPropertyValueFloat: Failed to delete property value for property ', 18, -1, @entityid)
			RETURN -2
		END
		COMMIT TRANSACTION
	END
	ELSE
	BEGIN
		UPDATE dbo.MPropertyValueFloat SET PropValue = @propvalue,
		Status = CASE Status & dbo.MetaD_fnGetMPropertyValueStatusFromName(N'PROPVALUE_STATUS_DELETED')
		WHEN dbo.MetaD_fnGetMPropertyValueStatusFromName(N'PROPVALUE_STATUS_DELETED') 
			THEN Status ^ dbo.MetaD_fnGetMPropertyValueStatusFromName(N'PROPVALUE_STATUS_DELETED')
			ELSE Status
			END,
		ValueSynced = @sync,
		ModTime = GETUTCDATE()
		IF (@@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION
			EXEC master..nqp_sp_error @pidx
			RAISERROR('MetaD_SetMPropertyValueFloat: Failed to update property value for property', 18, -1)
			RETURN -3
		END
		COMMIT TRANSACTION
	END
END
ELSE
BEGIN
	IF (@propvalue IS NOT NULL)
	BEGIN
		INSERT INTO dbo.MPropertyValueFloat (PropID,PropEntityID,PropValue,Status,ValueSynced,ModTime) 
			values (@propid,@entityid,@propvalue,0,@sync,GETUTCDATE())
		IF (@@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION
			EXEC master..nqp_sp_error @pidx
			RAISERROR('MetaD_SetMPropertyValueFloat: Failed to insert property value for property', 18, -1)
			RETURN -4
		END
	END
	COMMIT TRANSACTION
END
EXEC master..nqp_sp_done @pidx
RETURN 0
END



GO


