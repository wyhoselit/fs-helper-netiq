IF OBJECT_ID ( 'dbo.FetchGroupCustomPropertiesCnt', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchGroupCustomPropertiesCnt]
GO




CREATE PROCEDURE [dbo].[FetchGroupCustomPropertiesCnt]
	@groupobjid INTEGER,
	@status	INTEGER,
	@viewid	INTEGER
WITH ENCRYPTION
AS
DECLARE @rc int
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'FetchGroupCustomPropertiesCnt', @pidx output, @stime output

IF (@groupobjid IS NULL)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('FetchGroupCustomPropertiesCnt: cannot have null groupobjid.',18,-1)
	RETURN -1 
END
IF (@viewid IS NULL)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('FetchGroupCustomPropertiesCnt: cannot have null viewid.',18,-1)
	RETURN -1 
END
IF (@status IS NULL)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('FetchGroupCustomPropertiesCnt: cannot have null status.',18,-1)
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
	RAISERROR('FetchGroupCustomPropertiesCnt: failed in UpholdMPGetAllMachines @viewid = %d, @groupobjid = %d',
		18,-1, @viewid, @groupobjid)
	RETURN -1 
END



IF (@status = 0)
BEGIN
	SET @status = 0xFF	
END

SELECT 	@rc=COUNT(*)
	FROM 	dbo.ObjectProp p, #machines m
	WHERE	p.ObjID=m.RootMachineObjID AND Status & @status=Status 
	
IF (@@ERROR <> 0 OR @rc IS NULL)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('FetchGroupCustomPropertiesCnt: failed in SELECT @rc=COUNT(*) FROM dbo.ObjectProp ... ',
		18,-1)
	RETURN -1 
END

exec master..nqp_sp_done @pidx, @stime
RETURN @rc


GO


