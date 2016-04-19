IF OBJECT_ID ( 'dbo.PollRunningInstallJob', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[PollRunningInstallJob]
GO


CREATE PROCEDURE [dbo].[PollRunningInstallJob]
WITH ENCRYPTION
AS
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'PollRunningInstallJob', @pidx output, @stime output

SELECT J.JobID,O.Name,J.MachineObjID,O.Status,J.Status
  FROM dbo.Job J ,dbo.Object O WITH (index=1)
  WHERE O.ObjID=J.MachineObjID AND J.Status&0x088000FF=0x00800001 AND O.Status&0x08000000=0

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


