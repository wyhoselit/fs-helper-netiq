IF OBJECT_ID ( 'dbo.FetchGroupCustomProperties', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchGroupCustomProperties]
GO




CREATE PROCEDURE [dbo].[FetchGroupCustomProperties]
	@groupobjid INTEGER,
	@status	INTEGER,
	@viewid	INTEGER
WITH ENCRYPTION
AS
DECLARE @rc int
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'FetchGroupCustomProperties', @pidx output, @stime output

IF (@groupobjid IS NULL)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('FetchGroupCustomProperties: cannot have null groupobjid.',18,-1)
	RETURN -1 
END
IF (@viewid IS NULL)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('FetchGroupCustomProperties: cannot have null viewid.',18,-1)
	RETURN -1 
END
IF (@status IS NULL)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('FetchGroupCustomProperties: cannot have null status.',18,-1)
	RETURN -1 
END

CREATE TABLE #machines (	
	ViewID int,
	ObjID int,
	RootServerObjID int NULL,
	RootMachineObjID int NULL
	)

TRUNCATE TABLE #machines


EXEC @rc = dbo.UpholdMPGetAllMachines @viewid, @groupobjid
IF (@@ERROR <> 0 OR @rc IS NULL OR @rc <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('FetchGroupCustomProperties: failed in UpholdMPGetAllMachines @viewid = %d, @groupobjid = %d',
		18,-1, @viewid, @groupobjid)
	RETURN -1 
END



IF (@status = 0)
BEGIN
	SET @status = 0xFF
END

SELECT 	p.ObjID, p.Name, p.Format, p.ValueStr, p.ValueInt, p.ValueFloat, p.ValueDatetime, p.Status, p.ViewID
	FROM 	dbo.ObjectProp p, #machines m
	WHERE	p.ObjID=m.RootMachineObjID AND Status & @status=Status 
	
IF (@@ERROR <> 0 OR @rc IS NULL)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('FetchGroupCustomProperties: failed in SELECT p.ObjID, p. ...',
		18,-1)
	RETURN -1 
END

exec master..nqp_sp_done @pidx, @stime
RETURN @rc


GO


