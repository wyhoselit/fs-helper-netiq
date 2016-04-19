IF OBJECT_ID ( 'dbo.MetaD_CreateMPropertyWithID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[MetaD_CreateMPropertyWithID]
GO


CREATE PROCEDURE [dbo].[MetaD_CreateMPropertyWithID] @propid uniqueidentifier,
					@name nvarchar(40),@desc nvarchar(200) = N'',
					@entitytypeid int,@valuetypeid int,@propstatus int = 0,
					@validation nvarchar(2500) = '',@no_msg int = 0
WITH ENCRYPTION
AS
BEGIN
DECLARE @stime int, @pidx int
DECLARE @idvalue int ,@idexists int
DECLARE @status int,@pid uniqueidentifier
DECLARE @strid varchar(200)
DECLARE @nRet int,@btran int

SET NOCOUNT ON
EXEC master..nqp_sp_try 'MetaD_CreateMPropertyWithID', @pidx output, @stime output
SET @nRet = 0
SELECT @idexists = 0
if ((@propid IS NULL) OR (@entitytypeid IS NULL) OR (@valuetypeid IS NULL) OR (@propstatus IS NULL))
BEGIN
	EXEC master..nqp_sp_error @pidx
	IF (@no_msg = 0)
	BEGIN
		RAISERROR('MetaD_CreateMPropertyWithID: Required information property id or entity id or valuet id or status is null', 18, -1)
	END
	SET @nRet = -9
	GOTO OUT
END

IF (@@TRANCOUNT = 0)
BEGIN
	BEGIN TRANSACTION
	SELECT @btran = 1
END
ELSE
	SELECT @btran = 0
IF (EXISTS(SELECT 1 FROM dbo.MProperty WITH (updlock,tablock) WHERE PropID = @propid))
BEGIN
	SELECT @idexists = 1
END

SELECT @pid = PropID ,@idvalue = PropValueType FROM dbo.MProperty WHERE PropUName = UPPER(RTRIM(@name)) AND PropEntityType = @entitytypeid
IF (@pid IS NOT NULL)
BEGIN
	
	IF (@btran > 0)
		ROLLBACK TRANSACTION
	IF (@idvalue = @valuetypeid)
	BEGIN
		IF (@pid = @propid)
		BEGIN
			EXEC master..nqp_sp_error @pidx
			IF (@no_msg = 0)
			BEGIN
				RAISERROR('MetaD_CreateMPropertyWithID: Property with that id, name , value type and entity type already exists name %s', 18, -1, @name)
			END				
			SET @nRet = -5
			GOTO OUT
		END
		ELSE
		BEGIN
			EXEC master..nqp_sp_error @pidx
			IF (@no_msg = 0)
			BEGIN
				RAISERROR('MetaD_CreateMPropertyWithID: Property with that name , value type and entity type but different id already exists name %s', 18, -1, @name)
			END				
			SET @nRet = -10
			GOTO OUT
		END
	END
	ELSE
	BEGIN
		EXEC master..nqp_sp_error @pidx
		IF (@no_msg = 0)
		BEGIN
			RAISERROR('MetaD_CreateMPropertyWithID: Property with that name and entity but different value type already exists %s', 18, -1, @name)
		END
		SET @nRet = -6
		GOTO OUT
	END
END

IF (@idexists = 1)
BEGIN
	IF (@btran > 0)
		ROLLBACK TRANSACTION
	EXEC master..nqp_sp_error @pidx
	IF (@no_msg = 0)
	BEGIN
		SELECT @strid = CONVERT(varchar(200),@propid)
		RAISERROR('MetaD_CreateMPropertyWithID: Property with this ID %s already exists', 18, -1, @strid)
	END
	SET @nRet = -4
	GOTO OUT
END


INSERT INTO MProperty (PropID,PropName,PropDesc,PropEntityType,PropValueType,Status,PropValidation) values 
				(@propid,@name,@desc,@entitytypeid,@valuetypeid,@propstatus,@validation)
IF (@@ERROR <> 0)
BEGIN
	IF (@btran > 0)
		ROLLBACK TRANSACTION
	EXEC master..nqp_sp_error @pidx
	IF (@no_msg = 0)
	BEGIN
		RAISERROR('MetaD_CreateMPropertyWithID: insert failed for property %s', 18, -1, @name)
	END
	SET @nRet = -7
	GOTO OUT
END
IF (@btran > 0)
	COMMIT TRANSACTION
exec master..nqp_sp_done @pidx
OUT:
RETURN @nRet
END


GO


