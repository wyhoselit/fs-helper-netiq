IF OBJECT_ID ( 'dbo.DeleteLicenseTables', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[DeleteLicenseTables]
GO


CREATE PROCEDURE [dbo].[DeleteLicenseTables] 
@table_no int
WITH ENCRYPTION
AS
BEGIN
	IF(@table_no NOT IN (1,2,3))
	BEGIN
		RAISERROR('Invalid table_no value',18,1)
		RETURN -1
	END
	
	
	IF(@table_no = 1)
	BEGIN
		BEGIN TRANSACTION
		DELETE FROM dbo.licensesum
		IF(@@ERROR <> 0)
		BEGIN
			RAISERROR('Failed to delete from table licensesum',18,1)
			ROLLBACK TRANSACTION
			RETURN -1
		END
		ELSE
		BEGIN
			COMMIT TRANSACTION
			RETURN 0
		END
	END
	
	IF(@table_no = 2)
	BEGIN
		BEGIN TRANSACTION
		DELETE FROM dbo.licensemapping
		IF(@@ERROR <> 0)
		BEGIN
			RAISERROR('Failed to delete from table licensemapping',18,1)
			ROLLBACK TRANSACTION
			RETURN -1
		END
		ELSE
		BEGIN
			COMMIT TRANSACTION
			RETURN 0
		END
	END
	
	IF(@table_no = 3)
	BEGIN
		BEGIN TRANSACTION
		DELETE FROM dbo.licensesumBundle
		IF(@@ERROR <> 0)
		BEGIN
			RAISERROR('Failed to delete from table licensesumBundle',18,1)
			ROLLBACK TRANSACTION
			RETURN -1
		END
		ELSE
		BEGIN
			COMMIT TRANSACTION
			RETURN 0
		END
	END

END



GO


