IF OBJECT_ID ( 'dbo.FetchStatusByName', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchStatusByName]
GO


CREATE Procedure [dbo].[FetchStatusByName]
	@name varchar(255), 
	@status int output
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'FetchStatusByName', @pidx output, @stime output
SELECT @status=Status 
	From dbo.Object 
	WHERE UPPER(Name) = UPPER(@name)  
	AND TypeID IN (SELECT TypeID From dbo.fnListAllMachineType(0))

	AND Status & 0x08000000 = 0
IF (@@ERROR <> 0 Or @status IS NULL OR @@ROWCOUNT <> 1)
BEGIN
	exec master..nqp_sp_error @pidx


	RETURN -1
END
exec master..nqp_sp_done @pidx, @stime
SET NOCOUNT OFF
RETURN 0


GO


