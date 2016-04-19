IF OBJECT_ID ( 'dbo.UpdateCCDynamicView', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateCCDynamicView]
GO





CREATE PROCEDURE [dbo].[UpdateCCDynamicView]
    @viewid   int,
    @sqltextpointerid int
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @rc     int
DECLARE @now    int
DECLARE @stime	int
DECLARE @pidx	int
DECLARE @myerror	int
DECLARE @myrowcount	int
DECLARE @ruleid     int

IF NOT EXISTS (SELECT 1 FROM dbo.Views WHERE ViewID = @viewid AND Name like '<%>')
BEGIN
    RAISERROR('UpdateCCDynamicView: expecting a CC dynamic view, @viewid %d',18,-1,@ruleid,@viewid)
    RETURN -1
END

exec master..nqp_sp_try 'UpdateCCDynamicView', @pidx output, @stime output
EXEC master..nq_now @now out
SET @rc = 0


SELECT @ruleid = q.RuleID
    FROM dbo.Query q JOIN dbo.Rules r ON q.RuleID = r.RuleID
    WHERE q.ViewID = @viewid
SELECT @myrowcount = @@ROWCOUNT, @myerror = @@ERROR
IF @myerror <> 0
BEGIN
    RAISERROR('UpdateCCDynamicView: could not SELECT @ruleid = RuldID..., @viewid %d',18,-1,@viewid)
    RETURN -1
END
ELSE IF @myrowcount <> 1
BEGIN
    RAISERROR('UpdateCCDynamicView: expecting return exactly 1 (not %d) row, @viewid %d',18,-1,@myrowcount,@viewid)
    RETURN -1
END

BEGIN TRANSACTION UpdateCCDynamicView
SAVE  TRANSACTION UpdateCCDynamicView

UPDATE dbo.Rules
    SET CreateTime = @now,		
    CreateUserID = SUSER_SID(),	
    SQLTextPointerID = @sqltextpointerid
    
    
    WHERE RuleID=@ruleid
IF (@@ERROR<>0)
BEGIN
    ROLLBACK TRANSACTION UpdateCCDynamicView
    exec master..nqp_sp_error @pidx
    RAISERROR('UpdateCCDynamicView: failed to update Rules, ruleid %d, @viewid %d',18,-1,@ruleid,@viewid)
    RETURN -1
END


UPDATE dbo.Views
    SET Status = Status | 0x2
    WHERE ViewID = @viewid
IF (@@ERROR<>0)
BEGIN
    ROLLBACK TRANSACTION UpdateCCDynamicView
    exec master..nqp_sp_error @pidx
    RAISERROR('UpdateCCDynamicView: failed to update Views (%d)',18,-1,@viewid)
    RETURN -1
END

COMMIT TRANSACTION UpdateCCDynamicView
exec master..nqp_sp_done @pidx, @stime

RETURN 0


GO


