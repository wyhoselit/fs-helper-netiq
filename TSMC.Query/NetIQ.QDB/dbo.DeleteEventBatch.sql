IF OBJECT_ID ( 'dbo.DeleteEventBatch', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[DeleteEventBatch]
GO


CREATE PROCEDURE [dbo].[DeleteEventBatch]
	@cnt int,
	@eventid1  int,
	@eventid2  int,
	@eventid3  int,
	@eventid4  int,
	@eventid5  int,
	@eventid6  int,
	@eventid7  int,
	@eventid8  int,
	@eventid9  int,
	@eventid10 int,
	@eventid11 int,
	@eventid12 int,
	@eventid13 int,
	@eventid14 int,
	@eventid15 int,
	@eventid16 int,
	@eventid17 int,
	@eventid18 int,
	@eventid19 int,
	@eventid20 int
WITH ENCRYPTION
AS
DECLARE @pidx int, @stime int, @rc int
IF (@cnt>20 OR @cnt<1) RETURN -1
exec master..nqp_sp_try 'DeleteEventBatch', @pidx output, @stime output









DECLARE @nq_debug int
DECLARE @batch    int
EXEC @rc = dbo.GetGlobalPref 9999 , @nq_debug output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN 
	RAISERROR('failed dbo.GetGlobalPref 9999.', 18, -1)
	exec master..nqp_sp_error @pidx
	RETURN -1
END


SELECT @batch = 0

IF (@cnt > 0)
BEGIN
	EXEC @rc = dbo.DeleteEventEx @eventid1, @batch
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN 
		SELECT @batch = 1
		IF (@nq_debug = 1)
			EXEC dbo.verifyEvent @eventid1, 'DeleteEventBatch'
	END
END

IF (@cnt > 1)
BEGIN
	EXEC @rc = dbo.DeleteEventEx @eventid2, @batch
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN 
		SELECT @batch = 1		
		IF (@nq_debug = 1)
			EXEC dbo.verifyEvent @eventid2, 'DeleteEventBatch'
	END
END
IF (@cnt > 2)
BEGIN
	EXEC @rc = dbo.DeleteEventEx @eventid3, @batch
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN 
		SELECT @batch = 1
		IF (@nq_debug = 1)
			EXEC dbo.verifyEvent @eventid3, 'DeleteEventBatch'
	END
END
IF (@cnt > 3)
BEGIN
	EXEC @rc = dbo.DeleteEventEx @eventid4, @batch
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN 
		SELECT @batch = 1
		IF (@nq_debug = 1)
			EXEC dbo.verifyEvent @eventid4, 'DeleteEventBatch'
	END
END
IF (@cnt > 4)
BEGIN
	EXEC @rc = dbo.DeleteEventEx @eventid5, @batch
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN 
		SELECT @batch = 1
		IF (@nq_debug = 1)
			EXEC dbo.verifyEvent @eventid5, 'DeleteEventBatch'
	END
END
IF (@cnt > 5)
BEGIN
	EXEC @rc = dbo.DeleteEventEx @eventid6, @batch
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN 
		SELECT @batch = 1
		IF (@nq_debug = 1)
			EXEC dbo.verifyEvent @eventid6, 'DeleteEventBatch'
	END
END
IF (@cnt > 6)
BEGIN
	EXEC @rc = dbo.DeleteEventEx @eventid7, @batch
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN 
		SELECT @batch = 1
		IF (@nq_debug = 1)
			EXEC dbo.verifyEvent @eventid7, 'DeleteEventBatch'
	END
END
IF (@cnt > 7) 
BEGIN
	EXEC @rc = dbo.DeleteEventEx @eventid8, @batch
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN 
		SELECT @batch = 1
		IF (@nq_debug = 1)
			EXEC dbo.verifyEvent @eventid8, 'DeleteEventBatch'
	END
END
IF (@cnt > 8)
BEGIN
	EXEC @rc = dbo.DeleteEventEx @eventid9, @batch
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN 
		SELECT @batch = 1
		IF (@nq_debug = 1)
			EXEC dbo.verifyEvent @eventid9, 'DeleteEventBatch'
	END
END
IF (@cnt > 9)
BEGIN
	EXEC @rc = dbo.DeleteEventEx @eventid10, @batch
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN 
		SELECT @batch = 1
		IF (@nq_debug = 1)
			EXEC dbo.verifyEvent @eventid10, 'DeleteEventBatch'
	END
END
IF (@cnt > 10)
BEGIN
	EXEC @rc = dbo.DeleteEventEx @eventid11, @batch
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN 
		SELECT @batch = 1
		IF (@nq_debug = 1)
			EXEC dbo.verifyEvent @eventid11, 'DeleteEventBatch'
	END
END
IF (@cnt > 11) 
BEGIN
	EXEC @rc = dbo.DeleteEventEx @eventid12, @batch
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN 
		SELECT @batch = 1
		IF (@nq_debug = 1)
			EXEC dbo.verifyEvent @eventid12, 'DeleteEventBatch'
	END
END
IF (@cnt > 12)
BEGIN
	EXEC @rc = dbo.DeleteEventEx @eventid13, @batch
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN 
		SELECT @batch = 1	
		IF (@nq_debug = 1)
			EXEC dbo.verifyEvent @eventid13, 'DeleteEventBatch'
	END
END
IF (@cnt > 13)
BEGIN
	EXEC @rc = dbo.DeleteEventEx @eventid14, @batch
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN 
		SELECT @batch = 1
		IF (@nq_debug = 1)
			EXEC dbo.verifyEvent @eventid14, 'DeleteEventBatch'
	END
END
IF (@cnt > 14)
BEGIN
	EXEC @rc = dbo.DeleteEventEx @eventid15, @batch
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN 
		SELECT @batch = 1
		IF (@nq_debug = 1)
			EXEC dbo.verifyEvent @eventid15, 'DeleteEventBatch'
	END
END
IF (@cnt > 15)
BEGIN
	EXEC @rc = dbo.DeleteEventEx @eventid16, @batch
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN 
		SELECT @batch = 1
		IF (@nq_debug = 1)
			EXEC dbo.verifyEvent @eventid16, 'DeleteEventBatch'
	END
END
IF (@cnt > 16)
BEGIN
	EXEC @rc = dbo.DeleteEventEx @eventid17, @batch
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		SELECT @batch = 1 
		IF (@nq_debug = 1)
			EXEC dbo.verifyEvent @eventid17, 'DeleteEventBatch'
	END
END
IF (@cnt > 17) 
BEGIN
	EXEC @rc = dbo.DeleteEventEx @eventid18, @batch
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN 
		SELECT @batch = 1
		IF (@nq_debug = 1)
			EXEC dbo.verifyEvent @eventid18, 'DeleteEventBatch'
	END
END
IF (@cnt > 18)
BEGIN
	EXEC @rc = dbo.DeleteEventEx @eventid19, @batch
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN 
		SELECT @batch = 1
		IF (@nq_debug = 1)
			EXEC dbo.verifyEvent @eventid19, 'DeleteEventBatch'
	END
END
IF (@cnt > 19)
BEGIN
	EXEC @rc = dbo.DeleteEventEx @eventid20, @batch
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN 
		SELECT @batch = 1
		IF (@nq_debug = 1)
			EXEC dbo.verifyEvent @eventid20, 'DeleteEventBatch'
	END
END


exec master..nqp_sp_done @pidx, @stime
RETURN 0 


GO


