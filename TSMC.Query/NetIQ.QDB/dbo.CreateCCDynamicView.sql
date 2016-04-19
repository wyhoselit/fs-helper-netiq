IF OBJECT_ID ( 'dbo.CreateCCDynamicView', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateCCDynamicView]
GO





CREATE PROCEDURE [dbo].[CreateCCDynamicView]
    @ruleguid uniqueidentifier,
    @textpointerid int,
    @rulename nvarchar(128),
    @viewid   int OUTPUT,
    @viewname nvarchar(128) OUTPUT
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @rc	int
DECLARE @stime	int
DECLARE @pidx	int
DECLARE @myerror	int
DECLARE @myrowcount	int

exec master..nqp_sp_try 'CreateCCDynamicView', @pidx output, @stime output
SET @rc = 0

BEGIN TRANSACTION CreateCCDynamicView
SAVE  TRANSACTION CreateCCDynamicView


declare @rootobjid int
declare @mapid int
declare @viewtype nvarchar(40)
declare @length    int




SELECT @viewid = v.ViewID, @viewname = v.Name FROM dbo.Views v
    JOIN dbo.Query q ON v.ViewID = q.ViewID
    JOIN dbo.Rules r ON q.RuleID = r.RuleID
    WHERE r.RuleGUID = @ruleguid
SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
IF @myerror <> 0
BEGIN
    RAISERROR('CreateCCDynamicView: failed to SELECT @viewid = v.ViewID, @viewname =... @rulename(%s)', 
        10,-1,@rulename)
    SET @rc = -1
    GOTO OUT1
END
ELSE IF @myrowcount = 1
BEGIN
    SET @rc = 0
    GOTO OUT1
END 
ELSE IF @myrowcount > 1
BEGIN
    RAISERROR('CreateCCDynamicView: expected 1 row (not %d rows) for @rulename(%s)', 
        10,-1,@myrowcount, @rulename)
    SET @rc = -1
    GOTO OUT1
END




SET @mapid = 0
SET @viewtype = NULL
SET @viewname = '<' + SUBSTRING(@rulename,1,5) + SUBSTRING(cast(@ruleguid AS varchar(36)), 24,13) + '>'

exec @rc = dbo.CreateView @viewid output, @rootobjid output, @viewname, @mapid, @viewtype
IF (@rc <> 0 OR @@ERROR <> 0 OR @rc IS NULL)
BEGIN
    RAISERROR('CreateCCDynamicView: failed to CreateView for @rulename(%s)', 
        10,-1,@rulename)
    SET @rc = -1
    GOTO OUT1
END

DECLARE @ruleid     int
DECLARE @createusername nvarchar(128)
DECLARE @createtime int
DECLARE @overwrite  int
DECLARE @xmlrule    nvarchar(4000)
SET @xmlrule       = '<Dummy>'
SET @overwrite     = 1

exec @rc = dbo.SetRule @ruleid output, @createusername output,
    @createtime output, @rulename output, @overwrite, @xmlrule,
    NULL, @ruleguid, @textpointerid
IF (@rc <> 0 OR @@ERROR <> 0 OR @rc IS NULL)
BEGIN
    RAISERROR('CreateCCDynamicView: failed to dbo.SetRule for @rulename(%s)', 
        10,-1,@rulename)
    SET @rc = -1
    GOTO OUT1
END

DECLARE @parentgrpobjid  int
DECLARE @grpobjid        int
DECLARE @precedenceid    int
DECLARE @groupname       nvarchar(128)

SET @precedenceid   = 0
SET @parentgrpobjid = 0
SET @groupname      = NULL
SET @grpobjid       = 0

exec @rc = dbo.SetQuery @viewid, @parentgrpobjid, @grpobjid output, 
    @ruleid, @precedenceid, @groupname
IF (@rc <> 0 OR @@ERROR <> 0 OR @rc IS NULL)
BEGIN
    RAISERROR('CreateCCDynamicView: failed to dbo.SetQuery for @rulename(%s)', 
        10,-1,@rulename)
    SET @rc = -1
    GOTO OUT1
END

UPDATE dbo.Views
    SET Status = Status | 0x2
    WHERE ViewID = @viewid
IF (@@ERROR <> 0)
BEGIN
    RAISERROR('CreateCCDynamicView: failed to UPDATE dbo.Views SET Status = Status | 0x2, @rulename(%s)', 
        10,-1,@rulename)
    SET @rc = -1
    GOTO OUT1
END

OUT1:
IF (@rc <> 0 OR @rc IS NULL) 
BEGIN
    ROLLBACK TRANSACTION CreateCCDynamicView
    COMMIT   TRANSACTION CreateCCDynamicView
    exec master..nqp_sp_error @pidx
END
ELSE
BEGIN


    COMMIT   TRANSACTION CreateCCDynamicView
    exec master..nqp_sp_done @pidx, @stime
END

RETURN @rc


GO


