IF OBJECT_ID ( 'dbo.CC_UpholdCCMP', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_UpholdCCMP]
GO








CREATE PROCEDURE [dbo].[CC_UpholdCCMP] @localmgid int = NULL, @ksgname varchar(256) = NULL
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @isAdmin int
SET @isAdmin = 0
EXEC @isAdmin = dbo.ifadmin
IF (@isAdmin <> 1)
BEGIN
	RAISERROR('CC_UpholdCCMP: You need to be an admin.',18,-1)
	RETURN -1
END

DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'CC_UpholdCCMP', @pidx output, @stime output

DECLARE @mgguidstr varchar(36)
DECLARE @rc  int
DECLARE @grc int
SET @grc 	= 0
SET @rc		= 0
DECLARE @ASSERT int
DECLARE @myrowcount int
DECLARE @myerror int

CREATE TABLE #CCMPToUphold (LocalMGID int, KSGName varchar(256), IsDeleted int, NumberOfRetry int)
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_UpholdCCMP: Failed to CREATE TABLE #CCMPToUphold.',
		18,-1)
	SET @grc = -1
	GOTO ERROROUT
END

IF (@ksgname IS NOT NULL) 
BEGIN
	IF NOT EXISTS (SELECT 1 FROM dbo.VirtualKS WHERE Name = @ksgname)
	BEGIN
		RAISERROR('CC_UpholdCCMP: There is no such KSG (%s).',
			10,-1, @ksgname)
		SET @grc = -1
		GOTO ERROROUT
	END
END

IF (@localmgid IS NOT NULL) 
BEGIN
	IF (@ksgname IS NOT NULL)
	BEGIN
		INSERT INTO #CCMPToUphold
			SELECT LocalMGID, KSGName, IsDeleted, NumberOfRetry
			FROM dbo.CC_MonitoringPolicy
			WHERE LocalMGID = @localmgid
			AND KSGName = @ksgname
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('CC_UpholdCCMP: Failed to INSERT INTO #CCMPToUphold for @localmgid(%d), @ksgname(%s).',
				18,-1, @localmgid, @ksgname) 
			SET @grc = -1
			GOTO ERROROUT
		END
	END
	ELSE 
	BEGIN
		INSERT INTO #CCMPToUphold
			SELECT LocalMGID, KSGName, IsDeleted, NumberOfRetry
			FROM dbo.CC_MonitoringPolicy
			WHERE LocalMGID = @localmgid
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('CC_UpholdCCMP: Failed to INSERT INTO #CCMPToUphold 2: for @localmgid(%d).',
				18,-1, @localmgid)  
			SET @grc = -1
			GOTO ERROROUT
		END
	END
END
ELSE 
BEGIN
	
	INSERT INTO #CCMPToUphold
		SELECT LocalMGID, KSGName, IsDeleted, NumberOfRetry
		FROM dbo.CC_MonitoringPolicy
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('CC_UpholdCCMP: Failed to INSERT INTO #CCMPToUphold 3: for @localmgid(NULL).',
			10,-1) 
		SET @grc = -1
		GOTO ERROROUT
	END
END

IF NOT EXISTS (SELECT 1 FROM #CCMPToUphold)
BEGIN
	GOTO OKOUT
END

DECLARE @isdeleted int
DECLARE @numberofretry int


DECLARE ccmpcursor CURSOR FOR SELECT LocalMGID, KSGName, IsDeleted, NumberOfRetry FROM #CCMPToUphold
OPEN ccmpcursor
FETCH NEXT FROM ccmpcursor INTO @localmgid, @ksgname, @isdeleted, @numberofretry
WHILE (@@FETCH_STATUS = 0)
BEGIN
	
	
	EXEC @rc = dbo.CC_UpholdCCMP4one @localmgid, @ksgname, @isdeleted, @numberofretry
	IF (@rc <> 0 AND @grc = 0)
	BEGIN
		SET @grc = @rc
	END
	IF (@rc = 0 AND @isdeleted = 1) 
	BEGIN
		
		
		DELETE FROM dbo.CC_MonitoringPolicy
			WHERE LocalMGID = @localmgid
			AND KSGName = @ksgname
			AND IsDeleted = @isdeleted
		SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
		IF (@myerror <> 0)
		BEGIN
			RAISERROR('CC_UpholdCCMP: Failed to DELETE FROM dbo.CC_MonitoringPolicy @localmgid(%d), @ksgname(%s).',
				10,-1, @localmgid, @ksgname)
			SET @grc = -1
		END
		IF (@myrowcount <> 1)
		BEGIN
			RAISERROR('CC_UpholdCCMP: Rows deleted (%d) expected be 1 from DELETE FROM dbo.CC_MonitoringPolicy @localmgid(%d), @ksgname(%s).',
				10,-1, @myrowcount, @localmgid, @ksgname)
			SET @grc = -1
		END
	END
	IF (@rc = 0) 
			
			
	BEGIN
		exec @rc = dbo.CC_VerifyCCMP4one @localmgid, @ksgname, @isdeleted, 'CC_UpholdCCMP'
		IF (@rc <> 0 AND @grc = 0)
		BEGIN
			SET @grc = @rc
		END
	END
	
	FETCH NEXT FROM ccmpcursor INTO @localmgid, @ksgname, @isdeleted, @numberofretry
END
DEALLOCATE ccmpcursor




OKOUT:
ERROROUT:



IF (@grc <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RETURN @grc
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


