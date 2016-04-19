IF OBJECT_ID ( 'dbo.CreatePropID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreatePropID]
GO


CREATE PROCEDURE [dbo].[CreatePropID]
	@ds int,
	@param int,
	@sched int,
	@advance int,
	@actiondef int,
	@privateobj int
WITH ENCRYPTION
AS
IF @ds IS NULL SELECT @ds = -1
IF @param IS NULL SELECT @param = -1
IF @sched IS NULL SELECT @sched = -1
IF @advance IS NULL SELECT @advance = -1
IF @actiondef IS NULL SELECT @actiondef = -1
IF @privateobj IS NULL SELECT @privateobj = -1 
INSERT dbo.Props (DataSourceXMLPt, ParameterXMLPt, ScheduleXMLPt, AdvanceXMLPt, ActionDefXMLPt, PrivateObjListXMLPt)
  VALUES (@ds, @param, @sched, @advance, @actiondef, @privateobj)
IF (@@ERROR<>0)
BEGIN
	RAISERROR('CreatePropID : Can not insert into Props table',18,-1)
	RETURN -1
END
RETURN @@IDENTITY


GO


