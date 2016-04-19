IF OBJECT_ID ( 'dbo.UpholdMPGetAllMachines', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpholdMPGetAllMachines]
GO


CREATE PROCEDURE [dbo].[UpholdMPGetAllMachines] @viewid int, @objid int
WITH ENCRYPTION
AS

SET NOCOUNT ON








DECLARE @mt int, @pidx int, @stime int, @rc int

EXEC master..nq_time @mt output
EXEC master..nqp_sp_try 'UpholdMPGetAllMachines', @pidx output, @stime output


CREATE TABLE #tmp_obj (
	ObjID int,
	RootServerObjID int NULL,
	RootMachineObjID int NULL
	)
CREATE TABLE #tmp_group (
	ObjID int
	)
INSERT #tmp_group (ObjID)
	VALUES (@objid)

WHILE EXISTS (SELECT * FROM #tmp_group)
BEGIN
	TRUNCATE TABLE #tmp_obj

	INSERT #tmp_obj (ObjID)
		SELECT ObjID 
		FROM dbo.ViewHierarchy (NOLOCK)
		WHERE ViewID = @viewid
		AND ParentObjID IN (SELECT ObjID FROM #tmp_group)
		AND Status & 0x08000000 = 0
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('UpholdMPGetAllMachines: Failed to insert into #tmp_obj for ObjID = %d, ViewID = %d', 10, -1, @objid, @viewid)
		exec master..nqp_sp_error @pidx
		RETURN -1
	END
	UPDATE #tmp_obj
		SET RootServerObjID = B.RootSrvObjID,
		RootMachineObjID = B.RootMachineObjID 
		FROM #tmp_obj A, dbo.Object B (NOLOCK)
		WHERE A.ObjID = B.ObjID
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('UpholdMPGetAllMachines: Failed to update #tmp_obj for ObjID = %d, ViewID = %d', 10, -1, @objid, @viewid)
		exec master..nqp_sp_error @pidx
		RETURN -1
	END
	TRUNCATE TABLE #tmp_group


	INSERT #tmp_group (ObjID)
		SELECT ObjID 
		FROM #tmp_obj
		WHERE RootServerObjID IS NULL 
		OR RootMachineObjID IS NULL
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('UpholdMPGetAllMachines: Failed to insert into #tmp_group for ObjID = %d, ViewID = %d', 10, -1, @objid, @viewid)
		exec master..nqp_sp_error @pidx
		RETURN -1
	END
	INSERT #machines (ViewID, ObjID, RootServerObjID, RootMachineObjID)
		SELECT @viewid, ObjID, RootServerObjID, RootMachineObjID
		FROM #tmp_obj
		WHERE RootServerObjID IS NOT NULL 
		AND RootMachineObjID IS NOT NULL
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('UpholdMPGetAllMachines: Failed to insert into #machines for ObjID = %d, ViewID = %d', 10, -1, @objid, @viewid)
		exec master..nqp_sp_error @pidx
		RETURN -1
	END
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


