IF OBJECT_ID ( 'dbo.uiChangeJobStatusBatch', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[uiChangeJobStatusBatch]
GO


CREATE PROCEDURE [dbo].[uiChangeJobStatusBatch]
	@cnt int,
	@jobid1  int, @status1  int, @origstatus1  int, @actualstatus1  int output,
	@jobid2  int, @status2  int, @origstatus2  int, @actualstatus2  int output,
	@jobid3  int, @status3  int, @origstatus3  int, @actualstatus3  int output,
	@jobid4  int, @status4  int, @origstatus4  int, @actualstatus4  int output,
	@jobid5  int, @status5  int, @origstatus5  int, @actualstatus5  int output,
	@jobid6  int, @status6  int, @origstatus6  int, @actualstatus6  int output,
	@jobid7  int, @status7  int, @origstatus7  int, @actualstatus7  int output,
	@jobid8  int, @status8  int, @origstatus8  int, @actualstatus8  int output,
	@jobid9  int, @status9  int, @origstatus9  int, @actualstatus9  int output,
	@jobid10 int, @status10 int, @origstatus10 int, @actualstatus10 int output,
	@jobid11 int, @status11 int, @origstatus11 int, @actualstatus11 int output,
	@jobid12 int, @status12 int, @origstatus12 int, @actualstatus12 int output,
	@jobid13 int, @status13 int, @origstatus13 int, @actualstatus13 int output,
	@jobid14 int, @status14 int, @origstatus14 int, @actualstatus14 int output,
	@jobid15 int, @status15 int, @origstatus15 int, @actualstatus15 int output,
	@jobid16 int, @status16 int, @origstatus16 int, @actualstatus16 int output,
	@jobid17 int, @status17 int, @origstatus17 int, @actualstatus17 int output,
	@jobid18 int, @status18 int, @origstatus18 int, @actualstatus18 int output,
	@jobid19 int, @status19 int, @origstatus19 int, @actualstatus19 int output,
	@jobid20 int, @status20 int, @origstatus20 int, @actualstatus20 int output,
	@accountName nvarchar(256) = ''
WITH ENCRYPTION
AS
DECLARE @pidx int, @stime int, @rc int
DECLARE @otrancount int
DECLARE @nq_debug int
DECLARE @batch    int
EXEC @rc = dbo.GetGlobalPref 9999 , @nq_debug output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN 
	RAISERROR('uiChangeJobStatusBatch: failed dbo.GetGlobalPref 9999.', 18, -1)
	SELECT @nq_debug = 0
END

IF (@cnt>20 OR @cnt<1)
	RETURN -1
exec master..nqp_sp_try 'uiChangeJobStatusBatch', @pidx output, @stime output

BEGIN TRANSACTION uiChangeJobStatusBatch
SAVE TRANSACTION uiChangeJobStatusBatch

SELECT @rc=0 FROM dbo.Job(TABLOCKX)




SELECT @batch = 0
 
EXEC @rc = dbo.uiChangeJobStatusEx @jobid1,@status1,@origstatus1,@actualstatus1 output,@batch, @accountName
IF (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
BEGIN
        SELECT @batch = 1
	IF (@nq_debug = 1)
	BEGIN
		SELECT @otrancount = @@trancount
		EXEC dbo.verifyJob @jobid1, 'uiChangeJobStatusBatch'
		IF (@otrancount <> 0 AND @@trancount = 0) 
		BEGIN
			ROLLBACK TRANSACTION uiChangeJobStatusBatch
			COMMIT TRANSACTION uiChangeJobStatusBatch
			EXEC master..nqp_sp_error @pidx
			RETURN -1
		END
	END
END

IF (@cnt > 1)
BEGIN
	EXEC @rc = dbo.uiChangeJobStatusEx @jobid2,@status2,@origstatus2,@actualstatus2 output,@batch, @accountName
	IF (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
                SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			SELECT @otrancount = @@trancount
			EXEC dbo.verifyJob @jobid2, 'uiChangeJobStatusBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION uiChangeJobStatusBatch
				COMMIT TRANSACTION uiChangeJobStatusBatch
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		END
	END
END

IF (@cnt > 2)
BEGIN
	EXEC @rc = dbo.uiChangeJobStatusEx @jobid3,@status3,@origstatus3,@actualstatus3 output,@batch, @accountName
	IF (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			SELECT @otrancount = @@trancount
			EXEC dbo.verifyJob @jobid3, 'uiChangeJobStatusBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION uiChangeJobStatusBatch
				COMMIT TRANSACTION uiChangeJobStatusBatch
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		END
	END
END

IF (@cnt > 3)
BEGIN
	EXEC @rc = dbo.uiChangeJobStatusEx @jobid4,@status4,@origstatus4,@actualstatus4 output,@batch, @accountName
	IF (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN 
			SELECT @otrancount = @@trancount
			EXEC dbo.verifyJob @jobid4, 'uiChangeJobStatusBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION uiChangeJobStatusBatch
				COMMIT TRANSACTION uiChangeJobStatusBatch
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		END
	END
END

IF (@cnt > 4)
BEGIN
	EXEC @rc = dbo.uiChangeJobStatusEx @jobid5,@status5,@origstatus5,@actualstatus5 output,@batch, @accountName
	IF (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			SELECT @otrancount = @@trancount
			EXEC dbo.verifyJob @jobid5, 'uiChangeJobStatusBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION uiChangeJobStatusBatch
				COMMIT TRANSACTION uiChangeJobStatusBatch
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		END
	END
END

IF (@cnt > 5)
BEGIN
	EXEC @rc = dbo.uiChangeJobStatusEx @jobid6,@status6,@origstatus6,@actualstatus6 output,@batch, @accountName
	IF (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			SELECT @otrancount = @@trancount
			EXEC dbo.verifyJob @jobid6, 'uiChangeJobStatusBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION uiChangeJobStatusBatch
				COMMIT TRANSACTION uiChangeJobStatusBatch
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		END
	END
END

IF (@cnt > 6)
BEGIN
	EXEC @rc = dbo.uiChangeJobStatusEx @jobid7,@status7,@origstatus7,@actualstatus7 output,@batch, @accountName
	IF (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			SELECT @otrancount = @@trancount
			EXEC dbo.verifyJob @jobid7, 'uiChangeJobStatusBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION uiChangeJobStatusBatch
				COMMIT TRANSACTION uiChangeJobStatusBatch
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		END
	END
END

IF (@cnt > 7)
BEGIN
	EXEC @rc = dbo.uiChangeJobStatusEx @jobid8,@status8,@origstatus8,@actualstatus8 output,@batch, @accountName
	IF (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			SELECT @otrancount = @@trancount
			EXEC dbo.verifyJob @jobid8, 'uiChangeJobStatusBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION uiChangeJobStatusBatch
				COMMIT TRANSACTION uiChangeJobStatusBatch
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		END
	END
END

IF (@cnt > 8)
BEGIN
	EXEC @rc = dbo.uiChangeJobStatusEx @jobid9,@status9,@origstatus9,@actualstatus9 output,@batch, @accountName
	IF (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			SELECT @otrancount = @@trancount
			EXEC dbo.verifyJob @jobid9, 'uiChangeJobStatusBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION uiChangeJobStatusBatch
				COMMIT TRANSACTION uiChangeJobStatusBatch
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		END
	END
END

IF (@cnt > 9)
BEGIN
	EXEC @rc = dbo.uiChangeJobStatusEx @jobid10,@status10,@origstatus10,@actualstatus10 output,@batch, @accountName
	IF  (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			SELECT @otrancount = @@trancount
			EXEC dbo.verifyJob @jobid10, 'uiChangeJobStatusBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION uiChangeJobStatusBatch
				COMMIT TRANSACTION uiChangeJobStatusBatch
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		END
	END
END

IF (@cnt > 10)
BEGIN
	EXEC @rc = dbo.uiChangeJobStatusEx @jobid11,@status11,@origstatus11,@actualstatus11 output,@batch, @accountName
	IF  (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			SELECT @otrancount = @@trancount
			EXEC dbo.verifyJob @jobid11, 'uiChangeJobStatusBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION uiChangeJobStatusBatch
				COMMIT TRANSACTION uiChangeJobStatusBatch
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		END
	END
END

IF (@cnt > 11)
BEGIN
	EXEC @rc = dbo.uiChangeJobStatusEx @jobid12,@status12,@origstatus12,@actualstatus12 output,@batch, @accountName
	IF  (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			SELECT @otrancount = @@trancount
			EXEC dbo.verifyJob @jobid12, 'uiChangeJobStatusBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION uiChangeJobStatusBatch
				COMMIT TRANSACTION uiChangeJobStatusBatch
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		END
	END
END

IF (@cnt > 12)
BEGIN
	EXEC @rc = dbo.uiChangeJobStatusEx @jobid13,@status13,@origstatus13,@actualstatus13 output,@batch, @accountName
	IF  (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			SELECT @otrancount = @@trancount
			EXEC dbo.verifyJob @jobid13, 'uiChangeJobStatusBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION uiChangeJobStatusBatch
				COMMIT TRANSACTION uiChangeJobStatusBatch
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		END
	END
END

IF (@cnt > 13)
BEGIN
	EXEC @rc = dbo.uiChangeJobStatusEx @jobid14,@status14,@origstatus14,@actualstatus14 output,@batch, @accountName
	IF  (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			SELECT @otrancount = @@trancount
			EXEC dbo.verifyJob @jobid14, 'uiChangeJobStatusBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION uiChangeJobStatusBatch
				COMMIT TRANSACTION uiChangeJobStatusBatch
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		END
	END
END

IF (@cnt > 14)
BEGIN
	EXEC @rc = dbo.uiChangeJobStatusEx @jobid15,@status15,@origstatus15,@actualstatus15 output,@batch, @accountName
	IF (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN	
			SELECT @otrancount = @@trancount
			EXEC dbo.verifyJob @jobid15, 'uiChangeJobStatusBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION uiChangeJobStatusBatch
				COMMIT TRANSACTION uiChangeJobStatusBatch
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		END
	END
END

IF (@cnt > 15) 
BEGIN
	EXEC @rc = dbo.uiChangeJobStatusEx @jobid16,@status16,@origstatus16,@actualstatus16 output,@batch, @accountName
	IF  (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			SELECT @otrancount = @@trancount
			EXEC dbo.verifyJob @jobid16, 'uiChangeJobStatusBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION uiChangeJobStatusBatch
				COMMIT TRANSACTION uiChangeJobStatusBatch
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		END
	END
END

IF (@cnt > 16)
BEGIN
	EXEC @rc = dbo.uiChangeJobStatusEx @jobid17,@status17,@origstatus17,@actualstatus17 output,@batch, @accountName
	IF  (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			SELECT @otrancount = @@trancount
			EXEC dbo.verifyJob @jobid17, 'uiChangeJobStatusBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION uiChangeJobStatusBatch
				COMMIT TRANSACTION uiChangeJobStatusBatch
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		END
	END
END

IF (@cnt > 17)
BEGIN
	EXEC @rc = dbo.uiChangeJobStatusEx @jobid18,@status18,@origstatus18,@actualstatus18 output,@batch, @accountName
	IF (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			SELECT @otrancount = @@trancount
			EXEC dbo.verifyJob @jobid18, 'uiChangeJobStatusBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION uiChangeJobStatusBatch
				COMMIT TRANSACTION uiChangeJobStatusBatch
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		END
	END
END

IF (@cnt > 18)
BEGIN
	EXEC @rc = dbo.uiChangeJobStatusEx @jobid19,@status19,@origstatus19,@actualstatus19 output,@batch, @accountName
	IF  (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			SELECT @otrancount = @@trancount
			EXEC dbo.verifyJob @jobid19, 'uiChangeJobStatusBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION uiChangeJobStatusBatch
				COMMIT TRANSACTION uiChangeJobStatusBatch
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		END
	END
END

IF (@cnt > 19)
BEGIN
	EXEC @rc = dbo.uiChangeJobStatusEx @jobid20,@status20,@origstatus20,@actualstatus20 output,@batch, @accountName
	IF  (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			SELECT @otrancount = @@trancount
			EXEC dbo.verifyJob @jobid20, 'uiChangeJobStatusBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION uiChangeJobStatusBatch
				COMMIT TRANSACTION uiChangeJobStatusBatch
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		END
	END
END

COMMIT TRANSACTION uiChangeJobStatusBatch
exec master..nqp_sp_done @pidx, @stime
RETURN 0 


GO


