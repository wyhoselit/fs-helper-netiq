IF OBJECT_ID ( 'dbo.PurgeArchiveEvent', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[PurgeArchiveEvent]
GO


CREATE PROCEDURE [dbo].[PurgeArchiveEvent]
WITH ENCRYPTION
AS
IF (NOT EXISTS (SELECT * FROM dbo.ArchiveEvent)) RETURN
DECLARE @g_archive int,
        @g_purgeeventconfig int, @g_purgeeventconfigval int,
        @cnt int, @lim int, @now int
DECLARE @stime int, @pidx int

exec master..nqp_sp_try 'PurgeArchiveEvent', @pidx output, @stime output

SELECT @g_archive=val FROM dbo.GlobalPref WHERE id=23 
SELECT @g_purgeeventconfig=val FROM dbo.GlobalPref WHERE id=26 
SELECT @g_purgeeventconfigval=val FROM dbo.GlobalPref WHERE id=27 

CREATE TABLE #t (id int)
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('PurgeArchiveEvent: failed to create #t',18,-1)
	RETURN -1
END

IF (@g_archive = 0)
BEGIN
	exec master..nqp_sp_done @pidx, @stime
	RETURN 0
END

IF (@g_purgeeventconfig = 0x1) 
BEGIN
	EXEC master..nq_now @now output

	INSERT #t (id)
		SELECT EventID FROM dbo.ArchiveEvent (NOLOCK)
		WHERE InsertTime <= @now - @g_purgeeventconfigval * 24 * 60 * 60
	IF (@@ERROR<>0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('PurgeArchiveEvent: failed to insert #t',18,-1)
		RETURN -1
	END
END
ELSE IF (@g_purgeeventconfig = 0x2) 
BEGIN
	SELECT @cnt = COUNT(EventID) FROM dbo.ArchiveEvent (NOLOCK)
	IF ((@cnt > @g_purgeeventconfigval) AND (@g_purgeeventconfigval <> -1))
	BEGIN
		SELECT @lim = @cnt - @g_purgeeventconfigval

		SET ROWCOUNT @lim
		INSERT #t (id) 
			 SELECT EventID FROM dbo.ArchiveEvent (NOLOCK) ORDER BY InsertTime ASC
		IF (@@ERROR<>0)
		BEGIN
			SET ROWCOUNT 0
			exec master..nqp_sp_error @pidx
			RAISERROR('PurgeArchiveEvent: failed to insert #t',18,-1)
			RETURN -1
		END
		SET ROWCOUNT 0
	END
END

IF (SELECT COUNT(*) FROM #t)> 0
BEGIN
	DELETE dbo.ArchiveEventDetail
		FROM #t 
		WHERE #t.id = dbo.ArchiveEventDetail.EventID
	IF (@@ERROR<>0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('PurgeArchiveEvent: failed to delete ArchiveEvent',18,-1)
		RETURN -1
	END

	DELETE dbo.ArchiveEvent
		FROM #t
		WHERE #t.id = dbo.ArchiveEvent.EventID
	IF (@@ERROR<>0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('PurgeArchiveEvent: failed to delete ArchiveEvent',18,-1)
		RETURN -1
	END
END

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


