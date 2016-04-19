IF OBJECT_ID ( 'dbo.GetActionScheme', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetActionScheme]
GO


CREATE PROCEDURE [dbo].[GetActionScheme]
	@strict_scheme int OUT,
	@jobid int,
	@versid_job int = NULL,
	@actionidx int = NULL
WITH ENCRYPTION
AS
DECLARE @versid_childjob2 int



SET @strict_scheme = 1
IF NOT EXISTS (SELECT 1 FROM dbo.ActionTmpl WHERE OwnerJobID = @jobid)
BEGIN
	

	RETURN 0
END

DECLARE @pjobid int
SELECT @pjobid = ParentJobID FROM dbo.Job(NOLOCK) WHERE JobID=@jobid
IF (@@ERROR <> 0)
BEGIN
	RETURN 0
END

IF (@pjobid IS NULL) 
BEGIN
	
	SELECT @versid_childjob2 = MAX(ISNULL(P.ReservedInteger2,0))
		FROM dbo.ActionTmpl A, dbo.Props P, dbo.ActionParentProperty PP
		WHERE A.OwnerJobID = @jobid 
		AND A.ActionIdx= CASE WHEN (@actionidx IS NULL) THEN A.ActionIdx ELSE @actionidx END
		AND PP.PropID = P.PropID
		AND PP.ActionID = A.ActionID
	IF (@@ROWCOUNT = 0 OR @@ERROR <> 0)
	BEGIN
		RAISERROR('GetActionScheme: invalid jobid %d VersID %d @actionidx %d',10,-1,@jobid, @versid_job, @actionidx)
		RETURN 0
	END
	IF (@versid_childjob2 = 0)
	BEGIN
		

		SET @strict_scheme = 0
	END
	ELSE
	BEGIN
		

		SET @strict_scheme = 1
	END
END
ELSE 
BEGIN
	SELECT @versid_childjob2 = B.ReservedInteger2
		FROM dbo.ActionTmpl A, dbo.Props B
		WHERE A.OwnerJobID = @jobid 
		AND A.ActionIdx= CASE WHEN (@actionidx IS NULL) THEN A.ActionIdx ELSE @actionidx END
		AND A.PropID = B.PropID
	IF (@@ROWCOUNT = 0 OR @@ERROR <> 0)
	BEGIN
		RAISERROR('GetActionScheme: invalid jobid %d @actionidx %d',10,-1,@jobid, @actionidx)
		RETURN 0
	END
	IF (@versid_childjob2 IS NULL)
	BEGIN
		

		SET @strict_scheme = 0
	END
	ELSE
	BEGIN
		

		SET @strict_scheme = 1
	END

	IF (@versid_job IS NOT NULL AND @versid_childjob2 <> @versid_job)
	BEGIN
		RAISERROR('GetActionScheme: @versid_job %d is expected to be the same as @versid_childjob2 %d for jobid %d @actionidx %d',
			10,-1,@versid_job, @versid_childjob2, @jobid, @actionidx)
		RETURN 0
	END
END

RETURN 0


GO


