IF OBJECT_ID ( 'dbo.DeleteCCDynamicView', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[DeleteCCDynamicView]
GO





CREATE PROCEDURE [dbo].[DeleteCCDynamicView]
    @localmgid    int,
    @viewid       int
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @rc	int
DECLARE @stime	int
DECLARE @pidx	int
DECLARE @myerror	int
DECLARE @myrowcount	int

exec master..nqp_sp_try 'DeleteCCDynamicView', @pidx output, @stime output
SET @rc = 0

BEGIN TRANSACTION


declare @rootobjid int
declare @mapid int
declare @viewtype nvarchar(40)
declare @length    int
DECLARE @viewname    nvarchar(20)



IF EXISTS (
    SELECT 1 
        FROM dbo.CC_MGMember
        WHERE LocalMGID <> @localmgid
        AND VSGID = @viewid
        AND Type = 0)
BEGIN
    SET @rc = 0
    GOTO OUT1
END






SELECT @viewname = Name FROM dbo.Views WHERE ViewID = @viewid
SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
IF @myrowcount <> 1 OR @myerror <> 0
BEGIN
    RAISERROR('DeleteCCDynamicView: failed (1) to SELECT @viewname = v.Name... , @viewid(%d) @myrowcount(%d) <> 1 OR @myerror(%d) <> 0', 
        10,-1,@viewid, @myrowcount, @myerror)
    SET @rc = -1
    GOTO OUT1
END


SELECT 1 
    FROM dbo.CC_MGMember m JOIN dbo.Views v ON m.VSGID = v.ViewID AND m.Type = 0
    WHERE LocalMGID = @localmgid
    AND VSGID = @viewid
    AND Type = 0
SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
IF @myrowcount <> 0 OR @myerror <> 0
BEGIN
    RAISERROR('DeleteCCDynamicView: failed to SELECT @viewname = v.Name... , @localmgid(%d), @viewid(%d) @myrowcount(%d) <> 0 OR @myerror(%d) <> 0', 
        10,-1,@localmgid,@viewid, @myrowcount, @myerror)
    SET @rc = -1
    GOTO OUT1
END





DECLARE @sqltextpointerid    int

SELECT @sqltextpointerid = r.SQLTextPointerID 
    FROM dbo.Query q JOIN dbo.Rules r ON q.RuleID = r.RuleID
    WHERE q.ViewID = @viewid
SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
IF @myrowcount <> 1 OR @myerror <> 0 OR @sqltextpointerid IS NULL
BEGIN
    RAISERROR('DeleteCCDynamicView: failed to SELECT @sqltextpointerid ... , @localmgid(%d), @viewid(%d) @myrowcount(%d) <> 1 OR @myerror(%d) <> 0', 
        10,-1,@localmgid, @viewid, @myrowcount, @myerror)
    SET @rc = -1
    GOTO OUT1
END

DELETE FROM dbo.TextPt
    WHERE TextPointerID = @sqltextpointerid
SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
IF @myrowcount <> 1 OR @myerror <> 0
BEGIN
    RAISERROR('DeleteCCDynamicView: failed to DELETE FROM dbo.TextPt ... , @sqltextpointerid(%d) @myrowcount(%d) <> 1 OR @myerror(%d) <> 0', 
        10,-1,@sqltextpointerid, @myrowcount, @myerror)
    SET @rc = -1
    GOTO OUT1
END




EXEC @rc = dbo.DeleteView @viewname
IF (@@ERROR <> 0)
BEGIN
    RAISERROR('DeleteCCDynamicView: failed to dbo.DeleteView @viewname(%s)',
        10,-1,@viewname)
    SET @rc = -1
    GOTO OUT1
END

OUT1:
IF (@rc <> 0 OR @rc IS NULL) 
BEGIN
    ROLLBACK TRANSACTION
    exec master..nqp_sp_error @pidx
END
ELSE
BEGIN
    COMMIT   TRANSACTION
    exec master..nqp_sp_done @pidx, @stime
END

RETURN @rc


GO


