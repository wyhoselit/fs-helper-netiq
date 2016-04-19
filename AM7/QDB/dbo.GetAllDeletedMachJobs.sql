IF OBJECT_ID ( 'dbo.GetAllDeletedMachJobs', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetAllDeletedMachJobs]
GO




CREATE PROCEDURE [dbo].[GetAllDeletedMachJobs]
	@msname  varchar(128)
WITH ENCRYPTION
AS
DECLARE @pidx int, @stime int
exec master..nqp_sp_try 'GetAllDeletedMachJobs', @pidx output, @stime output



SELECT DISTINCT A.JobID, A.MachineName, A.MachID, A.MachStatus, A.JobStatus, B.ModificationTime
  FROM dbo.DeletedMachJob A (NOLOCK), dbo.Job B (NOLOCK)
 WHERE (PrimaryMS IS NULL OR PrimaryMS=@msname OR SecondaryMS=@msname)
 AND (A.JobID = B.JobID)

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


