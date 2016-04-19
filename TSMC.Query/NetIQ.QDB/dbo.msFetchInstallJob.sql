IF OBJECT_ID ( 'dbo.msFetchInstallJob', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[msFetchInstallJob]
GO



CREATE PROCEDURE [dbo].[msFetchInstallJob]
	@machtype int = -1	
WITH ENCRYPTION
AS
DECLARE @pidx int, @stime int, @machineobjid int
exec master..nqp_sp_try 'msFetchInstallJob', @pidx output, @stime output
IF (@machtype = -1)
	SELECT J.JobID,O.Name,J.MachineObjID,O.Status,J.Status&0xFF,J.ModificationTime
	  FROM dbo.Job J (NOLOCK),dbo.Object O (NOLOCK)
	 WHERE J.MachineObjID = O.ObjID
	   AND J.Status&0x088000FF=0x00800001 
	   AND J.ParentJobID IS NOT NULL
ELSE
	SELECT J.JobID,O.Name,J.MachineObjID,O.Status,J.Status&0xFF,J.ModificationTime
	  FROM dbo.Job J (NOLOCK),dbo.Object O (NOLOCK)
	 WHERE J.MachineObjID = O.ObjID
	   AND J.Status&0x088000FF=0x00800001 
	   AND J.ParentJobID IS NOT NULL
	   AND O.TypeID= dbo.fnGetMachTypeID(@machtype)
		
exec master..nqp_sp_done @pidx, @stime


GO


