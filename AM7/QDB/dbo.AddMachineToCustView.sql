IF OBJECT_ID ( 'dbo.AddMachineToCustView', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[AddMachineToCustView]
GO


/*
algorithm:
    if the machine is in the view
    	return
    if the view is not a cust view
    	return -1
    copy the tree from Master to the view
*/

-- do not raiserrors of severity great than 10, as it may kill SQL
CREATE PROCEDURE [dbo].[AddMachineToCustView]
    @viewid	int,
    @idMachine	int
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @stime	int
DECLARE @pidx	int
DECLARE @rc	int
DECLARE @mt int
DECLARE @viewroot	int
DECLARE @myerror	int
DECLARE @myrowcount	int
DECLARE @viewname       nvarchar(128)
DECLARE @machinename    nvarchar(128)

IF EXISTS (SELECT 1 FROM dbo.ViewHierarchy WHERE ViewID = @viewid AND ParentObjID = @idMachine AND Status & 0x08000000 = 0)
BEGIN
    RETURN 0
END


SELECT @viewname = Name FROM dbo.Views (NOLOCK)
        WHERE ViewID = @viewid
        AND (Name LIKE '{%}' OR Name LIKE '[[]%]' OR Name LIKE '<%>')
        AND Status & 0x08000000 = 0
IF (@viewname IS NULL)
BEGIN
    RAISERROR('AddMachineToCustView: @viewid(%d) is not a custom view.', 10,-1,@viewid)
    RETURN -1
END



exec master..nqp_sp_try 'AddMachineToCustView', @pidx output, @stime output
EXEC master..nq_time @mt output
SET @rc = 0

-- @viewroot must exist
SELECT @viewroot = ObjID FROM dbo.ViewHierarchy WHERE ViewID = @viewid AND ParentObjID IS NULL AND Status & 0x08000000 = 0
SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
IF (@myerror <> 0)
BEGIN
    RAISERROR('AddMachineToCustView: Failed to SELECT @viewroot = ObjID .. for @viewid(%d).', 10,-1,@viewid)
    RETURN -1
END
IF (@myrowcount <> 1)
BEGIN
    RAISERROR('AddMachineToCustView: Expect one and only one row in SELECT @viewroot = ObjID .. for @viewid(%d).', 10,-1,@viewid)
    RETURN -1
END

-- @idMachine must exist
SELECT @idMachine = ObjID, @machinename = Name FROM dbo.Object 
    WHERE ObjID = @idMachine 
    AND   Status & 0x08000000 = 0 
    AND   TypeID IN (SELECT TypeID from dbo.fnListAllMachineType(0))
SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
IF (@myerror <> 0)
BEGIN
    RAISERROR('AddMachineToCustView: Failed to SELECT @idMachine = ObjID .. for @idMachine(%d).', 10,-1,@idMachine)
    RETURN -1
END
IF (@myrowcount <> 1)
BEGIN
    RAISERROR('AddMachineToCustView: Expect one and only one row in SELECT @idMachine = ObjID .. for @idMachine(%d).', 10,-1,@idMachine)
    RETURN 0 -- ignore none machine object and continue not returning -1
END


declare @P1 int
declare @P2 int
declare @P3 int
declare @P4 int
declare @P5 int
declare @P6 int
declare @P7 int
declare @P8 int
declare @P9 int
declare @P10 int
declare @P11 int
declare @P12 int
declare @P13 int
declare @P14 int
declare @P15 int
declare @P16 int
declare @P17 int
declare @P18 int
declare @P19 int
declare @P20 int

exec @rc = dbo.AddServersToView @viewname, 0, @viewroot, 1, 1, 0, @machinename, @P1 output, 
        NULL, @P2 output, NULL, @P3 output, NULL, @P4 output, 
        NULL, @P5 output, NULL, @P6 output, NULL, @P7 output, 
        NULL, @P8 output, NULL, @P9 output, NULL, @P10 output, 
        NULL, @P11 output, NULL, @P12 output, NULL, @P13 output, 
        NULL, @P14 output, NULL, @P15 output, NULL, @P16 output, 
        NULL, @P17 output, NULL, @P18 output, NULL, @P19 output, 
        NULL, @P20 output,@idMachine
IF (@rc <> 0 OR @@ERROR <> 0 OR @rc IS NULL OR @P1 <> 0)
BEGIN
        IF (@P1 IS NOT NULL AND @P1 <> 0)
                SET @rc = @P1
        ELSE
                SET @rc = -1
END

/* -- the following is replaced by the call above: AddServersToView
BEGIN TRANSACTION AddMachineToCustView
SAVE  TRANSACTION AddMachineToCustView

INSERT INTO dbo.ViewHierarchy ([ViewID], [ObjID], [ParentObjID], [IconID], [ModificationTime], [Status])
    SELECT @viewid,  o.[ObjID], [ParentObjID], [IconID], @mt, o.[Status]
        FROM dbo.ViewHierarchy vh, dbo.Object o
	WHERE vh.ViewID = 0 -- Master View
	AND   vh.ObjID = o.ObjID
	AND   o.RootMachineObjID = @idMachine
	AND   vh.Status & 0x08000000 = 0
	AND    o.Status & 0x08000000 = 0
IF @@ERROR <> 0
BEGIN
    ROLLBACK TRANSACTION AddMachineToCustView
    COMMIT   TRANSACTION AddMachineToCustView
    RAISERROR('AddMachineToCustView: Failed to INSERT INTO dbo.ViewHierarchy.. for @viewid(%d).', 10,-1,@viewid)
    SET @rc = -1
    GOTO OUT1
END

UPDATE dbo.ViewHierarchy
    SET ParentObjID = @viewroot
    WHERE ViewID = @viewid 
    AND   ObjID  = @idMachine
    AND   Status & 0x08000000 = 0
SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
IF (@myerror <> 0)
BEGIN
    ROLLBACK TRANSACTION AddMachineToCustView
    COMMIT   TRANSACTION AddMachineToCustView
    RAISERROR('AddMachineToCustView: Failed to UPDATE dbo.ViewHierarchy.. for @viewid(%d).', 10,-1,@viewid)
    SET @rc = -1
    GOTO OUT1
END
IF (@myrowcount <> 1)
BEGIN
    ROLLBACK TRANSACTION AddMachineToCustView
    COMMIT   TRANSACTION AddMachineToCustView
    RAISERROR('AddMachineToCustView: Expect one and only one row in SELECT @viewroot = ObjID .. for @viewid(%d).', 10,-1,@viewid)
    SET @rc = -1
    GOTO OUT1
END

COMMIT   TRANSACTION AddMachineToCustView
*/


OUT1:
IF (@rc <> 0 OR @rc IS NULL) -- error
BEGIN
    exec master..nqp_sp_error @pidx
END
ELSE
BEGIN
    exec master..nqp_sp_done @pidx, @stime
END

RETURN @rc


GO


