IF OBJECT_ID ( 'dbo.set_parentjobrecountstatus', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[set_parentjobrecountstatus]
GO


CREATE Procedure [dbo].[set_parentjobrecountstatus]
	@parentjobid int,
	@setflag     int = 1    
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @mt int




DECLARE @Error int, @RowCount int 
SELECT @Error=0, @RowCount = 0



IF (@setflag = 1)
BEGIN
	Update dbo.Job Set Status = Status | 0x00000800 where JobID = @parentjobid
	
	SELECT @Error = @@ERROR, @RowCount = @@RowCount

	IF (@RowCount = 0)
	BEGIN
		RAISERROR('set_parentjobrecountstatus: no records update for JobID %d', 18, -1, @parentjobid)
		RETURN -1
	END

	

	IF (@Error<>0)
   	BEGIN
		RAISERROR('set_parentjobrecountstatus: failed to set recount status for JobID %d', 18, -1, @parentjobid)
		RETURN -1
	END
	
	
END 
Else
BEGIN
	Update dbo.Job Set Status = Status ^ 0x00000800 where JobID = @parentjobid
	
	SELECT @Error = @@ERROR, @RowCount = @@RowCount

	IF (@RowCount = 0)
	BEGIN
		RAISERROR('set_parentjobrecountstatus: no records update for JobID %d', 18, -1, @parentjobid)
		RETURN -1
	END

	

	IF (@Error<>0)
   	BEGIN
		RAISERROR('set_parentjobrecountstatus: failed to unset recount status for JobID %d', 18, -1, @parentjobid)
		RETURN -1
	END
	
END
exec master..nq_time @mt out

UPDATE dbo.modtime
	SET id = 1,
	    ins_upt = @mt
	WHERE tabid = 1005
RETURN 0


GO


