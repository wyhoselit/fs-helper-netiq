IF OBJECT_ID ( 'dbo.MetaD_Init', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[MetaD_Init]
GO


CREATE PROCEDURE [dbo].[MetaD_Init]
WITH ENCRYPTION
AS
BEGIN
DECLARE @pidx int,@stime int

SET NOCOUNT ON
EXEC master..nqp_sp_try 'MetaD_Init', @pidx output, @stime output

IF (EXISTS(SELECT 1 FROM dbo.MPropertyEntityType WHERE  UPPER(PropEntityName) = 'COMPUTER'))
BEGIN
	
	UPDATE dbo.MPropertyEntityType SET PropEntityType = 1000
		WHERE UPPER(PropEntityName) = 'COMPUTER'
	IF (@@ERROR <> 0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR('MetaD_Init: Failed to update property entity type id for entity type Computer', 18, -1)
		RETURN -1
	END
END
ELSE
BEGIN
	INSERT INTO dbo.MPropertyEntityType (PropEntityType,PropEntityName) 
		values (1000,'Computer')
	IF (@@ERROR <> 0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR('MetaD_Init: Failed to insert property entity type id,name for entity type Computer', 18, -1)
		RETURN -2
	END
	
END

IF (EXISTS(SELECT 1 FROM dbo.MPropertyEntityType WHERE  UPPER(PropEntityName) = 'JOB'))
BEGIN
	
	UPDATE dbo.MPropertyEntityType SET PropEntityType = 2000 WHERE UPPER(PropEntityName) = 'JOB'
	IF (@@ERROR <> 0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR('MetaD_Init: Failed to update property entity type id for entity type Job', 18, -1)
		RETURN -1
	END
	
END
ELSE
BEGIN
	INSERT INTO dbo.MPropertyEntityType (PropEntityType,PropEntityName) values (2000,'Job')
	IF (@@ERROR <> 0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR('MetaD_Init: Failed to insert property entity type id,name for entity type Job', 18, -1)
		RETURN -2
	END	
END

IF (EXISTS(SELECT 1 FROM dbo.MPropertyEntityType WHERE  UPPER(PropEntityName) = 'EVENT'))
BEGIN
	
	UPDATE dbo.MPropertyEntityType SET PropEntityType = 3000 WHERE UPPER(PropEntityName) = 'EVENT'
	IF (@@ERROR <> 0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR('MetaD_Init: Failed to update property entity type id for entity type Event', 18, -1)
		RETURN -1
	END
	
END
ELSE
BEGIN
	INSERT INTO dbo.MPropertyEntityType (PropEntityType,PropEntityName) values (3000,'Event')
	IF (@@ERROR <> 0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR('MetaD_Init: Failed to insert property entity type id,name for entity type Event', 18, -1)
		RETURN -2
	END
END

IF (EXISTS(SELECT 1 FROM dbo.MPropertyEntityType WHERE  UPPER(PropEntityName) = 'KS'))
BEGIN
	
	UPDATE dbo.MPropertyEntityType SET PropEntityType = 4000 WHERE UPPER(PropEntityName) = 'KS'
	IF (@@ERROR <> 0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR('MetaD_Init: Failed to update property entity type id for entity type Ks', 18, -1)
		RETURN -1
	END
	
END
ELSE
BEGIN
	INSERT INTO dbo.MPropertyEntityType (PropEntityType,PropEntityName) values (4000,'Ks')
	IF (@@ERROR <> 0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR('MetaD_Init: Failed to insert property entity type id,name for entity type Ks', 18, -1)
		RETURN -2
	END
END

IF (EXISTS(SELECT 1 FROM dbo.MPropertyEntityType WHERE  UPPER(PropEntityName) = 'DATA'))
BEGIN
	
	UPDATE dbo.MPropertyEntityType SET PropEntityType = 5000 WHERE UPPER(PropEntityName) = 'DATA'
	IF (@@ERROR <> 0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR('MetaD_Init: Failed to update property entity type id for entity type Data', 18, -1)
		RETURN -1
	END
	
END
ELSE
BEGIN
	INSERT INTO dbo.MPropertyEntityType (PropEntityType,PropEntityName) values (5000,'Data')
	IF (@@ERROR <> 0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR('MetaD_Init: Failed to insert property entity type id,name for entity type Data', 18, -1)
		RETURN -2
	END
END


IF (EXISTS(SELECT 1 FROM dbo.MPropertyValueType WHERE UPPER(PropValueName) = 'INTEGER'))
BEGIN
	UPDATE dbo.MPropertyValueType SET PropValueType = 1000 WHERE UPPER(PropValueName) = 'INTEGER'
	IF (@@ERROR <> 0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR('MetaD_Init: Failed to update property value type id for value type Integer', 18, -1)
		RETURN -1
	END
END
ELSE
BEGIN
	INSERT INTO dbo.MPropertyValueType (PropValueType,PropValueName) VALUES  (1000,'Integer')
	IF (@@ERROR <> 0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR('MetaD_Init: Failed to insert property value type id,name for value type Integer', 18, -1)
		RETURN -2
	END
END

IF (EXISTS(SELECT 1 FROM dbo.MPropertyValueType WHERE UPPER(PropValueName) = 'STRING'))
BEGIN
	UPDATE dbo.MPropertyValueType SET PropValueType = 2000 WHERE UPPER(PropValueName) = 'INTEGER'
	IF (@@ERROR <> 0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR('MetaD_Init: Failed to update property value type id for value type String', 18, -1)
		RETURN -1
	END
END
ELSE
BEGIN
	INSERT INTO dbo.MPropertyValueType (PropValueType,PropValueName) VALUES  (2000,'String')
	IF (@@ERROR <> 0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR('MetaD_Init: Failed to insert property value type id,name for value type String', 18, -1)
		RETURN -2
	END
END

IF (EXISTS(SELECT 1 FROM dbo.MPropertyValueType WHERE UPPER(PropValueName) = 'FLOAT'))
BEGIN
	UPDATE dbo.MPropertyValueType SET PropValueType = 3000 WHERE UPPER(PropValueName) = 'FLOAT'
	IF (@@ERROR <> 0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR('MetaD_Init: Failed to update property value type id for value type Float', 18, -1)
		RETURN -1
	END
END
ELSE
BEGIN
	INSERT INTO dbo.MPropertyValueType (PropValueType,PropValueName) VALUES  (3000,'Float')
	IF (@@ERROR <> 0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR('MetaD_Init: Failed to insert property value type id,name for value type Float', 18, -1)
		RETURN -2
	END
END


IF (EXISTS(SELECT 1 FROM dbo.MPropertyValueType WHERE UPPER(PropValueName) = 'DATETIME'))
BEGIN
	UPDATE dbo.MPropertyValueType SET PropValueType = 4000 WHERE UPPER(PropValueName) = 'DATETIME'
	IF (@@ERROR <> 0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR('MetaD_Init: Failed to update property value type id for value type Datetime', 18, -1)
		RETURN -1
	END
END
ELSE
BEGIN
	INSERT INTO dbo.MPropertyValueType (PropValueType,PropValueName) VALUES  (4000,'Datetime')
	IF (@@ERROR <> 0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR('MetaD_Init: Failed to insert property value type id,name for value type Datetime', 18, -1)
		RETURN -2
	END
END

IF (EXISTS(SELECT 1 FROM dbo.MPropertyValueType WHERE UPPER(PropValueName) = 'TEXT'))
BEGIN
	UPDATE dbo.MPropertyValueType SET PropValueType = 5000 WHERE UPPER(PropValueName) = 'TEXT'
	IF (@@ERROR <> 0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR('MetaD_Init: Failed to update property value type id for value type Text', 18, -1)
		RETURN -1
	END
END
ELSE
BEGIN
	INSERT INTO dbo.MPropertyValueType (PropValueType,PropValueName) VALUES  (5000,'Text')
	IF (@@ERROR <> 0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR('MetaD_Init: Failed to insert property value type id,name for value type Text', 18, -1)
		RETURN -2
	END
END

IF (EXISTS(SELECT 1 FROM dbo.MPropertyValueType WHERE UPPER(PropValueName) = 'BINARY'))
BEGIN
	UPDATE dbo.MPropertyValueType SET PropValueType = 6000 WHERE UPPER(PropValueName) = 'BINARY'
	IF (@@ERROR <> 0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR('MetaD_Init: Failed to update property value type id for value type Binary', 18, -1)
		RETURN -1
	END
END
ELSE
BEGIN
	INSERT INTO dbo.MPropertyValueType (PropValueType,PropValueName) VALUES  (6000,'Binary')
	IF (@@ERROR <> 0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR('MetaD_Init: Failed to insert property value type id,name for value type Binary', 18, -1)
		RETURN -2
	END
END

EXEC master..nqp_sp_done @pidx
RETURN 0
END


GO


