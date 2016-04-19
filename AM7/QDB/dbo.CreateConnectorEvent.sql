IF OBJECT_ID ( 'dbo.CreateConnectorEvent', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateConnectorEvent]
GO


CREATE PROCEDURE [dbo].[CreateConnectorEvent]
	@machinename varchar(128),
	@kpname varchar(256),
	@objecttypename varchar(40),
	@severity int,
	@shortmessage varchar(255),
	@longmessage text,
	@value float = 0.0,
	@occurtime int = NULL,  
	@eventid int = NULL OUTPUT,
	@ElementID	nvarchar(255)  = NULL,		
	@XMLData	ntext = NULL	
WITH ENCRYPTION
AS
DECLARE @pidx int, @stime int, @mt int, @rc int
DECLARE @objname varchar(128), @machobjid int
DECLARE	@parenteventid int , @occurrence int 

exec master..nqp_sp_try 'CreateConnectorEvent', @pidx output, @stime output
EXEC master..nq_time @mt output

IF (@occurtime IS NULL)
	SET @occurtime = @mt

SELECT @objname = A.Name, @machobjid = A.RootMachineObjID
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
	RAISERROR('CreateConnectorEvent: Failed to retrieve @objname and @machobjid for @objecttypename = %s and @machinename = %s', 18, -1, @objecttypename, @machinename)
	RETURN -2
END

EXEC @rc = dbo.CreateEvent 
	@eventid output, 
	@parenteventid output,
	-1, 
	@machobjid, 
	@occurtime, 
	NULL,
	@objecttypename,
	@objname,
	':', 
	@severity,
	@shortmessage, 
	NULL , 
	@occurrence output,
	@longmessage,
	@value,
	NULL,
	0,
	0,
	0,
	NULL,
	@kpname,
	@ElementID, 
	@XMLData	
IF (@rc <> 0) OR (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateConnectorEvent: Failed to create event for @objecttypename = %s and @machinename = %s', 18, -1, @objecttypename, @machinename)
	RETURN -1
END

exec master..nqp_sp_done @pidx, @stime 
RETURN 0


GO


