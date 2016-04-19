IF OBJECT_ID ( 'dbo.MetaD_GetAllMPropertyValues', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[MetaD_GetAllMPropertyValues]
GO


CREATE PROCEDURE [dbo].[MetaD_GetAllMPropertyValues] @name nvarchar(100)
				, @entitytype nvarchar(100),@entityid int = NULL ,@bdistinct int = 0
WITH ENCRYPTION
AS
BEGIN
DECLARE @stime int, @pidx int
DECLARE @propaccess nvarchar(200)
DECLARE @finalsql nvarchar(3000)

SET NOCOUNT ON
EXEC master..nqp_sp_try 'MetaD_GetAllMPropertyValues', @pidx output, @stime output

SELECT @propaccess = dbo.MetaD_fnGetMPropertyAccessFunction(@name,@entitytype)
IF (@@ERROR <> 0 OR @propaccess IS NULL)
BEGIN
	EXEC master..nqp_sp_error @pidx
	RAISERROR('MetaD_GetAllMPropertyValues: Failed to get information for property ''%s''', 18, -1, @name)
	RETURN -1
END

IF (@bdistinct <> 0)
BEGIN
	SET @finalsql = N'SELECT Distinct PropValue AS Value FROM ' + @propaccess +
	 N' AS A WHERE (A.Status & dbo.MetaD_fnGetMPropertyValueStatusFromName(N''PROPVALUE_STATUS_DELETED'')) = 0'
	EXEC sp_executesql @finalsql
END
ELSE
BEGIN
	SET @finalsql = N'SELECT ''' + @name + N''' AS Name,''' + @entitytype + 
		N''' AS EntityType,PropEntityID AS EntityID,PropValue AS Value FROM ' + 
		@propaccess +
		N' AS A WHERE A.PropEntityID = ISNULL(@eid,A.PropEntityID)' +
		N' AND (A.Status & dbo.MetaD_fnGetMPropertyValueStatusFromName(N''PROPVALUE_STATUS_DELETED'')) = 0'
		EXEC sp_executesql @finalsql,N'@eid int',@eid = @entityid
END
IF (@@ERROR <> 0)
BEGIN
	EXEC master..nqp_sp_error @pidx
	RAISERROR('MetaD_GetAllMPropertyValues: Failed to get property value for property ''%s''', 18, -1, @name,@entitytype)
	RETURN -2
END
exec master..nqp_sp_done @pidx
RETURN 0
END


GO


