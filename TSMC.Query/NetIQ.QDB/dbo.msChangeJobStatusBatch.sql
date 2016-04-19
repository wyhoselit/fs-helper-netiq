IF OBJECT_ID ( 'dbo.msChangeJobStatusBatch', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[msChangeJobStatusBatch]
GO


CREATE PROCEDURE [dbo].[msChangeJobStatusBatch]
	@cnt int,
	@jobid1  int, @status1  int, @mt1 int,
	@jobid2  int, @status2  int, @mt2 int, 
	@jobid3  int, @status3  int, @mt3 int,
	@jobid4  int, @status4  int, @mt4 int,
	@jobid5  int, @status5  int, @mt5 int,
	@jobid6  int, @status6  int, @mt6 int, 
	@jobid7  int, @status7  int, @mt7 int, 
	@jobid8  int, @status8  int, @mt8 int, 
	@jobid9  int, @status9  int, @mt9 int, 
	@jobid10 int, @status10 int, @mt10 int,
	@jobid11 int, @status11 int, @mt11 int,
	@jobid12 int, @status12 int, @mt12 int,
	@jobid13 int, @status13 int, @mt13 int,
	@jobid14 int, @status14 int, @mt14 int,
	@jobid15 int, @status15 int, @mt15 int,
	@jobid16 int, @status16 int, @mt16 int,
	@jobid17 int, @status17 int, @mt17 int,
	@jobid18 int, @status18 int, @mt18 int,
	@jobid19 int, @status19 int, @mt19 int,
	@jobid20 int, @status20 int, @mt20 int
WITH ENCRYPTION
AS
DECLARE @pidx int, @stime int, @rc int, @oldstatus int, @valid int
DECLARE @batch int


SELECT @batch = 0
exec master..nqp_sp_try 'msChangeJobStatusBatch', @pidx output, @stime output
IF (@cnt>20 OR @cnt<1) 
BEGIN
	RAISERROR('msChangeJobStatusBatch: count is not valid: %d', 18, -1, @cnt)
	exec master..nqp_sp_error @pidx
	RETURN -1
END

DECLARE @nq_debug int
DECLARE @otrancount int
SELECT @otrancount = @@trancount

EXEC @rc = dbo.GetGlobalPref 9999 , @nq_debug output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN 
	RAISERROR('msChangeJobStatusBatch: failed dbo.GetGlobalPref 9999.', 18, -1)
	SELECT @nq_debug = 0
END

BEGIN TRANSACTION msChangeJobStatusBatch 
SAVE TRANSACTION msChangeJobStatusBatch

SELECT @rc=0 FROM dbo.Job(TABLOCKX)
EXEC @rc = dbo.msChangeJobStatusEx @jobid1,@status1, @mt1, @batch
IF  (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
BEGIN
	SELECT @batch = 1
	IF (@nq_debug = 1)
	BEGIN
		EXEC dbo.verifyJob @jobid1, 'msChangeJobStatusBatch'
		IF (@otrancount <> 0 AND @@trancount = 0) 
		BEGIN
			ROLLBACK TRANSACTION msChangeJobStatusBatch 
			COMMIT TRANSACTION msChangeJobStatusBatch 
			EXEC master..nqp_sp_error @pidx
			RETURN -1
		END
	End 
END

IF (@cnt > 1) 
BEGIN
	EXEC @rc = dbo.msChangeJobStatusEx @jobid2,@status2, @mt2, @batch
	IF  (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			EXEC dbo.verifyJob @jobid2, 'msChangeJobStatusBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION msChangeJobStatusBatch 
				COMMIT TRANSACTION msChangeJobStatusBatch 
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		End 
	END

END

IF (@cnt > 2) 
BEGIN
	EXEC @rc = dbo.msChangeJobStatusEx @jobid3,@status3, @mt3, @batch
	IF  (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			EXEC dbo.verifyJob @jobid3, 'msChangeJobStatusBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION msChangeJobStatusBatch 
				COMMIT TRANSACTION msChangeJobStatusBatch 
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		End 
	END
END

IF (@cnt > 3) 
BEGIN
	EXEC @rc = dbo.msChangeJobStatusEx @jobid4,@status4, @mt4, @batch
	IF  (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			EXEC dbo.verifyJob @jobid4, 'msChangeJobStatusBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION msChangeJobStatusBatch 
				COMMIT TRANSACTION msChangeJobStatusBatch 
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		End 
	END
END

IF (@cnt > 4) 
BEGIN
	EXEC @rc = dbo.msChangeJobStatusEx @jobid5,@status5, @mt5, @batch
	IF  (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			EXEC dbo.verifyJob @jobid5, 'msChangeJobStatusBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION msChangeJobStatusBatch 
				COMMIT TRANSACTION msChangeJobStatusBatch 
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		End 
	END
END

IF (@cnt > 5) 
BEGIN
	EXEC @rc = dbo.msChangeJobStatusEx @jobid6,@status6, @mt6, @batch
	IF  (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			EXEC dbo.verifyJob @jobid6, 'msChangeJobStatusBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION msChangeJobStatusBatch 
				COMMIT TRANSACTION msChangeJobStatusBatch 
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		End 
	END
END

IF (@cnt > 6) 
BEGIN
	EXEC @rc = dbo.msChangeJobStatusEx @jobid7,@status7, @mt7, @batch
	IF  (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			EXEC dbo.verifyJob @jobid7, 'msChangeJobStatusBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION msChangeJobStatusBatch 
				COMMIT TRANSACTION msChangeJobStatusBatch 
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		End 
	END
END

IF (@cnt > 7) 
BEGIN
	EXEC @rc = dbo.msChangeJobStatusEx @jobid8,@status8, @mt8, @batch
	IF  (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
             	BEGIN
			EXEC dbo.verifyJob @jobid8, 'msChangeJobStatusBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION msChangeJobStatusBatch 
				COMMIT TRANSACTION msChangeJobStatusBatch 
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		End 
	END
END

IF (@cnt > 8) 
BEGIN
	EXEC @rc = dbo.msChangeJobStatusEx @jobid9,@status9, @mt9, @batch
	IF  (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			EXEC dbo.verifyJob @jobid9, 'msChangeJobStatusBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION msChangeJobStatusBatch 
				COMMIT TRANSACTION msChangeJobStatusBatch 
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		End 
	END
END

IF (@cnt > 9) 
BEGIN
	EXEC @rc = dbo.msChangeJobStatusEx @jobid10,@status10, @mt10, @batch
	IF  (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			EXEC dbo.verifyJob @jobid10, 'msChangeJobStatusBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION msChangeJobStatusBatch 
				COMMIT TRANSACTION msChangeJobStatusBatch 
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		End 
	END
END

IF (@cnt > 10)
BEGIN
	EXEC @rc = dbo.msChangeJobStatusEx @jobid11,@status11, @mt11, @batch
	IF  (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			EXEC dbo.verifyJob @jobid11, 'msChangeJobStatusBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION msChangeJobStatusBatch 
				COMMIT TRANSACTION msChangeJobStatusBatch 
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		End 
	END
END

IF (@cnt > 11)
BEGIN
	EXEC @rc = dbo.msChangeJobStatusEx @jobid12,@status12, @mt12, @batch
	IF  (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			EXEC dbo.verifyJob @jobid12, 'msChangeJobStatusBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION msChangeJobStatusBatch 
				COMMIT TRANSACTION msChangeJobStatusBatch 
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		End 
	END
END

IF (@cnt > 12)
BEGIN
	EXEC @rc = dbo.msChangeJobStatusEx @jobid13,@status13, @mt13, @batch
	IF  (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			EXEC dbo.verifyJob @jobid13, 'msChangeJobStatusBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION msChangeJobStatusBatch 
				COMMIT TRANSACTION msChangeJobStatusBatch 
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		End 
	END
END

IF (@cnt > 13)
BEGIN
	EXEC @rc = dbo.msChangeJobStatusEx @jobid14,@status14, @mt14, @batch
	IF  (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			EXEC dbo.verifyJob @jobid14, 'msChangeJobStatusBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION msChangeJobStatusBatch 
				COMMIT TRANSACTION msChangeJobStatusBatch 
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		End 
	END
END

IF (@cnt > 14)
BEGIN
	EXEC @rc = dbo.msChangeJobStatusEx @jobid15,@status15, @mt15, @batch
	IF  (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			EXEC dbo.verifyJob @jobid15, 'msChangeJobStatusBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION msChangeJobStatusBatch 
				COMMIT TRANSACTION msChangeJobStatusBatch 
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		End 
	END
END

IF (@cnt > 15)
BEGIN
	EXEC @rc = dbo.msChangeJobStatusEx @jobid16,@status16, @mt16, @batch
	IF  (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			EXEC dbo.verifyJob @jobid16, 'msChangeJobStatusBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION msChangeJobStatusBatch 
				COMMIT TRANSACTION msChangeJobStatusBatch 
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		End 
	END
END

IF (@cnt > 16)
BEGIN
	EXEC @rc = dbo.msChangeJobStatusEx @jobid17,@status17, @mt17, @batch
	IF  (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			EXEC dbo.verifyJob @jobid17, 'msChangeJobStatusBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION msChangeJobStatusBatch 
				COMMIT TRANSACTION msChangeJobStatusBatch 
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		End 
	END
END

IF (@cnt > 17)
BEGIN
	EXEC @rc = dbo.msChangeJobStatusEx @jobid18,@status18, @mt18, @batch
	IF  (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			EXEC dbo.verifyJob @jobid18, 'msChangeJobStatusBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION msChangeJobStatusBatch 
				COMMIT TRANSACTION msChangeJobStatusBatch 
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		End 
	END
END

IF (@cnt > 18)
BEGIN
	EXEC @rc = dbo.msChangeJobStatusEx @jobid19,@status19, @mt19, @batch
	IF  (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			EXEC dbo.verifyJob @jobid19, 'msChangeJobStatusBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION msChangeJobStatusBatch 
				COMMIT TRANSACTION msChangeJobStatusBatch 
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		End 
	END
END

IF (@cnt > 19)
BEGIN
	EXEC @rc = dbo.msChangeJobStatusEx @jobid20,@status20, @mt20, @batch
	IF  (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			EXEC dbo.verifyJob @jobid20, 'msChangeJobStatusBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION msChangeJobStatusBatch 
				COMMIT TRANSACTION msChangeJobStatusBatch 
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		End 
	END
END

COMMIT TRANSACTION msChangeJobStatusBatch
exec master..nqp_sp_done @pidx, @stime
RETURN 0 


GO


