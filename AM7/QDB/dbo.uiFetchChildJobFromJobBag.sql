IF OBJECT_ID ( 'dbo.uiFetchChildJobFromJobBag', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[uiFetchChildJobFromJobBag]
GO


CREATE PROCEDURE [dbo].[uiFetchChildJobFromJobBag]
     @bagid int,
     @machineobjid int
WITH ENCRYPTION
AS
  SET NOCOUNT ON
  DECLARE @stime int, @pidx int
  exec master..nqp_sp_try 'uiFetchChildJobFromJobBag', @pidx output, @stime output
  SELECT JobID
   FROM dbo.Job (NOLOCK)
    WHERE VirtualJobID = @bagid
     AND MachineObjID = @machineobjid
	 AND ParentJobID IS NOT NULL
	 AND Status & 0x08000000 <> 0x08000000
  exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


