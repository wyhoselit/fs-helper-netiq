IF OBJECT_ID ( 'dbo.FetchPendingJob', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchPendingJob]
GO


CREATE PROCEDURE [dbo].[FetchPendingJob]
WITH ENCRYPTION
AS
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'FetchPendingJob', @pidx output, @stime output


SELECT J.JobID,O.Name,J.MachineObjID,O.Status,J.Status
  FROM dbo.Job J,dbo.Object O (NOLOCK)
 WHERE J.MachineObjID=O.ObjID AND ((J.Status&0x08000002)=2 OR (J.Status&0x08000008)=8 OR (J.Status&0x08000020)=0x20) AND O.Status&0x08000000=0


exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


