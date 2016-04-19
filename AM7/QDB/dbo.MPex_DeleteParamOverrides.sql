IF OBJECT_ID ( 'dbo.MPex_DeleteParamOverrides', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[MPex_DeleteParamOverrides]
GO


CREATE PROCEDURE [dbo].[MPex_DeleteParamOverrides] @entityid int,@versid int = NULL, @entitytype int,
						@bRemoveChildJoborKS int = 0
WITH ENCRYPTION
AS
BEGIN
SET NOCOUNT ON
DECLARE @stime int, @pidx int,@str varchar(20)

EXEC master..nqp_sp_try 'MPex_DeleteParamOverrides', @pidx output, @stime output

IF ((@entitytype IS NULL) OR (@entityid IS NULL))
BEGIN
	RAISERROR('MPex_DeleteParamOverrides: Failed entityid or entitytype is NULL',18,-1)
	RETURN -1
END
BEGIN TRANSACTION

IF (@bRemoveChildJoborKS <> 0 AND (@entitytype = dbo.MPex_fnGetEntityType('Job')))
BEGIN
	
	UPDATE dbo.ParameterOverrides
		SET status = status | dbo.MPex_fnGetOverrideStatusFromName(N'OVERRIDE_STATUS_DELETED')
	where parentjobid = @entityid and entitytype = @entitytype and versid = ISNULL(@versid,versid)
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION
		RAISERROR('MPex_DeleteParamOverrides: Failed to mark delete child job entity id %d',
			18,-1,@entityid)
		RETURN -1
	END
END
IF (@bRemoveChildJoborKS <> 0 AND (@entitytype = dbo.MPex_fnGetEntityType('Ks')))
BEGIN
	SELECT @str = CONVERT(VARCHAR(10),@entityid) + ':%'
	UPDATE dbo.ParameterOverrides
		SET status = status | dbo.MPex_fnGetOverrideStatusFromName(N'OVERRIDE_STATUS_DELETED')
	WHERE ksname like @str and entitytype = @entitytype
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION
		RAISERROR('MPex_DeleteParamOverrides: Failed to mark delete child job entity id %d',
			18,-1,@entityid)
		RETURN -1
	END
END
UPDATE dbo.ParameterOverrides 
SET status = status | dbo.MPex_fnGetOverrideStatusFromName(N'OVERRIDE_STATUS_DELETED')
where entityid = @entityid and 
			entitytype = @entitytype and versid = ISNULL(@versid,versid)
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION
	RAISERROR('MPex_DeleteParamOverrides: Failed to mark delete records entity id %d',
			18,-1,@entityid)
	RETURN -1
END
COMMIT TRANSACTION
exec master..nqp_sp_done @pidx
RETURN 0
END


GO


