IF OBJECT_ID ( 'dbo.MPex_RestartJob', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[MPex_RestartJob]
GO


CREATE PROCEDURE [dbo].[MPex_RestartJob]
WITH ENCRYPTION
AS
BEGIN
	DECLARE @pidx int,@stime int,@rc int,@nret int,@s int
	DECLARE @t TABLE(id int not null identity(1,1),jobid int not null,oldstatus int not null,newstatus int not null, primary key(id))
	DECLARE @count int,@index int,@jobid int,@oldstat int,@newstat int,@actstat int
	SET NOCOUNT ON
	EXEC master..nqp_sp_try 'MPex_GetDelta', @pidx output, @stime output
	SELECT @nret = 0
	SELECT @s = 0x00000008
	INSERT @t (jobid,oldstatus,newstatus)
		SELECT B.JobID,B.Status,@s  FROM
			(SELECT entityid AS JobID,
				dbo.MPex_fnRestartJob(dbo.MPex_fnGetRowStamp(propname,proptype,objid),valuestamp) AS 'DoRestart'
				FROM ParameterOverrides
				WHERE entitytype = dbo.MPex_fnGetEntityType(N'Job') AND (parentjobid IS NOT NULL) AND
					(ismsaction = 0) 
					AND (status & dbo.MPex_fnGetOverrideStatusFromName(N'OVERRIDE_STATUS_DELETED') = 0)) AS A
			INNER JOIN Job AS B
			ON A.JobID = B.JobID AND (B.Status & 0x00000001 <> 0)
			AND A.DoRestart = 1
	SELECT @count = COUNT(*) FROM @t
	SELECT @index = 1
	IF (@count IS NOT NULL)
	BEGIN
		WHILE (@index <= @count)
		BEGIN
			SELECT @jobid = jobid,@oldstat = oldstatus,@newstat = newstatus from @t
				WHERE id = @index
			update dbo.Job
				set Status = Status |(CASE WHEN (Status&1=1) THEN 0x10000000 ELSE 0 END)
			where JobID = @jobid
			EXEC @rc = uiChangeJobStatusEx @jobid,@newstat,-1,@actstat OUTPUT,0
			IF (@rc <> 0)
			BEGIN
				SELECT @nret = -1
				BREAK
			END
			SELECT @index = @index + 1
		END
	END
	RETURN @nret
END


GO


