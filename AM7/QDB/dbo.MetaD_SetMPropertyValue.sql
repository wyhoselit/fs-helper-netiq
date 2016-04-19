IF OBJECT_ID ( 'dbo.MetaD_SetMPropertyValue', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[MetaD_SetMPropertyValue]
GO


CREATE PROCEDURE dbo.MetaD_SetMPropertyValue @name nvarchar(40),@entitytype nvarchar(100),
			@entityid int,@propvalue sql_variant = NULL,
			@propvaluetext ntext = NULL,@propvaluebinary image = NULL
WITH ENCRYPTION
AS
BEGIN
DECLARE @propid uniqueidentifier,@dsid uniqueidentifier
DECLARE @propstatus int,@pret int
DECLARE @propvaluetype int,@tobesync int
DECLARE @propvaluename nvarchar(100)
DECLARE @ival int,@sval nvarchar(3000),@fval float,@dval datetime


	SET NOCOUNT ON
	SELECT @propid = PropID , @propstatus = Status , @propvaluetype = PropValueType FROM dbo.MProperty WHERE PropUName = UPPER(@name) AND
								PropEntityType = dbo.MetaD_fnGetEntityID(@entitytype) 
								
	IF (@@ERROR <> 0 OR @propid IS NULL)
	BEGIN
		RAISERROR('MetaD_SetMPropertyValue: Failed to get id for property ', 18, -1)
		RETURN -1
	END
	SELECT @tobesync = dbo.MetaD_fnIsToBeSynced(@propstatus)
	SELECT @propvaluename = dbo.MetaD_fnGetValueName(@propvaluetype)
	
	IF (UPPER(@propvaluename) = N'INTEGER')
	BEGIN
		SELECT @ival = CONVERT(int,@propvalue)
		EXECUTE @pret = dbo.MetaD_SetMPropertyValueInt @propid,@entityid,
							@ival,@tobesync
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('MetaD_SetMPropertyValue: Call to MetaD_SetMPropertyValueInt failed ', 18, -1)
			RETURN -6
		END
		RETURN @pret
	END
	IF (UPPER(@propvaluename) = N'STRING')
	BEGIN
		SELECT @sval = CONVERT(nvarchar(3000),@propvalue)
		EXECUTE @pret = dbo.MetaD_SetMPropertyValueString @propid,@entityid,
							@sval,@tobesync
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('MetaD_SetMPropertyValue: Call to MetaD_SetMPropertyValueString failed ', 18, -1)
			RETURN -6
		END
		RETURN @pret
	END
	IF (UPPER(@propvaluename) = N'FLOAT')
	BEGIN
		SELECT @fval = CONVERT(float,@propvalue)
		EXECUTE @pret = dbo.MetaD_SetMPropertyValueFloat @propid,@entityid,
							@fval,@tobesync
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('MetaD_SetMPropertyValue: Call to MetaD_SetMPropertyValueFloat failed ', 18, -1)
			RETURN -6
		END
		RETURN @pret
	
	END
	IF (UPPER(@propvaluename) = N'DATETIME')
	BEGIN
		SELECT @dval = CONVERT(datetime,@propvalue)
		EXECUTE @pret = dbo.MetaD_SetMPropertyValueDatetime @propid,@entityid,
							@dval,@tobesync
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('MetaD_SetMPropertyValue: Call to MetaD_SetMPropertyValueDatetime failed ', 18, -1)
			RETURN -6
		END
		RETURN @pret
	END
	IF (UPPER(@propvaluename) = N'TEXT')
	BEGIN
		EXECUTE @pret = dbo.MetaD_SetMPropertyValueText @propid,@entityid,
							@propvaluetext,@tobesync
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('MetaD_SetMPropertyValue: Call to MetaD_SetMPropertyValueText failed ', 18, -1)
			RETURN -6
		END
		RETURN @pret
	
	END
	IF (UPPER(@propvaluename) = N'BINARY')
	BEGIN
		EXECUTE @pret = dbo.MetaD_SetMPropertyValueBinary @propid,@entityid,
							@propvaluebinary,@tobesync
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('MetaD_SetMPropertyValue: Call to MetaD_SetMPropertyValueBinary failed ', 18, -1)
			RETURN -6
		END
		RETURN @pret
	END
	RAISERROR('MetaD_SetMPropertyValue: Invalid value type', 18, -1)
	RETURN -7
END


GO


