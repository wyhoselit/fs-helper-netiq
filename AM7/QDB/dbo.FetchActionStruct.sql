IF OBJECT_ID ( 'dbo.FetchActionStruct', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchActionStruct]
GO





CREATE PROCEDURE [dbo].[FetchActionStruct] 
	@jobid int, 
	@actionidx int,
	@buildid varchar(20) OUT,
	@ksname varchar(256) OUT,
	@versid_action int OUT,
	@langid_action int OUT,
	@parampt int OUT,
	@param_len int OUT,
	@scriptpt int OUT,
	@script_len int OUT
WITH ENCRYPTION
AS
DECLARE @strict_scheme int
DECLARE @rc int
DECLARE @versid_childjob int
DECLARE @jobversid int
SET @versid_childjob = @versid_action

DECLARE @actid int, @pjobid int
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'FetchActionStruct', @pidx output, @stime output

SELECT @pjobid = ParentJobID, @jobversid = VersID
	FROM dbo.Job (NOLOCK)
	WHERE JobID = @jobid
	AND Status & 0x08000000=0
IF (@@ROWCOUNT<>1 OR @@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('FetchActionStruct: invalid jobid %d',18,-1,@jobid)
	RETURN -1
END

EXEC @rc = GetActionScheme @strict_scheme OUT, @jobid
IF (@rc <> 0 OR @@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RETURN -1
END

IF (@pjobid IS NULL)
BEGIN
	IF (@versid_childjob IS NULL OR @versid_childjob = 0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('FetchActionStruct: input @versid should not be NULL or 0 for jobid %d',18,-1,@jobid)
		RETURN -1
	
	END
	
	

	IF (@strict_scheme = 1) 
	BEGIN
		SELECT @actid = A.ActionID, @parampt = B.ParameterXMLPt, @ksname = A.ActionName, @versid_action = P.VersID
			FROM dbo.ActionTmpl A, dbo.Props B, dbo.ActionParentProperty P
			WHERE A.OwnerJobID = @jobid 
			AND A.ActionIdx = @actionidx 
			AND P.PropID = B.PropID
			AND P.ActionID = A.ActionID
			AND B.ReservedInteger2 = @versid_childjob
		IF (@@ROWCOUNT <>1) OR (@@ERROR <> 0)
		BEGIN
			exec master..nqp_sp_error @pidx
			RAISERROR('FetchActionStruct: select failed FROM dbo.ActionTmpl A, dbo.Props B, dbo.ActionParentProperty P; jobid %d',18,-1,@jobid)
			RETURN -1
		END
	END
	ELSE 
	BEGIN
		SELECT @actid = A.ActionID, @parampt = B.ParameterXMLPt, @ksname = A.ActionName 
			FROM dbo.ActionTmpl A, dbo.Props B, dbo.ActionParentProperty P
			WHERE A.OwnerJobID = @jobid 
			AND A.ActionIdx = @actionidx 
			AND P.PropID = B.PropID
			AND P.ActionID = A.ActionID
			AND P.VersID = @versid_childjob
		IF (@@ROWCOUNT <>1) OR (@@ERROR <> 0)
		BEGIN
			exec master..nqp_sp_error @pidx
			RAISERROR('FetchActionStruct: select failed FROM dbo.ActionTmpl A, dbo.Props B, dbo.ActionParentProperty P; jobid %d',18,-1,@jobid)
			RETURN -1
		END
	END
END


ELSE
BEGIN
	
	IF (@strict_scheme = 1)
	BEGIN
		SELECT  @actid = A.ActionID, 
			@parampt = B.ParameterXMLPt, 
			@ksname = A.ActionName, 
			@versid_action = S.VersID
			FROM dbo.ActionTmpl A, dbo.Props B, dbo.ActionBaseScript S
			WHERE A.OwnerJobID = @jobid 
			AND A.ActionID = S.ActionID
			AND A.ActionIdx = @actionidx 
			AND A.PropID = B.PropID
			
		IF (@@ROWCOUNT <>1) OR (@@ERROR <> 0)
		BEGIN
			exec master..nqp_sp_error @pidx
			RAISERROR('FetchActionStruct: (1) select failed FROM dbo.ActionTmpl A, dbo.Props B; jobid %d',18,-1,@jobid)
			RETURN -1
		END
	END

	
	ELSE
	BEGIN
		
		
		IF (@versid_action IS NULL OR @versid_action = 0)
		BEGIN
			SET @versid_action = @jobversid
		END
		ELSE IF (@jobversid <> @versid_action)
		BEGIN
			exec master..nqp_sp_error @pidx
			RAISERROR('FetchActionStruct: (Original action scheme) @versid_action (%d) is different from job versid (%d) for job %d',
				18,-1,@versid_action, @jobversid, @jobid)
			RETURN -1
		END

		SELECT @actid = A.ActionID, @parampt = B.ParameterXMLPt, @ksname = A.ActionName 
			FROM dbo.ActionTmpl A, dbo.Props B
			WHERE A.OwnerJobID = @jobid 
			AND A.ActionIdx = @actionidx 
			AND A.PropID = B.PropID
		IF (@@ROWCOUNT <>1) OR (@@ERROR <> 0)
		BEGIN
			exec master..nqp_sp_error @pidx
			RAISERROR('FetchActionStruct: (2) select failed FROM dbo.ActionTmpl A, dbo.Props B; jobid %d',18,-1,@jobid)
			RETURN -1
		END
	END
END


IF (@versid_action IS NULL)
BEGIN
	
	exec master..nqp_sp_error @pidx
	RAISERROR('FetchActionStruct: unexpected @versid_action being NULL.',18,-1)
	RETURN -1
END
ELSE
BEGIN
	SELECT @langid_action = LangID, @scriptpt = ActionScriptXMLPt FROM dbo.ActionBaseScript WHERE ActionID = @actid AND VersID = @versid_action
	IF (@@ROWCOUNT <>1 OR @@ERROR <> 0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('FetchActionStruct: 0 or multiple entries with ActionID = %d, VersID = %d',18,-1, @actid, @versid_action)
		RETURN -1
	END
END
SELECT @param_len = ISNULL(DATALENGTH(TextField),0) FROM dbo.TextPt WHERE TextPointerID = @parampt
IF (@@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('FetchActionStruct: select failed FROM TextPt @param_len; jobid %d',18,-1,@jobid)
	RETURN -1
END
SELECT @script_len = ISNULL(DATALENGTH(TextField),0) FROM dbo.TextPt WHERE TextPointerID = @scriptpt
IF (@@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('FetchActionStruct: select failed FROM TextPt @script_len; jobid %d',18,-1,@jobid)
	RETURN -1
END

SELECT @buildid = ISNULL(BuildID, '6.0')
	FROM dbo.KS (NOLOCK)
	WHERE Name = @ksname
	AND VersID = @versid_action

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


