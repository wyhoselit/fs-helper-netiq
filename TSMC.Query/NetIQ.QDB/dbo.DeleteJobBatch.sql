IF OBJECT_ID ( 'dbo.DeleteJobBatch', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[DeleteJobBatch]
GO


CREATE PROCEDURE [dbo].[DeleteJobBatch]
	@cnt int, @sql_logon_type int,
	@jobid1  int,
	@jobid2  int,
	@jobid3  int,
	@jobid4  int,
	@jobid5  int,
	@jobid6  int,
	@jobid7  int,
	@jobid8  int,
	@jobid9  int,
	@jobid10 int,
	@jobid11 int,
	@jobid12 int,
	@jobid13 int,
	@jobid14 int,
	@jobid15 int,
	@jobid16 int,
	@jobid17 int,
	@jobid18 int,
	@jobid19 int,
	@jobid20 int
WITH ENCRYPTION
AS
DECLARE @pidx int, @stime int, @rc int
DECLARE @otrancount int
DECLARE @nq_debug int
DECLARE @batch    int
EXEC @rc = dbo.GetGlobalPref 9999 , @nq_debug output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN 
	RAISERROR('DeleteJobBatch: failed dbo.GetGlobalPref 9999.', 18, -1)
	SELECT @nq_debug = 0
END
IF (@cnt>20 OR @cnt<1) RETURN -1
exec master..nqp_sp_try 'DeleteJobBatch', @pidx output, @stime output


BEGIN TRANSACTION DeleteJobBatch
SAVE TRANSACTION DeleteJobBatch
SELECT @rc=0 FROM dbo.Job(TABLOCKX) 




SELECT @batch = 0

EXEC @rc = dbo.DeleteJobEx @jobid1, @sql_logon_type, @batch
IF (@nq_debug = 1 AND (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0))
BEGIN
	SELECT @otrancount = @@trancount
	EXEC dbo.verifyJob @jobid1, 'DeleteJobBatch'
	IF (@otrancount <> 0 AND @@trancount = 0) 
	BEGIN
		ROLLBACK TRANSACTION DeleteJobBatch
		COMMIT TRANSACTION DeleteJobBatch
		EXEC master..nqp_sp_error @pidx
		RETURN -1
	END
END

IF (@cnt > 1)
BEGIN
	EXEC @rc = dbo.DeleteJobEx @jobid2, @sql_logon_type, @batch
	IF (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			SELECT @otrancount = @@trancount
			EXEC dbo.verifyJob @jobid2, 'DeleteJobBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION DeleteJobBatch
				COMMIT TRANSACTION DeleteJobBatch
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		END
	END
END

IF (@cnt > 2)
BEGIN
	EXEC @rc = dbo.DeleteJobEx @jobid3, @sql_logon_type, @batch
	IF  (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			SELECT @otrancount = @@trancount
			EXEC dbo.verifyJob @jobid3, 'DeleteJobBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION DeleteJobBatch
				COMMIT TRANSACTION DeleteJobBatch
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		END
	END
END
IF (@cnt > 3)
BEGIN
	EXEC @rc = dbo.DeleteJobEx @jobid4, @sql_logon_type, @batch
	IF (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			SELECT @otrancount = @@trancount
			EXEC dbo.verifyJob @jobid4, 'DeleteJobBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION DeleteJobBatch
				COMMIT TRANSACTION DeleteJobBatch
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		END
	END
END

IF (@cnt > 4)
BEGIN
	EXEC @rc = dbo.DeleteJobEx @jobid5, @sql_logon_type, @batch
	IF (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			SELECT @otrancount = @@trancount
			EXEC dbo.verifyJob @jobid5, 'DeleteJobBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION DeleteJobBatch
				COMMIT TRANSACTION DeleteJobBatch
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		END
	END
END

IF (@cnt > 5)
BEGIN
	EXEC @rc = dbo.DeleteJobEx @jobid6, @sql_logon_type, @batch
	IF (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			SELECT @otrancount = @@trancount
			EXEC dbo.verifyJob @jobid6, 'DeleteJobBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION DeleteJobBatch
				COMMIT TRANSACTION DeleteJobBatch
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		END
	END
END

IF (@cnt > 6)
BEGIN
	EXEC @rc = dbo.DeleteJobEx @jobid7, @sql_logon_type, @batch
	IF (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			SELECT @otrancount = @@trancount
			EXEC dbo.verifyJob @jobid7, 'DeleteJobBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION DeleteJobBatch
				COMMIT TRANSACTION DeleteJobBatch
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		END
	END
END

IF (@cnt > 7)
BEGIN
	EXEC @rc = dbo.DeleteJobEx @jobid8, @sql_logon_type, @batch
	IF (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			SELECT @otrancount = @@trancount
			EXEC dbo.verifyJob @jobid8, 'DeleteJobBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION DeleteJobBatch
				COMMIT TRANSACTION DeleteJobBatch
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		END
	END
END

IF (@cnt > 8)
BEGIN
	EXEC @rc = dbo.DeleteJobEx @jobid9, @sql_logon_type, @batch
	IF (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			SELECT @otrancount = @@trancount
			EXEC dbo.verifyJob @jobid9, 'DeleteJobBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION DeleteJobBatch
				COMMIT TRANSACTION DeleteJobBatch
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		END
	END
END

IF (@cnt > 9)
BEGIN
	EXEC @rc = dbo.DeleteJobEx @jobid10, @sql_logon_type, @batch
	IF (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			SELECT @otrancount = @@trancount
			EXEC dbo.verifyJob @jobid10, 'DeleteJobBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION DeleteJobBatch
				COMMIT TRANSACTION DeleteJobBatch
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		END
	END
END

IF (@cnt > 10)
BEGIN
	EXEC @rc = dbo.DeleteJobEx @jobid11, @sql_logon_type, @batch
	IF (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			SELECT @otrancount = @@trancount
			EXEC dbo.verifyJob @jobid11, 'DeleteJobBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION DeleteJobBatch
				COMMIT TRANSACTION DeleteJobBatch
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		END
	END
END

IF (@cnt > 11) 
BEGIN
	EXEC @rc = dbo.DeleteJobEx @jobid12, @sql_logon_type, @batch
	IF (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			SELECT @otrancount = @@trancount
			EXEC dbo.verifyJob @jobid12, 'DeleteJobBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION DeleteJobBatch
				COMMIT TRANSACTION DeleteJobBatch
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		END
	END
END

IF (@cnt > 12)
BEGIN
	EXEC @rc = dbo.DeleteJobEx @jobid13, @sql_logon_type, @batch
	IF (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			SELECT @otrancount = @@trancount
			EXEC dbo.verifyJob @jobid13, 'DeleteJobBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION DeleteJobBatch
				COMMIT TRANSACTION DeleteJobBatch
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		END
	END
END

IF (@cnt > 13)
BEGIN
	EXEC @rc = dbo.DeleteJobEx @jobid14, @sql_logon_type, @batch
	IF (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			SELECT @otrancount = @@trancount
			EXEC dbo.verifyJob @jobid14, 'DeleteJobBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION DeleteJobBatch
				COMMIT TRANSACTION DeleteJobBatch
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		END
	END
END

IF (@cnt > 14)
BEGIN
	EXEC @rc = dbo.DeleteJobEx @jobid15, @sql_logon_type, @batch
	IF (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			SELECT @otrancount = @@trancount
			EXEC dbo.verifyJob @jobid15, 'DeleteJobBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION DeleteJobBatch
				COMMIT TRANSACTION DeleteJobBatch
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		END
	END
END

IF (@cnt > 15)
BEGIN
	EXEC @rc = dbo.DeleteJobEx @jobid16, @sql_logon_type, @batch 
	IF (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			SELECT @otrancount = @@trancount
			EXEC dbo.verifyJob @jobid16, 'DeleteJobBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION DeleteJobBatch
				COMMIT TRANSACTION DeleteJobBatch
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		END
	END
END

IF (@cnt > 16)
BEGIN
	EXEC @rc = dbo.DeleteJobEx @jobid17, @sql_logon_type, @batch
	IF (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			SELECT @otrancount = @@trancount
			EXEC dbo.verifyJob @jobid17, 'DeleteJobBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION DeleteJobBatch
				COMMIT TRANSACTION DeleteJobBatch
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		END
	END
END

IF (@cnt > 17) 
BEGIN
	EXEC @rc = dbo.DeleteJobEx @jobid18, @sql_logon_type, @batch
	IF (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			SELECT @otrancount = @@trancount
			EXEC dbo.verifyJob @jobid18, 'DeleteJobBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION DeleteJobBatch
				COMMIT TRANSACTION DeleteJobBatch
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		END
	END
END

IF (@cnt > 18)
BEGIN
	EXEC @rc = dbo.DeleteJobEx @jobid19, @sql_logon_type, @batch
	IF (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			SELECT @otrancount = @@trancount
			EXEC dbo.verifyJob @jobid19, 'DeleteJobBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION DeleteJobBatch
				COMMIT TRANSACTION DeleteJobBatch
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		END
	END
END

IF (@cnt > 19)
BEGIN
	EXEC @rc = dbo.DeleteJobEx @jobid20, @sql_logon_type, @batch
	IF (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		SELECT @batch = 1
		IF (@nq_debug = 1)
		BEGIN
			SELECT @otrancount = @@trancount
			EXEC dbo.verifyJob @jobid20, 'DeleteJobBatch'
			IF (@otrancount <> 0 AND @@trancount = 0) 
			BEGIN
				ROLLBACK TRANSACTION DeleteJobBatch
				COMMIT TRANSACTION DeleteJobBatch
				EXEC master..nqp_sp_error @pidx
				RETURN -1
			END
		END
	END
END

COMMIT TRANSACTION DeleteJobBatch
exec master..nqp_sp_done @pidx, @stime
RETURN 0 


GO


