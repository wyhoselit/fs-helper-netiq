IF OBJECT_ID ( 'dbo.uiFetchChildJobFromJobBagCnt', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[uiFetchChildJobFromJobBagCnt]
GO


CREATE PROCEDURE [dbo].[uiFetchChildJobFromJobBagCnt]
	@bagid int,
	@machineobjid int
WITH ENCRYPTION
AS
DECLARE @rc int
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'uiFetchChildJobFromJobBagCnt', @pidx output, @stime output
SELECT @rc = COUNT(JobID)
 FROM dbo.Job (NOLOCK)
  WHERE VirtualJobID = @bagid
    AND MachineObjID = @machineobjid
	AND ParentJobID IS NOT NULL
	AND Status & 0x08000000 <> 0x08000000
exec master..nqp_sp_done @pidx, @stime
RETURN @rc


GO


