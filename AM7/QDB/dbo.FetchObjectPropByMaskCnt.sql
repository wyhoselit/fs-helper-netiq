IF OBJECT_ID ( 'dbo.FetchObjectPropByMaskCnt', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchObjectPropByMaskCnt]
GO


CREATE PROCEDURE [dbo].[FetchObjectPropByMaskCnt]
	@objid INTEGER,
	@status int,
	@viewid int
WITH ENCRYPTION
AS
DECLARE @rc int
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'FetchObjectPropByMaskCnt', @pidx output, @stime output

IF (@objid IS NULL)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('FetchObjectPropByMaskCnt: can not have null objid ',18,-1)
	RETURN -1 
END

IF (@status = 0)
	SET @status = 0xFF	

IF (@viewid IS NULL)
	SELECT 	@rc=COUNT(*)
		FROM 	dbo.ObjectProp
		WHERE	ObjID=@objid AND Status & @status=Status 
ELSE
	SELECT 	@rc=COUNT(*)
		FROM 	dbo.ObjectProp
		WHERE	ObjID=@objid AND Status & @status=Status AND ViewID = @viewid
IF (@@ERROR <> 0 OR @rc IS NULL)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('FetchObjectPropByMaskCnt: failed in SELECT @rc=COUNT(*) FROM dbo.ObjectProp ... ',
		18,-1)
	RETURN -1 
END

exec master..nqp_sp_done @pidx, @stime
RETURN @rc


GO


