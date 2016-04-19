IF OBJECT_ID ( 'dbo.UpholdDynamicView', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpholdDynamicView]
GO


CREATE PROCEDURE [dbo].[UpholdDynamicView]
WITH ENCRYPTION
AS
SET NOCOUNT ON





DECLARE @rc int, @status int
DECLARE @viewid int, @rootmachineobjid int
DECLARE @retrycount int
DECLARE @stime int, @pidx int
DECLARE @dummy int
DECLARE @nRowId int, @startChk int, @eofChk int, @fRowId int, @cRowId int

exec master..nqp_sp_try 'UpholdDynamicView', @pidx output, @stime output

CREATE TABLE #root (RootMachineObjID INT NOT NULL, Status INT NOT NULL)
CREATE TABLE #rootmach (ViewID INT NOT NULL, RootMachineObjID INT NOT NULL)

BEGIN TRANSACTION UpholdDynamicViewSetup





IF EXISTS (SELECT 1 FROM dbo.Views WITH (NOLOCK) WHERE Status&0x2 = 0x2 OR Status&0x1 = 0x1)  
BEGIN
    INSERT	dbo.tmp_rootmach (ViewID, RootMachineObjID)
    SELECT	DISTINCT A.ViewID, B.RootMachineObjID
    FROM	dbo.[Views] A WITH (NOLOCK), dbo.Object B WITH (NOLOCK)
    WHERE	B.ObjID	=	ISNULL(B.RootMachineObjID,0)
    AND		TypeID	>	0
    AND		(A.Status&0x2 = 0x2 OR A.Status&0x1= 0x1)  
    AND		B.Status & 0x2A000000 = 0  
    AND		A.Name NOT LIKE '<%>' 

    IF (@@ERROR<>0)
    BEGIN
        ROLLBACK TRANSACTION UpholdDynamicViewSetup
        RAISERROR('UpholdDynamicView: fail to INSERT tmp_rootmach.', 10, -1)
        exec master..nqp_sp_error @pidx
        RETURN 0
    END
    
    UPDATE	dbo.Views
    SET		Status = Status&0xFFFFFFFC
    WHERE	(Status&0x2 = 0x2 OR Status&0x1 = 0x1) 
    AND		Name not like '<%>'
	
    IF (@@ERROR<>0)
    BEGIN
        ROLLBACK TRANSACTION UpholdDynamicViewSetup
        RAISERROR('UpholdDynamicView: fail to UPDATE Views.', 10, -1)
        exec master..nqp_sp_error @pidx
        RETURN 0
    END
END


INSERT	#root (RootMachineObjID, Status)
SELECT	ObjID, Status 
FROM	dbo.Object WITH (NOLOCK)
WHERE	ObjID = RootMachineObjID
AND ( Status&0x28000000 = 0x20000000  
	OR Status&0x0A000000 = 0x02000000  
)
IF (@@ERROR<>0)
BEGIN
    ROLLBACK TRANSACTION UpholdDynamicViewSetup
    RAISERROR('UpholdDynamicView: fail to INSERT #root.', 10, -1)
    exec master..nqp_sp_error @pidx
    RETURN 0
END
INSERT	dbo.tmp_rootmach (ViewID, RootMachineObjID, Retry, Status)
SELECT	DISTINCT A.ViewID, B.RootMachineObjID, 0, B.Status
FROM	dbo.Query A WITH (NOLOCK), #root B
IF (@@ERROR<>0)
BEGIN
    ROLLBACK TRANSACTION UpholdDynamicViewSetup
    RAISERROR('UpholdDynamicView: fail to INSERT tmp_rootmach 2.', 10, -1)
    exec master..nqp_sp_error @pidx
    RETURN 0
END

DELETE	dbo.tmp_rootmach
WHERE	ViewID NOT IN (SELECT ViewID FROM dbo.Views WITH (NOLOCK) WHERE Name LIKE '{%}') 
IF (@@ERROR<>0)
BEGIN
    ROLLBACK TRANSACTION UpholdDynamicViewSetup
    RAISERROR('UpholdDynamicView: fail to DELETE tmp_rootmach.', 10, -1)

    exec master..nqp_sp_error @pidx
    RETURN 0
END


IF EXISTS (SELECT 1 FROM #root WHERE Status & 0x20000000 = 0x20000000)
BEGIN

    UPDATE	A
    SET		A.Status = (A.Status&0xDFFFFFFF)|(0x10000000)
    FROM	dbo.Object A, #root B
    WHERE	B.Status&0x20000000 =0x20000000  
    AND		A.ObjID = B.RootMachineObjID
    IF (@@ERROR<>0)
    BEGIN
        ROLLBACK TRANSACTION UpholdDynamicViewSetup
        RAISERROR('UpholdDynamicView: fail to UPDATE Object.', 10, -1)
        exec master..nqp_sp_error @pidx
        RETURN 0
    END
END
IF EXISTS (SELECT 1 FROM #root WHERE Status & 0x02000000 =0x02000000)
BEGIN

    UPDATE	A
    SET		A.Status = (A.Status&0xFDFFFFFF)
    FROM	dbo.Object A, #root B
    WHERE	B.Status&0x02000000 =0x02000000  
    AND		A.ObjID = B.RootMachineObjID
    IF (@@ERROR<>0)
    BEGIN
        ROLLBACK TRANSACTION UpholdDynamicViewSetup
        RAISERROR('UpholdDynamicView: fail to UPDATE Object 2.', 10, -1)
        exec master..nqp_sp_error @pidx
        RETURN 0
    END
END


COMMIT TRANSACTION UpholdDynamicViewSetup

IF NOT EXISTS (SELECT 1 FROM dbo.tmp_rootmach)
BEGIN
    exec master..nqp_sp_done @pidx, @stime
    RETURN 0
END


SELECT @retrycount = val FROM dbo.GlobalPref WHERE id = 145 

IF (@retrycount IS NULL)
    SET @retrycount = 5
IF EXISTS(SELECT 1 FROM dbo.tmp_rootmach WHERE Retry > @retrycount)
BEGIN
    DECLARE @eventmsg varchar(255), @agtmsg varchar(255), @badviewid int, @badviewname varchar(50)


	SELECT @startChk = 1
	SELECT @fRowId = NULL
	SELECT @fRowId = MIN(ISNULL(ViewID,0)) FROM dbo.tmp_rootmach WHERE Retry > @retrycount
	
	WHILE (@startChk = 1 )
	BEGIN
		SELECT 	@badviewid = ViewID
		FROM 	dbo.tmp_rootmach WHERE Retry > @retrycount and ViewID = @fRowId

		
	    SELECT @badviewname = Name FROM dbo.Views WHERE ViewID = @badviewid

	    SET @eventmsg = @badviewname+ ' view failed after '+CAST(@retrycount AS VARCHAR) + ' attempts.'
	    SET @agtmsg = 'Verify that each Object Detail condition uses an operator that corresponds to the data type of the compared value. For example, use IS or IS not to compare the SQL version 8.00.194 instead of EQUAL TO or GREATER THAN.'
	    EXEC dbo.CreateSystemEvent @eventmsg, @agtmsg, 1

		
		SELECT	@fRowId = MIN(ISNULL(ViewID,0)) FROM dbo.tmp_rootmach WHERE Retry > @retrycount
		AND		ViewID > @badviewid
		IF ISNULL(@fRowId,0) = 0
		BEGIN
			
	    	DELETE dbo.tmp_rootmach
	     	WHERE ViewID IN (SELECT DISTINCT ViewID FROM dbo.tmp_rootmach WHERE Retry>@retrycount)
			BREAK
		END
	END
END





INSERT	#rootmach (ViewID, RootMachineObjID)
SELECT	DISTINCT ViewID, RootMachineObjID 
FROM	dbo.tmp_rootmach



CREATE TABLE #loop_dataset (RId int IDENTITY(1,1) NOT NULL, ViewID int not null, RootMachineObjID int not null)
INSERT INTO #loop_dataset SELECT DISTINCT ViewID, RootMachineObjID from #rootmach ORDER BY ViewID

SELECT	@startChk = COUNT(RId),@nRowId = 1 FROM #loop_dataset
WHILE (@startChk > 0)
BEGIN
	SELECT  @viewid 			=	A.ViewID, 
			@rootmachineobjid	=	A.RootMachineObjID 
	FROM 	#loop_dataset A 
	WHERE 	A.RId = @nRowId

	BEGIN TRANSACTION UpholdDynamicViewLoop
		

		UPDATE	dbo.tmp_rootmach
		SET		Retry = Retry + 1
		WHERE	RootMachineObjID	=	@rootmachineobjid
		AND		ViewID				=	@viewid
		IF (@@ERROR != 0)
		BEGIN
			ROLLBACK TRANSACTION UpholdDynamicViewLoop
			RAISERROR('UpholdDynamicView: fail to UPDATE tmp_rootmach 3.', 10, -1)
			EXEC master..nqp_sp_error @pidx
			GOTO BYEPASS_LOOP
		END

		
		IF EXISTS (SELECT 1 FROM dbo.ndNewObj WITH (NOLOCK))
		BEGIN
			UPDATE	dbo.tmp_rootmach
			SET		Retry = Retry-1
			WHERE	RootMachineObjID = @rootmachineobjid
			AND		ViewID = @viewid
			IF (@@ERROR<>0)
			BEGIN
				ROLLBACK TRANSACTION UpholdDynamicViewLoop
				RAISERROR('UpholdDynamicView: fail to UPDATE tmp_rootmach 4.', 10, -1)
				EXEC master..nqp_sp_error @pidx
				GOTO BYEPASS_LOOP
			END
			exec master..nqp_sp_done @pidx, @stime
			COMMIT TRANSACTION UpholdDynamicViewLoop
			GOTO BYEPASS_LOOP
		END

		
		
		EXEC @rc = dbo.UpdateDynamicViewEx @viewid, @rootmachineobjid
		IF (@rc = 0) AND (@@ERROR=0)
		BEGIN
		
			DELETE dbo.tmp_rootmach
		    WHERE ViewID = @viewid
		    AND RootMachineObjID = @rootmachineobjid
		    IF (@@ERROR<>0)
		    BEGIN
		        ROLLBACK TRANSACTION UpholdDynamicViewLoop
		        RAISERROR('UpholdDynamicView: fail to DELETE tmp_rootmach 5.', 10, -1)
				GOTO BYEPASS_LOOP
		    END
		END
	    ELSE
	    BEGIN
	        ROLLBACK TRANSACTION UpholdDynamicViewLoop
	        RAISERROR('UpholdDynamicView: fail to EXEC UpdateDynamicViewEx.', 10, -1)
			GOTO BYEPASS_LOOP
	    END
	
	COMMIT TRANSACTION UpholdDynamicViewLoop
	
BYEPASS_LOOP:
	SELECT	@startChk = @startChk - 1, @nRowId = @nRowId + 1
END
DROP TABLE #loop_dataset

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


