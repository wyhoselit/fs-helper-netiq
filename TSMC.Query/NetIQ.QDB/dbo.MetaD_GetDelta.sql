IF OBJECT_ID ( 'dbo.MetaD_GetDelta', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[MetaD_GetDelta]
GO


CREATE PROCEDURE [dbo].[MetaD_GetDelta] @tablename nvarchar(100)
WITH ENCRYPTION
AS
BEGIN
	DECLARE @pidx int,@stime int
	DECLARE @mark binary(8)
	DECLARE @smsg varchar(100)
	SET NOCOUNT ON
	
	EXEC master..nqp_sp_try 'MetaD_GetDelta', @pidx output, @stime output
	IF (@tablename is NULL)
	BEGIN
		RAISERROR('MetaD_GetDelta: Table name is null',18,-1)
		RETURN -1
	END
	SELECT @mark = LastMarkQDB FROM dbo.MPropertyLastSync WHERE UPPER(TableName) = UPPER(@tablename)
	IF (@@ERROR <> 0)
	BEGIN
		SELECT @smsg = CONVERT(VARCHAR(100),@tablename)
		RAISERROR('MetaD_GetDelta: Failed to get last mark for table: %s',18,-1,@tablename)
		RETURN -2
	END
	IF (@mark IS NULL)
	BEGIN
		SELECT @mark = 0x0000000000000000	
	END
	IF (UPPER(@tablename) = N'MPROPERTY')
	BEGIN
		SELECT PropID,PropName,PropDesc,PropEntityType,
				PropValueType,Status,PropValidation,RowStamp FROM dbo.MProperty (NOLOCK)
				WHERE RowStamp > @mark
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('MetaD_GetDelta: Failed to get delta for property',18,-1)
			RETURN -3
		END
	END 
	IF (UPPER(@tablename) = N'MPROPERTYVALUEINT')
	BEGIN
		IF (@mark = 0x0000000000000000)
		BEGIN
			SELECT B.PropID,B.PropEntityID,dbo.MetaD_fnGetMPropertyStatus(B.PropID) AS PropStatus,B.PropValue,
				B.Status,B.RowStamp FROM dbo.MPropertyValueInt B
			WHERE
				B.RowStamp < 
				(SELECT ISNULL(Min(C.RowStamp),0xFFFFFFFFFFFFFFFF) FROM	
					dbo.MProperty A INNER JOIN dbo.MPropertyValueInt C
					WITH (NOLOCK) ON A.PropID = C.PropID 
					WHERE A.RowStamp > 
						(SELECT LastMarkQDB FROM dbo.MPropertyLastSync
							WHERE UPPER(TableName) = 'MPROPERTY') AND C.RowStamp > @mark) AND
				B.RowStamp > @mark AND (dbo.MetaD_fnIsToBeSynced(dbo.MetaD_fnGetMPropertyStatus(B.PropID)) = 1)
		END
		ELSE
		BEGIN
			SELECT B.PropID,B.PropEntityID,dbo.MetaD_fnGetMPropertyStatus(B.PropID) AS PropStatus,B.PropValue,
				B.Status,B.RowStamp FROM dbo.MPropertyValueInt B
			WHERE
				B.RowStamp < 
				(SELECT ISNULL(Min(C.RowStamp),0xFFFFFFFFFFFFFFFF) FROM	
					dbo.MProperty A INNER JOIN dbo.MPropertyValueInt C
					WITH (NOLOCK) ON A.PropID = C.PropID 
					WHERE A.RowStamp > 
						(SELECT LastMarkQDB FROM dbo.MPropertyLastSync
							WHERE UPPER(TableName) = 'MPROPERTY') AND C.RowStamp > @mark) AND
				B.RowStamp > @mark AND B.ValueSynced = 1
		END
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('MetaD_GetDelta: Failed to get delta for property value int',18,-1)
			RETURN -3
		END
	END
	IF (UPPER(@tablename) = N'MPROPERTYVALUEFLOAT')
	BEGIN
		IF (@mark = 0x0000000000000000)
		BEGIN
			SELECT B.PropID,B.PropEntityID,dbo.MetaD_fnGetMPropertyStatus(B.PropID) AS PropStatus,B.PropValue,
				B.Status,B.RowStamp FROM dbo.MPropertyValueFloat B
			WHERE
				B.RowStamp < 
				(SELECT ISNULL(Min(C.RowStamp),0xFFFFFFFFFFFFFFFF) FROM	
					dbo.MProperty A INNER JOIN dbo.MPropertyValueFloat C
					WITH (NOLOCK) ON A.PropID = C.PropID 
					WHERE A.RowStamp > 
						(SELECT LastMarkQDB FROM dbo.MPropertyLastSync
							WHERE UPPER(TableName) = 'MPROPERTY') AND C.RowStamp > @mark) AND
				B.RowStamp > @mark AND (dbo.MetaD_fnIsToBeSynced(dbo.MetaD_fnGetMPropertyStatus(B.PropID)) = 1)
		END
		ELSE
		BEGIN
			SELECT B.PropID,B.PropEntityID,dbo.MetaD_fnGetMPropertyStatus(B.PropID) AS PropStatus,B.PropValue,
				B.Status,B.RowStamp FROM dbo.MPropertyValueFloat B
			WHERE
				B.RowStamp < 
				(SELECT ISNULL(Min(C.RowStamp),0xFFFFFFFFFFFFFFFF) FROM	
					dbo.MProperty A INNER JOIN dbo.MPropertyValueFloat C
					WITH (NOLOCK) ON A.PropID = C.PropID 
					WHERE A.RowStamp > 
						(SELECT LastMarkQDB FROM dbo.MPropertyLastSync
							WHERE UPPER(TableName) = 'MPROPERTY') AND C.RowStamp > @mark) AND
				B.RowStamp > @mark AND B.ValueSynced = 1
		END
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('MetaD_GetDelta: Failed to get delta for property value float',18,-1)
			RETURN -3
		END
	END
	IF (UPPER(@tablename) = N'MPROPERTYVALUESTRING')
	BEGIN
		IF (@mark = 0x0000000000000000)
		BEGIN
			SELECT B.PropID,B.PropEntityID,dbo.MetaD_fnGetMPropertyStatus(B.PropID) AS PropStatus,B.PropValue,
				B.Status,B.RowStamp FROM dbo.MPropertyValueString B
			WHERE
				B.RowStamp < 
				(SELECT ISNULL(Min(C.RowStamp),0xFFFFFFFFFFFFFFFF) FROM	
					dbo.MProperty A INNER JOIN dbo.MPropertyValueString C
					WITH (NOLOCK) ON A.PropID = C.PropID 
					WHERE A.RowStamp > 
						(SELECT LastMarkQDB FROM dbo.MPropertyLastSync
							WHERE UPPER(TableName) = 'MPROPERTY') AND C.RowStamp > @mark) AND
				B.RowStamp > @mark AND (dbo.MetaD_fnIsToBeSynced(dbo.MetaD_fnGetMPropertyStatus(B.PropID)) = 1)
		END
		ELSE
		BEGIN
			SELECT B.PropID,B.PropEntityID,dbo.MetaD_fnGetMPropertyStatus(B.PropID) AS PropStatus,B.PropValue,
				B.Status,B.RowStamp FROM dbo.MPropertyValueString B
			WHERE
				B.RowStamp < 
				(SELECT ISNULL(Min(C.RowStamp),0xFFFFFFFFFFFFFFFF) FROM	
					dbo.MProperty A INNER JOIN dbo.MPropertyValueString C
					WITH (NOLOCK) ON A.PropID = C.PropID 
					WHERE A.RowStamp > 
						(SELECT LastMarkQDB FROM dbo.MPropertyLastSync
							WHERE UPPER(TableName) = 'MPROPERTY') AND C.RowStamp > @mark) AND
				B.RowStamp > @mark AND B.ValueSynced = 1
		END
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('MetaD_GetDelta: Failed to get delta for property value string',18,-1)
			RETURN -3
		END
	END
	IF (UPPER(@tablename) = N'MPROPERTYVALUEDATETIME')
	BEGIN
		IF (@mark = 0x0000000000000000)
		BEGIN
			SELECT B.PropID,B.PropEntityID,dbo.MetaD_fnGetMPropertyStatus(B.PropID) AS PropStatus,B.PropValue,
				B.Status,B.RowStamp FROM dbo.MPropertyValueDatetime B
			WHERE
				B.RowStamp < 
				(SELECT ISNULL(Min(C.RowStamp),0xFFFFFFFFFFFFFFFF) FROM	
					dbo.MProperty A INNER JOIN dbo.MPropertyValueDatetime C
					WITH (NOLOCK) ON A.PropID = C.PropID 
					WHERE A.RowStamp > 
						(SELECT LastMarkQDB FROM dbo.MPropertyLastSync
							WHERE UPPER(TableName) = 'MPROPERTY') AND C.RowStamp > @mark) AND
				B.RowStamp > @mark AND (dbo.MetaD_fnIsToBeSynced(dbo.MetaD_fnGetMPropertyStatus(B.PropID)) = 1)
		END
		ELSE
		BEGIN
			SELECT B.PropID,B.PropEntityID,dbo.MetaD_fnGetMPropertyStatus(B.PropID) AS PropStatus,B.PropValue,
				B.Status,B.RowStamp FROM dbo.MPropertyValueDatetime B
			WHERE
				B.RowStamp < 
				(SELECT ISNULL(Min(C.RowStamp),0xFFFFFFFFFFFFFFFF) FROM	
					dbo.MProperty A INNER JOIN dbo.MPropertyValueDatetime C
					WITH (NOLOCK) ON A.PropID = C.PropID 
					WHERE A.RowStamp > 
						(SELECT LastMarkQDB FROM dbo.MPropertyLastSync
							WHERE UPPER(TableName) = 'MPROPERTY') AND C.RowStamp > @mark) AND
				B.RowStamp > @mark AND B.ValueSynced = 1
		END
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('MetaD_GetDelta: Failed to get delta for property value datetime',18,-1)
			RETURN -3
		END
	END
	IF (UPPER(@tablename) = N'MPROPERTYVALUETEXT')
	BEGIN
		IF (@mark = 0x0000000000000000)
		BEGIN
			SELECT B.PropID,B.PropEntityID,dbo.MetaD_fnGetMPropertyStatus(B.PropID) AS PropStatus,B.PropValue,
				B.Status,B.RowStamp FROM dbo.MPropertyValueText B
			WHERE
				B.RowStamp < 
				(SELECT ISNULL(Min(C.RowStamp),0xFFFFFFFFFFFFFFFF) FROM	
					dbo.MProperty A INNER JOIN dbo.MPropertyValueText C
					WITH (NOLOCK) ON A.PropID = C.PropID 
					WHERE A.RowStamp > 
						(SELECT LastMarkQDB FROM dbo.MPropertyLastSync
							WHERE UPPER(TableName) = 'MPROPERTY') AND C.RowStamp > @mark) AND
				B.RowStamp > @mark AND (dbo.MetaD_fnIsToBeSynced(dbo.MetaD_fnGetMPropertyStatus(B.PropID)) = 1)
		END
		ELSE
		BEGIN
			SELECT B.PropID,B.PropEntityID,dbo.MetaD_fnGetMPropertyStatus(B.PropID) AS PropStatus,B.PropValue,
				B.Status,B.RowStamp FROM dbo.MPropertyValueText B
			WHERE
				B.RowStamp < 
				(SELECT ISNULL(Min(C.RowStamp),0xFFFFFFFFFFFFFFFF) FROM	
					dbo.MProperty A INNER JOIN dbo.MPropertyValueText C
					WITH (NOLOCK) ON A.PropID = C.PropID 
					WHERE A.RowStamp > 
						(SELECT LastMarkQDB FROM dbo.MPropertyLastSync
							WHERE UPPER(TableName) = 'MPROPERTY') AND C.RowStamp > @mark) AND
				B.RowStamp > @mark AND B.ValueSynced = 1
		END
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('MetaD_GetDelta: Failed to get delta for property value text',18,-1)
			RETURN -3
		END
	END
	IF (UPPER(@tablename) = N'MPROPERTYVALUEBINARY')
	BEGIN
		IF (@mark = 0x0000000000000000)
		BEGIN
			SELECT B.PropID,B.PropEntityID,dbo.MetaD_fnGetMPropertyStatus(B.PropID) AS PropStatus,B.PropValue,
				B.Status,B.RowStamp FROM dbo.MPropertyValueBinary B
			WHERE
				B.RowStamp < 
				(SELECT ISNULL(Min(C.RowStamp),0xFFFFFFFFFFFFFFFF) FROM	
					dbo.MProperty A INNER JOIN dbo.MPropertyValueBinary C
					WITH (NOLOCK) ON A.PropID = C.PropID 
					WHERE A.RowStamp > 
						(SELECT LastMarkQDB FROM dbo.MPropertyLastSync
							WHERE UPPER(TableName) = 'MPROPERTY') AND C.RowStamp > @mark) AND
				B.RowStamp > @mark AND (dbo.MetaD_fnIsToBeSynced(dbo.MetaD_fnGetMPropertyStatus(B.PropID)) = 1)
		END
		ELSE
		BEGIN
			SELECT B.PropID,B.PropEntityID,dbo.MetaD_fnGetMPropertyStatus(B.PropID) AS PropStatus,B.PropValue,
				B.Status,B.RowStamp FROM dbo.MPropertyValueBinary B
			WHERE
				B.RowStamp < 
				(SELECT ISNULL(Min(C.RowStamp),0xFFFFFFFFFFFFFFFF) FROM	
					dbo.MProperty A INNER JOIN dbo.MPropertyValueBinary C
					WITH (NOLOCK) ON A.PropID = C.PropID 
					WHERE A.RowStamp > 
						(SELECT LastMarkQDB FROM dbo.MPropertyLastSync
							WHERE UPPER(TableName) = 'MPROPERTY') AND C.RowStamp > @mark) AND
				B.RowStamp > @mark AND B.ValueSynced = 1
		END
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('MetaD_GetDelta: Failed to get delta for property value binary',18,-1)
			RETURN -3
		END
	END
	RETURN 0
END


GO


