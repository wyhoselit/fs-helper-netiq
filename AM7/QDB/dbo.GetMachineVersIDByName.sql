IF OBJECT_ID ( 'dbo.GetMachineVersIDByName', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetMachineVersIDByName]
GO


CREATE PROCEDURE [dbo].[GetMachineVersIDByName]
	@machinename varchar(128),
	@objid int output,
	@name varchar(128) output,
	@status int output,
	@version int output,
	@agentversion varchar(255) output
WITH ENCRYPTION
AS
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'GetMachineVersIDByName', @pidx output, @stime output

SELECT @objid = O.ObjID, @name = O.Name, @status = O.Status, @version = M.VersID
	, @agentversion = dbo.GetAgentVersionByMachineObjID (O.RootMachineObjID)  
 FROM dbo.Object O (NOLOCK), dbo.MCVersLang M (NOLOCK)
  WHERE O.ObjID = M.MCMachineObjID
   AND O.Name = @machinename
	AND O.TypeID in (Select TypeID From dbo.fnListAllMachineType(0)) 

   AND O.Status & 0x08000000 = 0
IF (@@ROWCOUNT <> 1 OR @@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('GetMachineVersIDByName: invalid machine name=%s',18,-1,@machinename)    
    RETURN -1
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


