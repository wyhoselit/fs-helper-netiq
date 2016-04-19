IF OBJECT_ID ( 'dbo.PollMachinesWithStatus', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[PollMachinesWithStatus]
GO


CREATE PROCEDURE [dbo].[PollMachinesWithStatus]
	@mt int,
	@status int
WITH ENCRYPTION
AS
DECLARE @objmt int
DECLARE @pidx int, @stime int
exec master..nqp_sp_try 'PollMachinesWithStatus', @pidx output, @stime output

SELECT @objmt=ins_upt FROM dbo.modtime (NOLOCK) WHERE tabid=3 
IF (@mt > @objmt)
BEGIN
 exec master..nqp_sp_done @pidx, @stime
 RETURN @objmt
END
IF (@mt>0)
BEGIN
	SELECT ObjID, Status, Name, ModificationTime
	
	  FROM dbo.Object (NOLOCK)
	  WHERE Status&@status <> 0 

	  AND Status&0x0C000000 = 0  
	AND TypeID in (SELECT TypeID from dbo.fnListAllMachineType(0) )

	  AND ModificationTime>=@mt
END
ELSE
BEGIN
	SELECT ObjID, Status, Name, ModificationTime
	
	  FROM dbo.Object (NOLOCK)
	  WHERE Status&@status <> 0 

	  AND Status&0x0C000000 = 0  
	AND TypeID in (SELECT TypeID from dbo.fnListAllMachineType(0) )

END
exec master..nqp_sp_done @pidx, @stime


GO


