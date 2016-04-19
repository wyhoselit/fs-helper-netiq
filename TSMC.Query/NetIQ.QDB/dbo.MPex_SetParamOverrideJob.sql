IF OBJECT_ID ( 'dbo.MPex_SetParamOverrideJob', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[MPex_SetParamOverrideJob]
GO


CREATE PROCEDURE [dbo].[MPex_SetParamOverrideJob] @jobid int,@versid int,
		@actionkp varchar(256) = NULL,@propname nvarchar(40),
		@proptype nvarchar(100),
		@paramindex int,	@firstone int = 0 
WITH ENCRYPTION
AS
BEGIN
SET NOCOUNT ON
DECLARE @stime int, @pidx int,@rc int,@ksname varchar(256)
DECLARE @etype int ,@parentjobid int,@objid int
EXEC master..nqp_sp_try 'MPex_SetParamOverrideJob', @pidx output, @stime output

SELECT @etype = dbo.MPex_fnGetEntityType(N'JOB')

IF (@actionkp IS NULL)
	SELECT @actionkp = ''

SELECT @parentjobid = ParentJobID , @objid = MachineObjID, @ksname = KSName from dbo.Job WHERE JobID = @jobid
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('MPex_SetParamOverrideJob: Failed to do select for parentjob and machineid, jobid = %d',
			18,-1,@jobid)
	RETURN -1
END

BEGIN TRANSACTION
IF (@firstone = 1)
BEGIN
	
	EXECUTE @rc = MPex_DeleteParamOverrides @jobid,@versid,@etype
	IF (@rc <> 0)
	BEGIN
		ROLLBACK TRANSACTION
		RAISERROR('MPex_SetParamOverrideKS: Failed to delete old entries job id %d',18,-1,
					@jobid)
		RETURN -1
	END
END
ELSE
BEGIN
	IF (@firstone = 2)
	BEGIN
		
		UPDATE dbo.ParameterOverrides SET
				status = status | 
						dbo.MPex_fnGetOverrideStatusFromName(N'OVERRIDE_STATUS_DELETED')		
		WHERE
			entitytype = dbo.MPex_fnGetEntityType(N'Job') AND
			entityid = @jobid AND versid = @versid AND
			(status & dbo.MPex_fnGetOverrideStatusFromName(N'OVERRIDE_STATUS_DELETED') = 0)
			AND actionkp = ''
	END
	ELSE
	BEGIN
		IF (@firstone = 3)
		BEGIN
			
			UPDATE dbo.ParameterOverrides SET
				status = status | 
						dbo.MPex_fnGetOverrideStatusFromName(N'OVERRIDE_STATUS_DELETED')		
		WHERE
			entitytype = dbo.MPex_fnGetEntityType(N'Job') AND
			entityid = @jobid AND versid = @versid AND
			(status & dbo.MPex_fnGetOverrideStatusFromName(N'OVERRIDE_STATUS_DELETED') = 0)
			AND actionkp != ''
		END
	END
END

IF (@propname IS NOT NULL) 
BEGIN

	INSERT INTO dbo.ParameterOverrides(entityid,versid,entitytype,actionkp,ksname,propname,
		proptype,objid,status,valuestamp,parentjobid,paramindex,ksgname)
		VALUES (@jobid,@versid,@etype,@actionkp,@ksname,@propname,@proptype,@objid,
				0,NULL,@parentjobid,@paramindex,NULL)
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION
		RAISERROR('MPex_SetParamOverrideKS: Failed to insert entry for KS id %d, parameter index %d',18,-1,
				@jobid,@paramindex)
		RETURN -1
	END
END
COMMIT TRANSACTION
exec master..nqp_sp_done @pidx
RETURN 0
END


GO


