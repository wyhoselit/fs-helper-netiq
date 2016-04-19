IF OBJECT_ID ( 'dbo.msGetMachineList', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[msGetMachineList]
GO


CREATE PROCEDURE [dbo].[msGetMachineList]
	@ms_uuid varbinary(255),
	@machtype int = -1	
WITH ENCRYPTION
AS
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'msGetMachineList', @pidx output, @stime output
DECLARE @ms_objid int
SELECT @ms_objid = MSID FROM dbo.MSStatus (NOLOCK) WHERE UUID = @ms_uuid
IF (@machtype = -1)	
	SELECT DISTINCT A.ObjID, A.Status, A.Name 
	 FROM dbo.Object A (NOLOCK), dbo.MSDesignation B (NOLOCK)
	  WHERE (B.PrimaryMSID = @ms_objid OR B.PrimaryMSID IS NULL)
	  AND B.MachineObjID = A.ObjID
	  AND A.TypeID IN (SELECT TypeID From dbo.fnListAllMachineType(1))


	  AND A.Status&0x0C000000 = 0  
ELSE
	SELECT DISTINCT A.ObjID, A.Status, A.Name 
	 FROM dbo.Object A (NOLOCK), dbo.MSDesignation B (NOLOCK)
	  WHERE (B.PrimaryMSID = @ms_objid OR B.PrimaryMSID IS NULL)
	  AND B.MachineObjID = A.ObjID
	  AND (A.TypeID= dbo.fnGetMachTypeID(@machtype))


	  AND A.Status&0x0C000000 = 0  
exec master..nqp_sp_done @pidx, @stime  
RETURN 0


GO


