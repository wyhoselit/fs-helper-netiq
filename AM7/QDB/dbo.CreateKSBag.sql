IF OBJECT_ID ( 'dbo.CreateKSBag', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateKSBag]
GO


CREATE PROCEDURE [dbo].[CreateKSBag]
	@name varchar(256),
	@status int,
	@platform int,
	@comment varchar(255),
	@iconid int,
	@virtualksid int OUTPUT
WITH ENCRYPTION
AS
DECLARE @mt int, @now int
DECLARE @ksgid int
DECLARE @jobid int
DECLARE @ksname varchar(256)
IF (@iconid IS NULL) OR (@iconid = 0)
	SELECT @iconid = 13 
EXEC master..nq_now @now out
EXEC master..nq_time @mt out
DECLARE @stime int, @pidx int

DECLARE @virksid int 

exec master..nqp_sp_try 'CreateKSBag', @pidx output, @stime output

SELECT @ksgid = 0


SELECT @virksid = VirtualKSID FROM dbo.VirtualKS Where Name = @name 
IF EXISTS(SELECT VirtualKSID FROM dbo.MonitoringPolicy WHERE VirtualKSID = @virksid)
BEGIN
     SELECT @virtualksid = @virksid
     RETURN 0
END 


BEGIN TRANSACTION CreateKSBag
SAVE TRANSACTION CreateKSBag

IF EXISTS (SELECT VirtualKSID FROM dbo.VirtualKS Where Name = @name)
BEGIN
        SELECT @ksgid = VirtualKSID FROM dbo.VirtualKS Where Name = @name
        DELETE dbo.VirtualKS Where VirtualKSID = @ksgid
        IF (@@ERROR<>0)
        BEGIN
		  ROLLBACK TRANSACTION CreateKSBag
		  COMMIT TRANSACTION CreateKSBag
		  RAISERROR('CreateKSBag:Delete ksg from VirtualKS failed.  %s',
				18,-1,@name)
		  exec master..nqp_sp_error @pidx
                  RETURN -1
        END
END
IF (@@ERROR<>0)
BEGIN
  ROLLBACK TRANSACTION CreateKSBag
  COMMIT TRANSACTION CreateKSBag
  RAISERROR('CreateKSBag: failed in IF EXISTS (SELECT Name FROM dbo.VirtualKS where Name = @name) for the bag %s',
		18,-1,@name)
  exec master..nqp_sp_error @pidx
  RETURN -1
END
IF (@platform IS NULL OR @platform = 0)
	SELECT @platform = 0xFFFFFFFF 
INSERT 	dbo.VirtualKS (Status,Platform,CreateTime, CreateUserID, Name, Comment, IconID, ModificationTime, VersID, LangID)
VALUES	(@status, @platform, @now, SUSER_SID(), @name, @comment, @iconid, @mt, 0, 0)
IF (@@ERROR<>0)
BEGIN
  ROLLBACK TRANSACTION CreateKSBag
  COMMIT TRANSACTION CreateKSBag
  RAISERROR('CreateKSBag: failed to create entry in VirtualKS for the bag %s',18,-1,@name)
	exec master..nqp_sp_error @pidx
  RETURN -1
END
SELECT @virtualksid = @@IDENTITY
IF (@@ERROR<>0)
BEGIN
  ROLLBACK TRANSACTION CreateKSBag
  COMMIT TRANSACTION CreateKSBag
  RAISERROR('CreateKSBag: failed to create kptype for the bag %s',18,-1,@name)
  exec master..nqp_sp_error @pidx
  RETURN -1
END

IF (@ksgid <> 0) 
BEGIN
   DECLARE ksgmember_cursor CURSOR For
   SELECT JobID, KSName 
          From dbo.Job 
          Where Charindex(Convert(varchar(20),@ksgid),KSName)<>0
   OPEN ksgmember_cursor
   FETCH NEXT FROM ksgmember_cursor INTO @jobid, @ksname
   WHILE (@@FETCH_STATUS = 0)
   BEGIN
        SELECT @ksname = Convert(varchar(20),@virtualksid) + 
        SubString(@ksname,Charindex(':',@ksname),256)
        Update dbo.Job 
                  Set KSName = @ksname 
                  WHERE JobID = @jobid
        IF (@@ERROR<>0)
        BEGIN
            ROLLBACK TRANSACTION CreateKSBag
            COMMIT TRANSACTION CreateKSBag
            RAISERROR('CreateKSBag: Update dbo.Job failed. jobid %d ks %s',18,-1,@jobid,@ksname)
            exec master..nqp_sp_error @pidx
            RETURN -1
        END
        FETCH NEXT FROM ksgmember_cursor INTO @jobid, @ksname
   END
   DEALLOCATE ksgmember_cursor
END 
COMMIT TRANSACTION CreateKSBag
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


