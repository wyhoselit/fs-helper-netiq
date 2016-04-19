IF OBJECT_ID ( 'dbo.GetMachineVersIDByNameBatch', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetMachineVersIDByNameBatch]
GO


CREATE PROCEDURE [dbo].[GetMachineVersIDByNameBatch]
	@doc text  
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'GetMachineVersIDByNameBatch', @pidx output, @stime output

DECLARE @retTbl TABLE (
	id int NOT NULL,
	Name varchar(128) NOT NULL,
	ObjID int NOT NULL DEFAULT (-1),
	Status int NOT NULL DEFAULT (-1),
	VersID int NOT NULL DEFAULT (-1),
	AgentVersion varchar(255) NOT NULL DEFAULT ('')
)
DECLARE @idoc int
EXEC sp_xml_preparedocument @idoc OUTPUT, @doc  
IF (@@ERROR<>0)
BEGIN
	RAISERROR('GetMachineVersIDByNameBatch: Preparation of XML document failed', 18, -1)
	EXEC sp_xml_removedocument @idoc  
	exec master..nqp_sp_error @pidx
	RETURN -1
END

INSERT @retTbl (id, Name)
SELECT    k as id, n as Name
FROM       OPENXML (@idoc, '/ObjectNameList/r',1)
	    WITH (
		k int,
		n varchar(255)
		)
IF (@@ERROR<>0)
BEGIN
	RAISERROR('GetMachineVersIDByNameBatch: Insertion into @retTbl failed', 18, -1)
	EXEC sp_xml_removedocument @idoc  
	exec master..nqp_sp_error @pidx
	RETURN -1
END

EXEC sp_xml_removedocument @idoc  
IF (@@ERROR<>0)
BEGIN
	RAISERROR('GetMachineVersIDByNameBatch: Removing XML document failed', 18, -1)
	exec master..nqp_sp_error @pidx
	RETURN -1
END

UPDATE A
	SET ObjID = O.ObjID,
	Status = O.Status,
	VersID = M.VersID,
	AgentVersion = dbo.GetAgentVersionByMachineObjID (O.RootMachineObjID)
	FROM @retTbl A, dbo.Object O (NOLOCK), dbo.MCVersLang M (NOLOCK)
		WHERE A.Name = O.Name
		AND O.ObjID = M.MCMachineObjID
		AND O.TypeID IN (SELECT TypeID From dbo.fnListAllMachineType(0))

		AND O.Status & 0x08000000 = 0
IF (@@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('GetMachineVersIDByNameBatch: failed to update @retTbl',18,-1)
	RETURN -1
END
SELECT ObjID, Name, Status, VersID, AgentVersion
	FROM @retTbl
	ORDER BY id
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


