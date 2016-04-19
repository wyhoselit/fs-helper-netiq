IF OBJECT_ID ( 'dbo.GetSecondaryMachineList', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetSecondaryMachineList]
GO


CREATE PROCEDURE [dbo].[GetSecondaryMachineList]
	@ms_uuid varbinary(255),
	@machtype int = -1		
WITH ENCRYPTION
AS
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'GetSecondaryMachineList', @pidx output, @stime output
DECLARE @ms_objid int
SELECT @ms_objid = MSID FROM dbo.MSStatus WHERE UUID = @ms_uuid
IF (@machtype = -1)
	SELECT DISTINCT A.ObjID, A.Status, A.Name, C.ModificationTime, D.Name
	 FROM dbo.Object A (NOLOCK), dbo.MSDesignation B (NOLOCK), dbo.MSStatus C (NOLOCK), dbo.Object D (NOLOCK)
	  WHERE B.SecondaryMSID = @ms_objid 
	  AND B.MachineObjID = A.ObjID
	  AND A.TypeID IN (SELECT TypeID From dbo.fnListAllMachineType(0))


	  AND A.Status&0x0C000000 = 0  
	  AND B.PrimaryMSID = C.MSID
	  AND C.MachineObjID = D.ObjID
ELSE
	SELECT DISTINCT A.ObjID, A.Status, A.Name, C.ModificationTime, D.Name
	 FROM dbo.Object A (NOLOCK), dbo.MSDesignation B (NOLOCK), dbo.MSStatus C (NOLOCK), dbo.Object D (NOLOCK)
	  WHERE B.SecondaryMSID = @ms_objid 
	  AND B.MachineObjID = A.ObjID
	  AND A.TypeID = dbo.fnGetMachTypeID (@machtype)


	  AND A.Status&0x0C000000 = 0  
	  AND B.PrimaryMSID = C.MSID
	  AND C.MachineObjID = D.ObjID
exec master..nqp_sp_done @pidx, @stime  
RETURN 0


GO


