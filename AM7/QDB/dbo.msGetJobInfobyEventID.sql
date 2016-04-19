IF OBJECT_ID ( 'dbo.msGetJobInfobyEventID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[msGetJobInfobyEventID]
GO


CREATE PROCEDURE [dbo].[msGetJobInfobyEventID]
	@eventid int 
WITH ENCRYPTION
AS
DECLARE @pidx int, @stime int, @machineobjid int
exec master..nqp_sp_try 'msGetJobInfobyEventID', @pidx output, @stime output

SELECT J.MachineName,J.MachineObjID,J.KPName
  FROM dbo.Event J (NOLOCK),dbo.Object O (NOLOCK)
 WHERE J.EventID = @eventid
   AND J.MachineObjID = O.ObjID 
   AND J.Status&0x08000000=0
   AND J.ParentEventID IS NOT NULL

IF (@@ERROR <> 0 OR @@ROWCOUNT <> 1)
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR('msGetJobInfobyJobID: Invalid eventid %d', 18, -1, @eventid)
  RETURN -1
END

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


