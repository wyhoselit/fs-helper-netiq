IF OBJECT_ID ( 'dbo.CreateVirtualJob', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateVirtualJob]
GO


CREATE PROCEDURE [dbo].[CreateVirtualJob]
  @jobid int output,
  @jobname varchar(256),
  @status int,
  @objgroupid int = NULL
WITH ENCRYPTION
AS
DECLARE @mt int, @now int, @stime int, @pidx int

EXEC master..nqp_sp_try 'CreateVirtualJob', @pidx output, @stime output
EXEC master..nq_time @mt out
EXEC master..nq_now @now out

BEGIN TRANSACTION CreateVirtualJob
SAVE TRANSACTION CreateVirtualJob

INSERT INTO dbo.VirtualJob (Name, Status, ObjectGroupID, CreateUserID, CreationTime, ModificationTime)
 VALUES (@jobname, @status, @objgroupid, SUSER_ID(), @now, @mt)
IF (@@ERROR <> 0)
BEGIN
 ROLLBACK TRANSACTION CreateVirtualJob
 COMMIT TRANSACTION CreateVirtualJob
 EXEC master..nqp_sp_error @pidx
 RAISERROR('CreateVirtualJob: Failed to create virtual job %s', 18, -1, @jobname)
 RETURN -1
END

COMMIT TRANSACTION CreateVirtualJob
SELECT @jobid=@@IDENTITY

EXEC master..nqp_sp_done @pidx, @stime
RETURN 0


GO


