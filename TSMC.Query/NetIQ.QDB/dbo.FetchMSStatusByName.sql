IF OBJECT_ID ( 'dbo.FetchMSStatusByName', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchMSStatusByName]
GO

CREATE   Procedure [dbo].[FetchMSStatusByName]
	@name varchar(255), 
	@status int output
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @stime int, @pidx int
DECLARE @seed int,@machineobjid int
exec master..nqp_sp_try 'FetchStatusByName', @pidx output, @stime output
SELECT @status=Status 
	From dbo.Object 
	WHERE UPPER(Name) = UPPER(@name)  
	AND TypeID IN (SELECT TypeID From dbo.fnListAllMachineType(0))

	AND Status & 0x08000000 = 0
IF (@@ERROR <> 0 Or @status IS NULL OR @@ROWCOUNT <> 1)
BEGIN
	SET @seed = 1
	SET @machineobjid = 0
	WHILE(@seed > 0)
	BEGIN
		SELECT TOP 1 @machineobjid =[Agent_Id] FROM [dbo].[Agent_IPAddress] WHERE [Agent_IP] = @name AND [Agent_Id] > @machineobjid ORDER BY [Agent_Id] ASC
		SELECT @seed = @@ROWCOUNT
		
		IF EXISTS(SELECT 1 FROM dbo.MSStatus WHERE MachineObjID = @machineobjid)
		BEGIN
			BREAK
		END
		IF(@seed = 0)
		BEGIN
			SET @machineobjid = 0
			exec master..nqp_sp_error @pidx
  			RETURN -1
		END 
	END
	SELECT @status=Status 
	From dbo.Object 
	WHERE ObjID = @machineobjid  
		AND TypeID IN (SELECT TypeID From dbo.fnListAllMachineType(0))

		AND Status & 0x08000000 = 0 AND @machineobjid <> 0
	IF(@@ROWCOUNT <> 1 OR @@ERROR <> 0 OR @status IS NULL)
	BEGIN
		exec master..nqp_sp_error @pidx
 		RETURN -1
	END
END

exec master..nqp_sp_done @pidx, @stime
SET NOCOUNT OFF
RETURN 0


GO


