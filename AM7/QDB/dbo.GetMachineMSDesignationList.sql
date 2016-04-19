IF OBJECT_ID ( 'dbo.GetMachineMSDesignationList', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetMachineMSDesignationList]
GO


CREATE PROCEDURE [dbo].[GetMachineMSDesignationList] 
WITH ENCRYPTION
AS
DECLARE @mt int, @pidx int, @stime int
EXEC master..nq_time @mt output
EXEC master..nqp_sp_try 'GetMachineMSDesignationList', @pidx output, @stime output
BEGIN TRANSACTION GetMachineMSDesignationList
SAVE TRANSACTION GetMachineMSDesignationList
CREATE TABLE #mslist (
	ObjID int NOT NULL,
	Status int NOT NULL,
	AgentName varchar(128) NOT NULL,
	PrimaryMSID int NULL,
	SecondaryMSID int NULL,
	PrimaryMSName varchar(255) NULL,
	SecondaryMSName varchar(255) NULL
)
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION GetMachineMSDesignationList
	COMMIT TRANSACTION GetMachineMSDesignationList
	RAISERROR('GetMachineMSDesignationList: failed to create #mslist table', 18,-1)
	exec master..nqp_sp_error @pidx
	RETURN -1
END
INSERT #mslist (ObjID, Status, AgentName, PrimaryMSID, SecondaryMSID)
 SELECT DISTINCT A.ObjID, A.Status, A.Name, B.PrimaryMSID, B.SecondaryMSID
  FROM dbo.Object A, dbo.MSDesignation B
   WHERE A.ObjID = B.MachineObjID 
   AND ((B.PrimaryMSID IS NOT NULL) OR (B.SecondaryMSID IS NOT NULL))
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION GetMachineMSDesignationList
	COMMIT TRANSACTION GetMachineMSDesignationList
	RAISERROR('GetMachineMSDesignationList: failed to insert into #mslist', 18,-1)
	exec master..nqp_sp_error @pidx
	RETURN -1
END
UPDATE #mslist
 SET PrimaryMSName = B.Name
  FROM #mslist A, dbo.Object B, dbo.MSStatus C
   WHERE A.PrimaryMSID = C.MSID
   AND C.MachineObjID = B.ObjID
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION GetMachineMSDesignationList
	COMMIT TRANSACTION GetMachineMSDesignationList
	RAISERROR('GetMachineMSDesignationList: failed to update Primary MSName for #mslist', 18,-1)
	exec master..nqp_sp_error @pidx
	RETURN -1
END
UPDATE #mslist
 SET SecondaryMSName = B.Name
  FROM #mslist A, dbo.Object B, dbo.MSStatus C
   WHERE A.SecondaryMSID = C.MSID
   AND C.MachineObjID = B.ObjID
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION GetMachineMSDesignationList
	COMMIT TRANSACTION GetMachineMSDesignationList
	RAISERROR('GetMachineMSDesignationList: failed to update Secondary MSName for #mslist', 18,-1)
	exec master..nqp_sp_error @pidx
	RETURN -1
END
SELECT ObjID, Status, AgentName, PrimaryMSName, SecondaryMSName
 FROM #mslist
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION GetMachineMSDesignationList
	COMMIT TRANSACTION GetMachineMSDesignationList
	RAISERROR('GetMachineMSDesignationList: failed to update Secondary MSName for #mslist', 18,-1)
	exec master..nqp_sp_error @pidx
	RETURN -1
END
COMMIT TRANSACTION GetMachineMSDesignationList
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


