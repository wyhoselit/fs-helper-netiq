IF OBJECT_ID ( 'dbo.UpholdRuleBasedDynamicView', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpholdRuleBasedDynamicView]
GO



CREATE    PROCEDURE [dbo].[UpholdRuleBasedDynamicView]
WITH ENCRYPTION
AS
SET NOCOUNT ON


DECLARE @rc int, @status int
DECLARE @viewid int, @rootmachineobjid int
DECLARE @retrycount int
DECLARE @myerror    int
DECLARE @myrowcount    int
DECLARE @stime int, @pidx int
DECLARE @nquery	nvarchar(4000)
DECLARE @textpointerid	int
DECLARE @startChk int, @nRowId int, @cntNew int, @cntOld int

exec master..nqp_sp_try 'UpholdRuleBasedDynamicView', @pidx output, @stime output




CREATE TABLE #tmp_rootmach_copy (
[ViewID] [int] NOT NULL ,
[RootMachineObjID] [int] NOT NULL ,
[Retry] [int] ,
[Status] [int]	) 
CREATE TABLE #machines (idMachine int)
CREATE TABLE #qualifiedmachines (idMachine int)
CREATE TABLE #tmp_loop (RId INT IDENTITY (1,1), ViewID INT)
CREATE TABLE #root (RootMachineObjID INT NOT NULL, Status INT NOT NULL)


IF EXISTS (SELECT 1 FROM dbo.Views WHERE Status&0x2 = 0x2 OR Status&0x1 = 0x1)  
BEGIN


	INSERT INTO #tmp_rootmach_copy (ViewID, RootMachineObjID, Status, Retry)
	SELECT DISTINCT A.ViewID, B.RootMachineObjID, 0, 0
	FROM	dbo.Views A, dbo.Object B
	WHERE	B.ObjID		=	ISNULL(B.RootMachineObjID,0)
	AND		B.TypeID	>	0	
	AND		(A.Status&0x2 = 0x2 OR A.Status&0x1= 0x1)  
	AND		B.Status & 0x2A000000 = 0  
	AND		A.Name LIKE '<%>'
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('UpholdRuleBasedDynamicView: fail to INSERT tmp_rootmach_copy.', 10, -1)
		exec master..nqp_sp_error @pidx
		RETURN 0
	END
END



INSERT #root (RootMachineObjID, Status)
 SELECT ObjID, Status 
  FROM dbo.Object
   WHERE ObjID = RootMachineObjID
   AND ( Status&0x28000000 = 0x20000000  
   OR Status&0x0A000000 = 0x02000000  
)
IF (@@ERROR<>0)
BEGIN
    RAISERROR('UpholdRuleBasedDynamicView: fail to INSERT #root.', 10, -1)
    exec master..nqp_sp_error @pidx
    RETURN 0
END

INSERT #tmp_rootmach_copy (ViewID, RootMachineObjID, Retry, Status)
 SELECT DISTINCT A.ViewID, B.RootMachineObjID, 0, B.Status
  FROM dbo.Query A, #root B
IF (@@ERROR<>0)
BEGIN
    RAISERROR('UpholdRuleBasedDynamicView: fail to INSERT tmp_rootmach 2.', 10, -1)
    exec master..nqp_sp_error @pidx
    RETURN 0
END


	SELECT	@startChk = 0
	CREATE TABLE #tmp_loop1 (RId INT IDENTITY (1,1), ViewID INT)
	IF (@@ERROR<>0)
	BEGIN
	    RAISERROR('UpholdRuleBasedDynamicView: fail to Create #tmp_loop1', 10, -1)
	    exec master..nqp_sp_error @pidx
	    RETURN 0
	END

	CREATE TABLE #chunks (
	    id int identity(1,1) primary key,
	    chunk nvarchar(4000))
	IF (@@ERROR<>0)
	BEGIN
	    RAISERROR('UpholdRuleBasedDynamicView: fail to CREATE #chunks', 10, -1)
	    exec master..nqp_sp_error @pidx
	    RETURN 0
	END

	INSERT INTO #machines (idMachine) SELECT ObjID as idMachine from Object where ObjID=RootMachineObjID
	INSERT	#tmp_loop1 (ViewID) SELECT ViewID FROM Views WHERE Name like '<%>' 

	SELECT @startChk = COUNT(ViewID), @nRowId = 1 FROM #tmp_loop1 
	WHILE (@startChk > 0)
	BEGIN
		SELECT 	@viewid = ViewID
		FROM	#tmp_loop1
		WHERE	RId = @nRowId
	
		SELECT	@textpointerid = r.SQLTextPointerID
		FROM	dbo.Rules r 
		         JOIN dbo.Query  q ON r.RuleID = q.RuleID
		WHERE q.ViewID = @viewid

		IF (@@ROWCOUNT > 0)
		BEGIN
			EXEC @rc = dbo.TextPtChunking @textpointerid
			SET @nquery = 'SELECT chunk FROM #chunks ORDER BY id'
			EXEC @rc = dbo.ExecQuery  @nquery
		
			IF EXISTS(SELECT 1 FROM #qualifiedmachines A FULL OUTER JOIN 
			  (SELECT distinct MachObjID as idMachine FROM ViewServerObject 
			   WHERE (Status & 0x08000000) = 0 AND ViewID=@viewid) B ON A.idMachine=B.idMachine
			   WHERE A.idMachine IS NULL OR B.idMachine IS NULL)
			BEGIN
				INSERT INTO #tmp_loop values(@viewid)
				IF (@@ERROR<>0)
				BEGIN
				    RAISERROR('UpholdRuleBasedDynamicView: fail to insert into #tmp_loop', 10, -1)
				    exec master..nqp_sp_error @pidx
				    RETURN 0
				END
			END
		END
		TRUNCATE TABLE #qualifiedmachines		
		SELECT @nRowId = @nRowId + 1, @startChk = @startChk - 1
	END	
	TRUNCATE TABLE #machines

	IF EXISTS (SELECT 1 FROM #tmp_loop)
	BEGIN
		INSERT INTO #tmp_rootmach_copy
		SELECT DISTINCT A.ViewID, B.RootMachineObjID, 0, 0
		FROM	#tmp_loop A, dbo.Object B
		WHERE	B.ObjID		=	ISNULL(B.RootMachineObjID,0)
		AND		B.TypeID	>	0	
		IF (@@ERROR<>0)
		BEGIN
		    RAISERROR('UpholdRuleBasedDynamicView: fail to insert into #tmp_rootmach_copy', 10, -1)
		    exec master..nqp_sp_error @pidx
		    RETURN 0
		END
	END

	DROP TABLE #chunks
	DROP TABLE #tmp_loop1
	TRUNCATE TABLE #tmp_loop



DELETE #tmp_rootmach_copy
WHERE ViewID NOT IN (SELECT ViewID FROM dbo.Views WHERE Name LIKE '<%>')
IF (@@ERROR<>0)
BEGIN
    RAISERROR('UpholdRuleBasedDynamicView: fail to DELETE tmp_rootmach.', 10, -1)
    exec master..nqp_sp_error @pidx
    RETURN 0
END

	
	SELECT @retrycount = val FROM dbo.GlobalPref WHERE id = 145 
	IF (@retrycount IS NULL)
	    SET @retrycount = 5
	
	IF EXISTS(SELECT 1 FROM #tmp_rootmach_copy WHERE Retry > @retrycount)
	BEGIN
	
	    DELETE #tmp_rootmach_copy
	    WHERE ViewID IN (SELECT DISTINCT ViewID FROM #tmp_rootmach_copy WHERE Retry>@retrycount)
	END

	IF NOT EXISTS (
	    SELECT 1 FROM #tmp_rootmach_copy m
	        JOIN dbo.Query q ON m.ViewID = q.ViewID 
	        JOIN dbo.Rules r ON q.RuleID = r.RuleID 
	    WHERE	r.RuleGUID IS NOT NULL
	    AND    Retry <= @retrycount)
	BEGIN
	    EXEC master..nqp_sp_done @pidx, @stime
	    RETURN 0
	END

	
	
	
	SELECT	@startChk = 0
	
	INSERT	#tmp_loop (ViewID)
	SELECT	DISTINCT m.ViewID 
	FROM	#tmp_rootmach_copy m
	        JOIN dbo.Query q ON m.ViewID = q.ViewID 
	        JOIN dbo.Rules r ON q.RuleID = r.RuleID 
	WHERE	r.RuleGUID IS NOT NULL
	AND	Retry <= @retrycount
	IF (@@ERROR<>0)
	BEGIN
	    RAISERROR('UpholdRuleBasedDynamicView: fail to INSERT #tmp_loop.', 10, -1)
	    exec master..nqp_sp_error @pidx
	    RETURN 0
	END
	SELECT @startChk = COUNT(ViewID), @nRowId = 1 FROM #tmp_loop 

	WHILE (@startChk >= 1)
	BEGIN
		SELECT 	@viewid = ViewID
		FROM	#tmp_loop
		WHERE	RId = @nRowId
		
		
	
		BEGIN TRANSACTION UpholdRuleBasedDynamicLoop
	    
	
			UPDATE	dbo.Views
			SET	Status = Status&0xFFFFFFFC
			WHERE	(Status&0x2 = 0x2 OR Status&0x1 = 0x1) AND Name like '<%>'
		
			EXEC @rc = dbo.UpholdRuleBasedDynamicViewEx @viewid
			IF (@rc <> 0 OR @@ERROR <> 0 OR @rc IS NULL)
			BEGIN
				RAISERROR('UpholdDynamicView: fail to UpholdRuleBasedDynamicViewEx.', 10, -1)
				ROLLBACK TRANSACTION UpholdRuleBasedDynamicLoop
				
				
			END
			ELSE 
			BEGIN
			    
			    DELETE #tmp_rootmach_copy WHERE ViewID = @viewid
			    SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
			    IF (@myerror <> 0)
			    BEGIN
			        RAISERROR('UpholdRuleBasedDynamicView: fail to DELETE #tmp_rootmach_copy WHERE ViewID = @viewid(%d).', 10, -1, @viewid)
			        ROLLBACK TRANSACTION UpholdRuleBasedDynamicLoop
			    END
			    ELSE IF (@myrowcount = 0)
			    BEGIN
			        RAISERROR('UpholdRuleBasedDynamicView: %d rows deleted in DELETE #tmp_rootmach_copy WHERE ViewID = @viewid(%d).', 10, -1, @myrowcount, @viewid)
			        ROLLBACK TRANSACTION UpholdRuleBasedDynamicLoop
			    END
			END
		COMMIT TRANSACTION UpholdRuleBasedDynamicLoop
		WAITFOR DELAY '0:0:0.1'

		
		SELECT @nRowId = @nRowId + 1, @startChk = @startChk - 1
	END
	
	DROP TABLE #tmp_rootmach_copy
	IF (@@ERROR<>0)
	BEGIN
	    RAISERROR('UpholdRuleBasedDynamicView: fail to DROP #tmp_rootmach_copy.', 10, -1)
	    exec master..nqp_sp_error @pidx
	    RETURN 0
	END


exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


