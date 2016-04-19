IF OBJECT_ID ( 'dbo.DelOldAction', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[DelOldAction]
GO


CREATE PROCEDURE [dbo].[DelOldAction]
WITH ENCRYPTION
AS

DECLARE @t int, @now int, @ahid int
DECLARE @rc int
SELECT @t=val*3600 FROM dbo.GlobalPref WHERE id=15
IF (@@ERROR<>0)
BEGIN
	RAISERROR('DelOldAction: failed to get GlobalPref',18,-1)
	RETURN -1
END

IF (@t = 0 OR @t = -3600)
	RETURN 0
EXEC master..nq_now @now out
SELECT AHID INTO #oldah FROM dbo.ActionHistory WHERE (@now-ModificationTime>@t)
IF (@@ERROR<>0)
BEGIN
	RAISERROR('DelOldAction: failed to select into #oldah',18,-1)
	RETURN -1
END
IF (SELECT COUNT(*) FROM #oldah)=0
	RETURN 0
nextah:
SET ROWCOUNT 1
SELECT @ahid=AHID FROM #oldah
IF (@@ROWCOUNT<>0)
BEGIN
	SET ROWCOUNT 0
	EXEC @rc = dbo.DeleteActionHistory @ahid
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		RAISERROR('DelOldAction: failed to execute DeleteActionHistory for AHID = %d',18,-1,@ahid)
		RETURN -1
	END
	DELETE #oldah WHERE AHID=@ahid
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		RAISERROR('DelOldAction: failed to remove ActionHistory %d from #oldah',18,-1,@ahid)
		RETURN -1
	END
	GOTO nextah
END
SET ROWCOUNT 0
RETURN 0


GO


