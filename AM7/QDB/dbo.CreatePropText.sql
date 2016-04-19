IF OBJECT_ID ( 'dbo.CreatePropText', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreatePropText]
GO


CREATE PROCEDURE [dbo].[CreatePropText]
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

BEGIN TRANSACTION CreatePropText
SAVE TRANSACTION CreatePropText

IF (ISNULL(DATALENGTH(@ds), 0) > 0) OR (@ds IS NULL)
BEGIN
	EXEC @rc = dbo.CreateTextPt @ds, @dspt out
	IF (@rc<>0)
	BEGIN
		ROLLBACK TRANSACTION CreatePropText
		COMMIT TRANSACTION CreatePropText
		RAISERROR('CreatePropText: CreatePropText failed for ds',18,-1)
		RETURN -1
	END
END

IF (ISNULL(DATALENGTH(@param),0) > 0) OR (@param IS NULL)
BEGIN
	EXEC @rc = dbo.CreateTextPt @param, @parampt OUT
	IF (@rc<>0)
	BEGIN
		ROLLBACK TRANSACTION CreatePropText
		COMMIT TRANSACTION CreatePropText
		RAISERROR('CreatePropText: CreatePropText failed for param',18,-1)
		RETURN -1
	END
END

IF (ISNULL(DATALENGTH(@sched),0) > 0) OR (@sched IS NULL)
BEGIN
	EXEC @rc = dbo.CreateTextPt @sched, @schedpt OUT
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION CreatePropText
		COMMIT TRANSACTION CreatePropText
		RAISERROR('CreatePropText: CreatePropText failed for sched',18,-1)
		RETURN -1
	END
END

IF (ISNULL(DATALENGTH(@advance),0) > 0) OR (@advance IS NULL)
BEGIN
	EXEC @rc = dbo.CreateTextPt @advance, @advancept OUT
	IF (@rc<>0)
	BEGIN
		ROLLBACK TRANSACTION CreatePropText
		COMMIT TRANSACTION CreatePropText
		RAISERROR('CreatePropText: CreatePropText failed for advance',18,-1)
		RETURN -1
	END
END

IF (ISNULL(DATALENGTH(@actiondef),0) > 0) OR (@actiondef IS NULL)
BEGIN
	EXEC @rc = dbo.CreateTextPt @actiondef, @actiondefpt OUT
	IF (@rc<>0)
	BEGIN
		ROLLBACK TRANSACTION CreatePropText
		COMMIT TRANSACTION CreatePropText
		RAISERROR('CreatePropText: CreatePropText failed for actiondef',18,-1)
		RETURN -1
	END
END

IF (ISNULL(DATALENGTH(@privateobj),0) > 0) OR (@privateobj IS NULL)
BEGIN
	EXEC @rc = dbo.CreateTextPt @privateobj, @privateobjpt OUT
	IF (@rc<>0)
	BEGIN
		ROLLBACK TRANSACTION CreatePropText
		COMMIT TRANSACTION CreatePropText
		RAISERROR('CreatePropText: CreatePropText failed for privateobj',18,-1)
		RETURN -1
	END
END

INSERT dbo.Props (DataSourceXMLPt, ParameterXMLPt, ScheduleXMLPt, AdvanceXMLPt, ActionDefXMLPt, PrivateObjListXMLPt)
  VALUES (@dspt, @parampt, @schedpt, @advancept, @actiondefpt, @privateobjpt)
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION CreatePropText
	COMMIT TRANSACTION CreatePropText
	RAISERROR('CreatePropText : Can not insert into Props table',18,-1)
	RETURN -1
END

COMMIT TRANSACTION CreatePropText

RETURN @@IDENTITY


GO


