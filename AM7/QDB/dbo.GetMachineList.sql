IF OBJECT_ID ( 'dbo.GetMachineList', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetMachineList]
GO


CREATE PROCEDURE [dbo].[GetMachineList]
WITH ENCRYPTION
AS


DECLARE @pidx int, @stime int
exec master..nqp_sp_try 'GetMachineList', @pidx output, @stime output
SELECT ObjID, Status, Name 
	FROM dbo.Object (NOLOCK) 
	WHERE TypeID IN (SELECT TypeID From dbo.fnListAllMachineType(0))


	AND Status&0x0C000000=0 
exec master..nqp_sp_done @pidx, @stime


GO


