IF OBJECT_ID ( 'dbo.RemoveMachineFromCustView', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[RemoveMachineFromCustView]
GO





CREATE PROCEDURE [dbo].[RemoveMachineFromCustView]
    @viewid	int,
    @idMachine	int
WITH ENCRYPTION
AS
SET NOCOUNT ON

IF NOT EXISTS (SELECT 1 FROM dbo.ViewHierarchy WHERE ViewID = @viewid AND ObjID = @idMachine AND Status & 0x08000000 = 0)
    
    
BEGIN
    RETURN 0
END

IF NOT EXISTS (
    SELECT 1 FROM dbo.Views
    WHERE ViewID = @viewid
    AND (Name LIKE '{%}' OR Name LIKE '[[]%]' OR Name LIKE '<%>')
    AND Status & 0x08000000 = 0)
BEGIN
    RAISERROR('RemoveMachineFromCustView: @viewid(%d) is not a custom view.', 10,-1,@viewid)
    RETURN -1
END

DECLARE @stime	int
DECLARE @pidx	int
DECLARE @rc	int
DECLARE @viewroot	int
DECLARE @myerror	int
DECLARE @myrowcount	int

exec master..nqp_sp_try 'RemoveMachineFromCustView', @pidx output, @stime output
SET @rc = 0


SELECT @viewroot = ObjID FROM dbo.ViewHierarchy WHERE ViewID = @viewid AND ParentObjID IS NULL AND Status & 0x08000000 = 0
SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
IF (@myerror <> 0)
BEGIN
    RAISERROR('RemoveMachineFromCustView: Failed to SELECT @viewroot = ObjID .. for @viewid(%d).', 10,-1,@viewid)
    RETURN -1
END
IF (@myrowcount <> 1)
BEGIN
    RAISERROR('RemoveMachineFromCustView: Expect one and only one row in SELECT @viewroot = ObjID .. for @viewid(%d).', 10,-1,@viewid)
    RETURN -1
END

declare @P1        int
declare @P2        varchar(255)
DECLARE @flag      int
SET @flag = 1
exec @rc = dbo.DeleteObject @idMachine, @viewid, @flag, @P1 output, @P2 output
IF (@rc <> 0)
BEGIN
    RAISERROR('RemoveMachineFromCustView: failed in dbo.DeleteObject .. for @idMachine (%d) @viewid(%d).', 
        10,-1,@idMachine, @viewid)
    RETURN -1
END



OUT1:
IF (@rc <> 0 OR @rc IS NULL) 
BEGIN
    exec master..nqp_sp_error @pidx
END
ELSE
BEGIN
    exec master..nqp_sp_done @pidx, @stime
END

RETURN @rc


GO


