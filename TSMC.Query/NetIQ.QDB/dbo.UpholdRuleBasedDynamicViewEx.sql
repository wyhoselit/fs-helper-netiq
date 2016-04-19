IF OBJECT_ID ( 'dbo.UpholdRuleBasedDynamicViewEx', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpholdRuleBasedDynamicViewEx]
GO





CREATE PROCEDURE [dbo].[UpholdRuleBasedDynamicViewEx]
    @viewid int
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @rc	int
DECLARE @status	int
DECLARE @stime	int
DECLARE @pidx	int
DECLARE @nquery	nvarchar(4000)
DECLARE @idMachine	int
DECLARE @retrycount	int
DECLARE @myerror	int
DECLARE @myrowcount	int
DECLARE @textpointerid	int


exec master..nqp_sp_try 'UpholdRuleBasedDynamicViewEx', @pidx output, @stime output
SET @rc = 0



TRUNCATE TABLE #machines
IF (@@ERROR <> 0)
BEGIN
    RAISERROR('UpholdRuleBasedDynamicViewEx: failed to create #machines for @viewid(%d)', 
        10,-1,@viewid)
    SET @rc = -1
    GOTO OUT1
END
TRUNCATE TABLE #qualifiedmachines
IF (@@ERROR <> 0)
BEGIN
    RAISERROR('UpholdRuleBasedDynamicViewEx: failed to create #qualifiedmachines for @viewid(%d)', 
        10,-1,@viewid)
    SET @rc = -1
    GOTO OUT1
END



INSERT INTO #machines (idMachine) 
SELECT RootMachineObjID FROM #tmp_rootmach_copy WHERE ViewID = @viewid

SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
IF (@myerror<>0)
BEGIN
    SET @rc = -1
    RAISERROR('UpholdRuleBasedDynamicViewEx: failed to INSERT INTO #machines (idMachine) @viewid = %d', 10,-1,@viewid)
    GOTO OUT1
END
IF (@myrowcount = 0)
BEGIN
    GOTO OUT1
END




SELECT	@textpointerid = r.SQLTextPointerID
FROM	dbo.Rules r 
         JOIN dbo.Query  q ON r.RuleID = q.RuleID
WHERE q.ViewID = @viewid
SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
IF (@myerror<>0)
BEGIN
    SET @rc = -1
    RAISERROR('UpholdRuleBasedDynamicViewEx: failed to get @textpointerid for @viewid = %d', 10,-1,@viewid)
    GOTO OUT1
END
IF (@myrowcount <> 1)
BEGIN
    SET @rc = -1
    RAISERROR('UpholdRuleBasedDynamicViewEx: %d (<> 1) rows affected in SELECT @textpointerid = ... @viewid = %d', 
        10,-1,@myrowcount,@viewid)
    GOTO OUT1
END

CREATE TABLE #chunks (
    id int identity(1,1) primary key,
    chunk nvarchar(4000))

EXEC @rc = dbo.TextPtChunking @textpointerid
IF @rc <> 0 OR @@ERROR <> 0
BEGIN
    SET @rc = -1
    RAISERROR('UpholdRuleBasedDynamicViewEx: failed to call dbo.TextPtChunking for @textpointerid = %d, @viewid = %d', 10,-1,@textpointerid, @viewid)
    GOTO OUT1
END

SET @nquery = 'SELECT chunk FROM #chunks ORDER BY id'
    
EXEC @rc = dbo.ExecQuery  @nquery
IF (@rc <> 0 OR @@ERROR<>0 OR @rc IS NULL)
BEGIN
    SET @rc = -1
    RAISERROR('UpholdRuleBasedDynamicViewEx: failed to dbo.ExecQuery @nquery = %s... @viewid = %d', 10,-1,@nquery, @viewid)
    GOTO OUT1
END



DELETE FROM #machines
    WHERE idMachine IN (SELECT idMachine FROM #qualifiedmachines)
IF (@@ERROR <> 0)
BEGIN
    SET @rc = -1
    RAISERROR('UpholdRuleBasedDynamicViewEx: failed to DELETE FROM #machines...1',    10,-1)
    GOTO OUT1
END

DELETE FROM #machines
    WHERE idMachine NOT IN (
        SELECT DISTINCT MachObjID
            FROM ViewServerObject
            WHERE ViewID = @viewid)
IF (@@ERROR <> 0)
BEGIN
    SET @rc = -1
    RAISERROR('UpholdRuleBasedDynamicViewEx: failed to DELETE FROM #machines...2',    10,-1)
    GOTO OUT1
END






DECLARE @startChk int, @nRowId int, @eofChk int
SELECT @startChk = 0
CREATE TABLE #loop_mach (RId INT IDENTITY (1,1), idMachine int)

INSERT #loop_mach (idMachine) SELECT idMachine from #machines
SELECT @startChk = COUNT(idMachine), @nRowId = 1 FROM #loop_mach

WHILE (@startChk > 0)
BEGIN
	SELECT 	@idMachine = idMachine 
	FROM	#loop_mach WHERE RId = @nRowId

	
	EXEC @rc = dbo.RemoveMachineFromCustView @viewid, @idMachine 
	IF (@rc <> 0 OR @@ERROR <> 0 OR @rc IS NULL)
	BEGIN
		RAISERROR('UpholdRuleBasedDynamicViewEx: fail to RemoveMachineFromCustView @idMachine(%d).', 10, -1, @idMachine)
		
	END
	

	SELECT @nRowId = @nRowId + 1, @startChk = @startChk - 1
END



TRUNCATE TABLE #loop_mach 
INSERT #loop_mach (idMachine) SELECT idMachine from #qualifiedmachines

SELECT @startChk = 0
SELECT @startChk = COUNT(idMachine), @nRowId = 1 FROM #loop_mach

WHILE (@startChk > 0)
BEGIN
	SELECT 	@idMachine = idMachine 
	FROM 	#loop_mach WHERE RId = @nRowId

	
	EXEC @rc = dbo.AddMachineToCustView @viewid, @idMachine 
	IF (@rc <> 0 OR @@ERROR <> 0 OR @rc IS NULL)
	BEGIN
		RAISERROR('UpholdRuleBasedDynamicViewEx: fail to AddMachineToCustView @idMachine(%d).', 10, -1, @idMachine)
		
	END
	
	SELECT @nRowId = @nRowId + 1, @startChk = @startChk - 1
END
DROP TABLE #loop_mach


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


