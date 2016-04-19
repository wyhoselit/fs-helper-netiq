IF OBJECT_ID ( 'dbo.CreateKSHistory', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateKSHistory]
GO


CREATE PROCEDURE [dbo].[CreateKSHistory]
	@name varchar (256),
	@versid int
WITH ENCRYPTION
AS	
DECLARE @now int, @mt int, @pidx int, @stime int, @logid int, @ksid int, @sourceid int, 
		@buildid varchar(20), @w_typename varchar(30), @logcomment varchar(255)
EXEC master..nq_now @now output
EXEC master..nq_time @mt output
EXEC master..nqp_sp_try 'CreateKSHistory', @pidx output, @stime output

IF (@versid <> 0)
BEGIN
	SELECT @w_typename = 'CheckOut'
	SELECT @logcomment = 'CheckOut-DeleteKS'
	SELECT @ksid=KSID, @buildid=BuildID, @sourceid=SourceID 
		FROM dbo.KS (NOLOCK) WHERE Name = @name AND VersID = @versid
	IF (@@ROWCOUNT <> 1)
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateKSHistory: Fetching KS, invalid Name=%s, VersID=%d',18,-1,@name, @versid)
		RETURN -1
	END
END
ELSE 
BEGIN
	SELECT @w_typename = 'CheckIn'
	SELECT @logcomment = 'CheckIn-CreateKS'
	SET ROWCOUNT 1
	SELECT @ksid=KSID, @versid=VersID, @buildid=BuildID, @sourceid=SourceID
		FROM dbo.KS (NOLOCK) WHERE Name = @name order by KSID desc
	IF (@@ROWCOUNT <> 1)
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateKSHistory: Fetching KS, invalid Name=%s, VersID=%d',18,-1,@name, @versid)
		RETURN -1
	END
	SET ROWCOUNT 0
END

INSERT	dbo.KSHistory(KSID, Name, Operation, UserID, LogTime, VersID, BuildID, SourceID, LogComment, ModificationTime)
  VALUES(@ksid, @name, @w_typename, SUSER_SID(), @now, @versid, @buildid, @sourceid, @logcomment, @mt)
IF (@@ERROR<>0)
BEGIN
    exec master..nqp_sp_error @pidx
    RAISERROR('CreateKSHistory: failed to create KSHistory, Name=%s, VersID=%d',18,-1,@name, @versid)
    RETURN -1
END
SELECT @logid = @@IDENTITY

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


