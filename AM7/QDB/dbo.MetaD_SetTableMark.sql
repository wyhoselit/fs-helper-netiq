IF OBJECT_ID ( 'dbo.MetaD_SetTableMark', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[MetaD_SetTableMark]
GO


CREATE  PROCEDURE dbo.MetaD_SetTableMark @tablename nvarchar(100),@mark binary(8)
WITH ENCRYPTION
AS
BEGIN
	DECLARE @pidx int,@stime int
	DECLARE @smsg varchar(100),@btran int
	SET NOCOUNT ON
	
	EXEC master..nqp_sp_try 'MetaD_SetTableMark', @pidx output, @stime output
	IF (@tablename is NULL)
	BEGIN
		RAISERROR('MetaD_SetTableMark: Table name is null',18,-1)
		EXEC master..nqp_sp_error @pidx
		RETURN -1
	END
	IF (@@TRANCOUNT = 0)
	BEGIN
		BEGIN TRANSACTION
		SET @btran = 1
	END
	ELSE
		SET @btran = 0
		
	IF EXISTS(SELECT 1 FROM dbo.MPropertyLastSync WITH (updlock,rowlock) WHERE UPPER(TableName) = UPPER(@tablename))
	BEGIN
		UPDATE dbo.MPropertyLastSync SET LastMarkQDB = @mark WHERE UPPER(TableName) = UPPER(@tablename)
		IF (@@ERROR <> 0)
		BEGIN
			IF (@btran > 0)
				ROLLBACK TRANSACTION
			SELECT @smsg = CONVERT(varchar(100),@tablename)
			RAISERROR('MetaD_SetTableMark: Failed to update marker for table: %s',18,-1,@smsg)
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
		SELECT @smsg = CONVERT(varchar(100),@tablename)
		RAISERROR('MetaD_SetTableMark: Entry does not exist for table: %s',18,-1,@smsg)
		EXEC master..nqp_sp_error @pidx
		RETURN -3
	END
	EXEC master..nqp_sp_done @pidx
	RETURN 0
END



GO


