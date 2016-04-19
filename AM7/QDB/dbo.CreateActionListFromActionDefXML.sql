IF OBJECT_ID ( 'dbo.CreateActionListFromActionDefXML', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateActionListFromActionDefXML]
GO


CREATE PROCEDURE [dbo].[CreateActionListFromActionDefXML]
	@actiondefxmlpt int, 
	@version int
WITH ENCRYPTION
AS


DECLARE @rc int
DELETE dbo.tmp_actions 
IF (@@ERROR<>0)
BEGIN
	RAISERROR('CreateActionListFromActionDefXML: failed to delete dbo.tmp_actions; TextPointerID', 18,-1, @actiondefxmlpt)
	RETURN -1
END
SELECT @rc = 1
	FROM dbo.tmp_actions (TABLOCKX)
IF (@@ERROR<>0)
BEGIN
	RAISERROR('CreateActionListFromActionDefXML: failed to LOCK table dbo.tmp_actions; TextPointerID', 18,-1, @actiondefxmlpt)
	RETURN -1
END
DECLARE @searchstring varchar(255)
DECLARE @endstring varchar(255)
DECLARE @counter int
DECLARE @startindex int
DECLARE @endindex int
DECLARE @actlocationindex int
DECLARE @status int
SET @counter = 1
SET @endstring = '%</Action>%'

WHILE (1=1)
BEGIN
	SET @searchstring = '%<Action id="'+CONVERT(varchar(5),@counter)+'">%'
	SELECT @startindex = PATINDEX(@searchstring, TextField) 
		FROM dbo.TextPt (NOLOCK)
		WHERE TextPointerID = @actiondefxmlpt
	IF (@startindex <= 0) OR (@startindex IS NULL)
		GOTO outloop
	SELECT @endindex = PATINDEX(@endstring, SUBSTRING(TextField, @startindex, 4000))
		FROM dbo.TextPt (NOLOCK)
		WHERE TextPointerID = @actiondefxmlpt
	IF (@endindex <= 0) OR (@endindex IS NULL)
		GOTO outloop

	
	SELECT @actlocationindex = PATINDEX('%<RunAtMS>%',
		SUBSTRING(TextField, @startindex, @endindex))
		FROM dbo.TextPt (NOLOCK)
		WHERE TextPointerID = @actiondefxmlpt
	IF (@actlocationindex > 0)
	BEGIN
		SET @status = 1
	END
	ELSE
	BEGIN
		SELECT @actlocationindex = PATINDEX('%<RunLocal>%',
			SUBSTRING(TextField, @startindex, @endindex))
			FROM dbo.TextPt (NOLOCK)
			WHERE TextPointerID = @actiondefxmlpt
		IF (@actlocationindex > 0)
		BEGIN
			SET @status = 2
		END
		ELSE
		BEGIN
			SET @status = 3
		END
	END
	INSERT dbo.tmp_actions (actionidx, status, actiontext)
		SELECT @counter, @status, SUBSTRING(TextField, @startindex, @endindex)	
		FROM dbo.TextPt (NOLOCK)
		WHERE TextPointerID = @actiondefxmlpt
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('CreateActionListFromActionDefXML: failed to insert into dbo.tmp_actions; TextPointerID', 18,-1, @actiondefxmlpt)
		RETURN -1
	END
	SET @counter = @counter + 1
END
outloop:
IF NOT EXISTS (SELECT actionidx FROM dbo.tmp_actions)	
	RETURN 0


SET @searchstring = '%<KS ctrl="start" name="%'
SET @endstring = '%">%'
UPDATE dbo.tmp_actions
	SET startindex = PATINDEX (@searchstring, actiontext) + (LEN(@searchstring) - 2)
IF (@@ERROR <> 0) OR EXISTS (SELECT actionidx FROM dbo.tmp_actions WHERE startindex <=0 OR startindex IS NULL)
BEGIN
	RAISERROR('CreateActionListFromActionDefXML: failed to update dbo.tmp_actions with startindex; TextPointerID', 18,-1, @actiondefxmlpt)
	RETURN -1
END
UPDATE dbo.tmp_actions
	SET endindex = PATINDEX (@endstring, SUBSTRING(actiontext, startindex, 400) )
IF (@@ERROR <> 0) OR EXISTS (SELECT actionidx FROM dbo.tmp_actions WHERE endindex <=0 OR endindex IS NULL)
BEGIN
	RAISERROR('CreateActionListFromActionDefXML: failed to update dbo.tmp_actions with endindex; TextPointerID', 18,-1, @actiondefxmlpt)
	RETURN -1
END
UPDATE dbo.tmp_actions
	SET actionksname = SUBSTRING(actiontext, startindex, endindex-1)
IF (@@ERROR <> 0) OR EXISTS (SELECT actionidx FROM dbo.tmp_actions WHERE actionksname IS NULL)
BEGIN
	RAISERROR('CreateActionListFromActionDefXML: failed to update dbo.tmp_actions with actionksname; TextPointerID', 18,-1, @actiondefxmlpt)
	RETURN -1
END
RETURN 0


GO


