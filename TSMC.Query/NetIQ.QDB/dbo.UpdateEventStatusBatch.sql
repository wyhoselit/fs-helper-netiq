IF OBJECT_ID ( 'dbo.UpdateEventStatusBatch', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateEventStatusBatch]
GO


CREATE PROCEDURE [dbo].[UpdateEventStatusBatch]
	@cnt int,
	@eventid1  int, @status1  int, @origstatus1  int, @actualstatus1  int output,
	@eventid2  int, @status2  int, @origstatus2  int, @actualstatus2  int output,
	@eventid3  int, @status3  int, @origstatus3  int, @actualstatus3  int output,
	@eventid4  int, @status4  int, @origstatus4  int, @actualstatus4  int output,
	@eventid5  int, @status5  int, @origstatus5  int, @actualstatus5  int output,
	@eventid6  int, @status6  int, @origstatus6  int, @actualstatus6  int output,
	@eventid7  int, @status7  int, @origstatus7  int, @actualstatus7  int output,
	@eventid8  int, @status8  int, @origstatus8  int, @actualstatus8  int output,
	@eventid9  int, @status9  int, @origstatus9  int, @actualstatus9  int output,
	@eventid10 int, @status10 int, @origstatus10 int, @actualstatus10 int output,
	@eventid11 int, @status11 int, @origstatus11 int, @actualstatus11 int output,
	@eventid12 int, @status12 int, @origstatus12 int, @actualstatus12 int output,
	@eventid13 int, @status13 int, @origstatus13 int, @actualstatus13 int output,
	@eventid14 int, @status14 int, @origstatus14 int, @actualstatus14 int output,
	@eventid15 int, @status15 int, @origstatus15 int, @actualstatus15 int output,
	@eventid16 int, @status16 int, @origstatus16 int, @actualstatus16 int output,
	@eventid17 int, @status17 int, @origstatus17 int, @actualstatus17 int output,
	@eventid18 int, @status18 int, @origstatus18 int, @actualstatus18 int output,
	@eventid19 int, @status19 int, @origstatus19 int, @actualstatus19 int output,
	@eventid20 int, @status20 int, @origstatus20 int, @actualstatus20 int output,
	@accountName nvarchar(256) = ''
WITH ENCRYPTION
AS
DECLARE @pidx int, @stime int, @rc int
IF (@cnt>20 OR @cnt<1) RETURN -1
exec master..nqp_sp_try 'UpdateEventStatusBatch', @pidx output, @stime output

DECLARE @nq_debug int
DECLARE @batch int
EXEC @rc = dbo.GetGlobalPref 9999 , @nq_debug output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN 
	RAISERROR('failed dbo.GetGlobalPref 9999.', 18, -1)
	exec master..nqp_sp_error @pidx
	RETURN -1
END








SELECT @batch = 0 
EXEC @rc = dbo.UpdateEventStatusEx @eventid1,@status1,@origstatus1,@actualstatus1 output, @batch, @accountName
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	SELECT @batch = 1
	IF (@nq_debug = 1)
	    exec dbo.verifyEvent @eventid1, 'UpdateEventStatusBatch'
END

IF (@cnt > 1)
BEGIN
	EXEC @rc = dbo.UpdateEventStatusEx @eventid2,@status2,@origstatus2,@actualstatus2 output, @batch, @accountName
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
			exec dbo.verifyEvent @eventid2, 'UpdateEventStatusBatch'
	END
END

IF (@cnt > 2)
BEGIN
	EXEC @rc = dbo.UpdateEventStatusEx @eventid3,@status3,@origstatus3,@actualstatus3 output, @batch, @accountName
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
			exec dbo.verifyEvent @eventid3, 'UpdateEventStatusBatch'
	END
END

IF (@cnt > 3)
BEGIN
	EXEC @rc = dbo.UpdateEventStatusEx @eventid4,@status4,@origstatus4,@actualstatus4 output, @batch, @accountName
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
			exec dbo.verifyEvent @eventid4, 'UpdateEventStatusBatch'
	END
END

IF (@cnt > 4)
BEGIN
	EXEC @rc = dbo.UpdateEventStatusEx @eventid5,@status5,@origstatus5,@actualstatus5 output, @batch, @accountName
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1) 
			exec dbo.verifyEvent @eventid5, 'UpdateEventStatusBatch'
	END
END

IF (@cnt > 5)
BEGIN
	EXEC @rc = dbo.UpdateEventStatusEx @eventid6,@status6,@origstatus6,@actualstatus6 output, @batch, @accountName
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1) 
			exec dbo.verifyEvent @eventid6, 'UpdateEventStatusBatch'
	END
END

IF (@cnt > 6)
BEGIN
	EXEC @rc = dbo.UpdateEventStatusEx @eventid7,@status7,@origstatus7,@actualstatus7 output, @batch, @accountName
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
			exec dbo.verifyEvent @eventid7, 'UpdateEventStatusBatch'
	END
END

IF (@cnt > 7)
BEGIN
	EXEC @rc = dbo.UpdateEventStatusEx @eventid8,@status8,@origstatus8,@actualstatus8 output, @batch, @accountName
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
			exec dbo.verifyEvent @eventid8, 'UpdateEventStatusBatch'
	END
END

IF (@cnt > 8)
BEGIN
	EXEC @rc = dbo.UpdateEventStatusEx @eventid9,@status9,@origstatus9,@actualstatus9 output, @batch, @accountName
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		SELECT @batch = 1
	  	IF (@nq_debug = 1)
			exec dbo.verifyEvent @eventid9, 'UpdateEventStatusBatch'
	END
END

IF (@cnt > 9)
BEGIN
	EXEC @rc = dbo.UpdateEventStatusEx @eventid10,@status10,@origstatus10,@actualstatus10 output, @batch, @accountName
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
			exec dbo.verifyEvent @eventid10, 'UpdateEventStatusBatch'
	END
END

IF (@cnt > 10)
BEGIN
	EXEC @rc = dbo.UpdateEventStatusEx @eventid11,@status11,@origstatus11,@actualstatus11 output, @batch, @accountName
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
			exec dbo.verifyEvent @eventid11, 'UpdateEventStatusBatch'
	END
END

IF (@cnt > 11) 
BEGIN
	EXEC @rc = dbo.UpdateEventStatusEx @eventid12,@status12,@origstatus12,@actualstatus12 output, @batch, @accountName
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		exec dbo.verifyEvent @eventid12, 'UpdateEventStatusBatch'
	END
END

IF (@cnt > 12)
BEGIN
	EXEC @rc = dbo.UpdateEventStatusEx @eventid13,@status13,@origstatus13,@actualstatus13 output, @batch, @accountName
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
			exec dbo.verifyEvent @eventid13, 'UpdateEventStatusBatch'
	END
END

IF (@cnt > 13)
BEGIN
	EXEC @rc = dbo.UpdateEventStatusEx @eventid14,@status14,@origstatus14,@actualstatus14 output, @batch, @accountName
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
			exec dbo.verifyEvent @eventid14, 'UpdateEventStatusBatch'
	END
END

IF (@cnt > 14)
BEGIN
	EXEC @rc = dbo.UpdateEventStatusEx @eventid15,@status15,@origstatus15,@actualstatus15 output, @batch, @accountName
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
			exec dbo.verifyEvent @eventid15, 'UpdateEventStatusBatch'
	END
END

IF (@cnt > 15)
BEGIN
	EXEC @rc = dbo.UpdateEventStatusEx @eventid16,@status16,@origstatus16,@actualstatus16 output, @batch, @accountName
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
			exec dbo.verifyEvent @eventid16, 'UpdateEventStatusBatch'
	END
END

IF (@cnt > 16)
BEGIN
	EXEC @rc = dbo.UpdateEventStatusEx @eventid17,@status17,@origstatus17,@actualstatus17 output, @batch, @accountName
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
			exec dbo.verifyEvent @eventid17, 'UpdateEventStatusBatch'
	END
END

IF (@cnt > 17) 
BEGIN
	EXEC @rc = dbo.UpdateEventStatusEx @eventid18,@status18,@origstatus18,@actualstatus18 output, @batch, @accountName
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
			exec dbo.verifyEvent @eventid18, 'UpdateEventStatusBatch'
	END
END

IF (@cnt > 18)
BEGIN
	EXEC @rc = dbo.UpdateEventStatusEx @eventid19,@status19,@origstatus19,@actualstatus19 output, @batch, @accountName
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
			exec dbo.verifyEvent @eventid19, 'UpdateEventStatusBatch'
	END
END

IF (@cnt > 19)
BEGIN
	EXEC @rc = dbo.UpdateEventStatusEx @eventid20,@status20,@origstatus20,@actualstatus20 output, @batch, @accountName
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
			exec dbo.verifyEvent @eventid20, 'UpdateEventStatusBatch'
	END
END



exec master..nqp_sp_done @pidx, @stime
RETURN 0 


GO


