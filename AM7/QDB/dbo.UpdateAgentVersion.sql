IF OBJECT_ID ( 'dbo.UpdateAgentVersion', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateAgentVersion]
GO


CREATE PROCEDURE [dbo].[UpdateAgentVersion] @machinename varchar(128), 
					@machineobjid int,
					@agentversion varchar(255)
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @component varchar(20), @count int, @origVersion varchar(255)
DECLARE @mt int, @pidx int, @stime int

EXEC master..nq_time @mt output
EXEC master..nqp_sp_try 'UpdateAgentVersion', @pidx output, @stime output

SET @component = 'AppManagerAgent'
SET @machinename = ISNULL(@machinename,'')
SET @machineobjid = ISNULL(@machineobjid,-1)



IF ((UPPER(@agentversion)='UNKNOWN') OR (@agentversion=''))
BEGIN
	EXEC master..nqp_sp_done @pidx, @stime
	RETURN 0
END
IF ((@machinename = '') AND (@machineobjid = -1))
BEGIN
	EXEC master..nqp_sp_error @pidx
	RAISERROR ('UpdateAgentVersion: Both machinename and machineobjid are absent', 18, -1)
	RETURN -1
END
IF (@machinename = '')
BEGIN
	SELECT @machinename = Name FROM dbo.Object (NOLOCK) WHERE ObjID = @machineobjid AND Status & 0x08000000 = 0 
		AND TypeID IN (SELECT TypeID From dbo.fnListAllMachineType(0))
	IF (@@ROWCOUNT <> 1) OR (@@ERROR <> 0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR ('UpdateAgentVersion: Failed to fetch machine name for machine objid %d', 18, -1, @machineobjid)
		RETURN -1
	END
END

IF NOT EXISTS (SELECT 1 FROM dbo.Object WHERE Name = @machinename AND Status&0x08000000 = 0 
		AND TypeID IN (SELECT TypeID From dbo.fnListAllMachineType(0)))
BEGIN
	EXEC master..nqp_sp_error @pidx
	RAISERROR ('UpdateAgentVersion: Not valid machinename %s', 18, -1, @machinename)
	RETURN -1
END
SELECT @count = ISNULL(SUM(1),0), @origVersion=MAX(Version) FROM dbo.Version (NOLOCK) WHERE MachineName = @machinename AND Component = @component

IF (@count = 1)
BEGIN   
	UPDATE dbo.Version
		SET Version = @agentversion
		WHERE MachineName = @machinename
		AND Component = @component
	IF (@@ERROR <> 0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR ('UpdateAgentVersion: Failed to update AM Agent Version for machine objid %d', 18, -1, @machineobjid)
		RETURN -1
	END
END
ELSE IF (@count > 1)
BEGIN
	DELETE dbo.Version WHERE MachineName = @machinename AND Component = @component
	IF (@@ERROR<>0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR ('UpdateAgentVersion: Failed to delete existing AM Agent Version for machine objid %d', 18, -1, @machineobjid)
		RETURN -1
	END
END
IF (@count > 1)  OR (@count = 0)
BEGIN
	INSERT dbo.Version (MachineName, Component, Version) VALUES (@machinename, @component, @agentversion)
	IF (@@ERROR<>0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR ('UpdateAgentVersion: Failed to insert new AM Agent Version for machine objid %d', 18, -1, @machineobjid)
		RETURN -1
	END
END
EXEC master..nqp_sp_done @pidx, @stime
RETURN 0


GO


