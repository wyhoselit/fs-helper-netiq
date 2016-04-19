IF OBJECT_ID ( 'dbo.UpdatePropText', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdatePropText]
GO


CREATE PROCEDURE [dbo].[UpdatePropText]
	@propid int,
	@ds text,
	@param text,
	@sched text,
	@advance text,
	@actiondef text,
	@privateobj text
WITH ENCRYPTION
AS
DECLARE @rc int
DECLARE @dspt int, @parampt int, @schedpt int, @advancept int, @actiondefpt int, @privateobjpt int

BEGIN TRANSACTION UpdatePropText
SAVE TRANSACTION UpdatePropText

IF (ISNULL(DATALENGTH(@ds),0) > 0) OR (@ds IS NOT NULL)
BEGIN
	EXEC @rc = dbo.CreateTextPt @ds, @dspt OUT
	IF (@rc <> 0)
	BEGIN
		ROLLBACK TRANSACTION UpdatePropText
		COMMIT TRANSACTION UpdatePropText
		RAISERROR('UpdatePropText : CreateTextField for ds failed, PropID = %d',18,-1,@propid)
		RETURN -1
	END
END

IF (ISNULL(DATALENGTH(@param),0) > 0) OR (@param IS NOT NULL)
BEGIN
	EXEC @rc = dbo.CreateTextPt @param, @parampt OUT
	IF (@rc<>0)
	BEGIN
		ROLLBACK TRANSACTION UpdatePropText
		COMMIT TRANSACTION UpdatePropText
		RAISERROR('UpdatePropText : CreateTextField for param failed, PropID = %d',18,-1,@propid)
		RETURN -1
	END
END

IF (ISNULL(DATALENGTH(@sched),0) > 0) OR (@sched IS NOT NULL)
BEGIN
	EXEC @rc = dbo.CreateTextPt @sched, @schedpt OUT
	IF (@rc<>0)
	BEGIN
		ROLLBACK TRANSACTION UpdatePropText
		COMMIT TRANSACTION UpdatePropText
		RAISERROR('UpdatePropText : CreateTextField for sched failed, PropID = %d',18,-1,@propid)
		RETURN -1
	END
END

IF (ISNULL(DATALENGTH(@advance),0) > 0) OR (@advance IS NOT NULL)
BEGIN
	EXEC @rc = dbo.CreateTextPt @advance, @advancept OUT
	IF (@rc<>0)
	BEGIN
		ROLLBACK TRANSACTION UpdatePropText
		COMMIT TRANSACTION UpdatePropText
		RAISERROR('UpdatePropText : CreateTextField for advance failed, PropID = %d',18,-1,@propid)
		RETURN -1
	END
END

IF (ISNULL(DATALENGTH(@actiondef),0) > 0) OR (@actiondef IS NOT NULL)
BEGIN
	EXEC @rc = dbo.CreateTextPt @actiondef, @actiondefpt OUT
	IF (@rc<>0)
	BEGIN
		ROLLBACK TRANSACTION UpdatePropText
		COMMIT TRANSACTION UpdatePropText
		RAISERROR('UpdatePropText : CreateTextField for actiondef failed, PropID = %d',18,-1,@propid)
		RETURN -1
	END
END

IF (ISNULL(DATALENGTH(@privateobj),0) > 0) OR (@privateobj IS NOT NULL)
BEGIN
	EXEC @rc = dbo.CreateTextPt @privateobj, @privateobjpt OUT
	IF (@rc<>0)
	BEGIN
		ROLLBACK TRANSACTION UpdatePropText
		COMMIT TRANSACTION UpdatePropText
		RAISERROR('UpdatePropText : CreateTextField for privateobj failed, PropID = %d',18,-1,@propid)
		RETURN -1
	END
END

UPDATE 	dbo.Props
	SET	DataSourceXMLPt=ISNULL(@dspt,DataSourceXMLPt),
		ParameterXMLPt=ISNULL(@parampt, ParameterXMLPt),
		ScheduleXMLPt=ISNULL(@schedpt, ScheduleXMLPt),
		AdvanceXMLPt=ISNULL(@advancept, AdvanceXMLPt),
		ActionDefXMLPt=ISNULL(@actiondefpt, ActionDefXMLPt),
		PrivateObjListXMLPt=ISNULL(@privateobjpt, PrivateObjListXMLPt)
	WHERE	PropID = @propid
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION UpdatePropText
	COMMIT TRANSACTION UpdatePropText
	RAISERROR('UpdatePropText : unable to update Props table for PropID= %d',18,-1,@propid)
	RETURN -1
END

COMMIT TRANSACTION UpdatePropText

RETURN 0


GO


