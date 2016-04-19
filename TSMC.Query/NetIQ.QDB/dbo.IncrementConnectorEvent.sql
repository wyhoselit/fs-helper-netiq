IF OBJECT_ID ( 'dbo.IncrementConnectorEvent', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[IncrementConnectorEvent]
GO


CREATE PROCEDURE [dbo].[IncrementConnectorEvent]
	@machinename varchar(128),
	@kpname varchar(256),
	@objecttypename varchar(40),
	@severity int,
	@shortmessage varchar(255),
	@longmessage text,
	@increment int = 1,
	@value float = 0.0,
	@occurtime int = NULL
WITH ENCRYPTION
AS
SET NOCOUNT ON
IF (@increment < 1)  
	RETURN 0
DECLARE @pidx int, @stime int, @mt int, @rc int
DECLARE @childeventid int, @realchildeventid int
DECLARE @serverobjid int, @machobjid int
exec master..nqp_sp_try 'IncrementConnectorEvent', @pidx output, @stime output
EXEC master..nq_time @mt output

IF (@occurtime IS NULL)
	SET @occurtime = @mt

SELECT @serverobjid = A.ObjID, @machobjid = A.RootMachineObjID
	FROM dbo.Object A (NOLOCK), dbo.ObjectType B (NOLOCK), dbo.Object C (NOLOCK)
	WHERE A.Status&0x08000000 = 0
	AND A.TypeID = B.TypeID
	AND B.Name = @objecttypename
	AND A.RootMachineObjID = C.ObjID 
	AND C.TypeID IN (SELECT TypeID From dbo.fnListAllMachineType(0))
	AND C.Name = UPPER(@machinename)
	AND C.Status&0x08000000 = 0
IF (@@ROWCOUNT<>1) OR (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('IncrementConnectorEvent: Failed to retrieve @serverobjid and @machobjid for @objecttypename = %s and @machinename = %s', 18, -1, @objecttypename, @machinename)
	RETURN -2
END

SELECT @childeventid = MAX(EventID)
	FROM dbo.Event (NOLOCK)
	WHERE KPName = @kpname
	AND MachineObjID = @machobjid
	AND RootSrvObjID = @serverobjid
	AND EventMsg = @shortmessage
	AND Status & 0x80000000 = 0
IF (@@ERROR<>0) 
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('IncrementConnectorEvent: Unrecoverable error while retrieving @childeventid for @objecttypename = %s and @machinename = %s', 18, -1, @objecttypename, @machinename)
	RETURN -1
END

BEGIN TRANSACTION CreateConnectorEvent
SAVE TRANSACTION CreateConnectorEvent

IF (@childeventid IS NULL)  
BEGIN
	EXEC @rc = dbo.CreateConnectorEvent @machinename, @kpname, @objecttypename, @severity, @shortmessage, @longmessage, 0.0, @occurtime, @childeventid output
	IF (@rc <> 0) OR (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION CreateConnectorEvent
		COMMIT TRANSACTION CreateConnectorEvent
		exec master..nqp_sp_error @pidx
		RAISERROR('IncrementConnectorEvent: Failed to create a connector based event for @objecttypename = %s and @machinename = %s', 18, -1, @objecttypename, @machinename)
		RETURN -1
	END
	
	SET @increment = @increment - 1
END
IF (@increment > 0)
	EXEC @rc = dbo.IncrementEventCount @childeventid, @increment, @occurtime, @realchildeventid output, @longmessage
IF (@@ERROR<>0) OR (@rc<>0)
BEGIN
	ROLLBACK TRANSACTION CreateConnectorEvent
	COMMIT TRANSACTION CreateConnectorEvent
	exec master..nqp_sp_error @pidx
	RAISERROR('IncrementConnectorEvent: Failed to execute IncrementEventCount for @childeventid = %d and @objecttypename = %s and @machinename = %s', 18, -1, @childeventid, @objecttypename, @machinename)
	RETURN -1
END

COMMIT TRANSACTION CreateConnectorEvent
exec master..nqp_sp_done @pidx, @stime 
RETURN 0


GO


