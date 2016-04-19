IF OBJECT_ID ( 'dbo.RemoveDeletedMachJobs', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[RemoveDeletedMachJobs]
GO


CREATE PROCEDURE [dbo].[RemoveDeletedMachJobs]
	@cnt int,
	@mach1  int,
	@mach2  int,
	@mach3  int,
	@mach4  int,
	@mach5  int
WITH ENCRYPTION
AS
DECLARE @pidx int, @stime int, @rc int

IF (@cnt>10 OR @cnt<1) RETURN -1
exec master..nqp_sp_try 'RemoveDeletedMachJobs', @pidx output, @stime output

BEGIN TRANSACTION RemoveDeletedMachJobs
SAVE TRANSACTION RemoveDeletedMachJobs

SELECT @rc=0 FROM dbo.DeletedMachJob(TABLOCKX)
DELETE dbo.DeletedMachJob WHERE MachID = @mach1

IF (@cnt > 1)
	DELETE dbo.DeletedMachJob WHERE MachID = @mach2
IF (@cnt > 2)
	DELETE dbo.DeletedMachJob WHERE MachID = @mach3
IF (@cnt > 3)
	DELETE dbo.DeletedMachJob WHERE MachID = @mach4
IF (@cnt > 4)
	DELETE dbo.DeletedMachJob WHERE MachID = @mach5

COMMIT TRANSACTION RemoveDeletedMachJobs
exec master..nqp_sp_done @pidx, @stime
RETURN @rc


GO


