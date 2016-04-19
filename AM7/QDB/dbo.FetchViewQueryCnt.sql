IF OBJECT_ID ( 'dbo.FetchViewQueryCnt', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchViewQueryCnt]
GO


CREATE PROCEDURE [dbo].[FetchViewQueryCnt]
	@viewid int,
	@viewName varchar(20) OUTPUT,
	@count int OUTPUT
WITH ENCRYPTION
AS
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'FetchViewQueryCnt', @pidx output, @stime output

IF (@viewid <= 1) 
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('FetchViewQueryCnt: dynamic view id %d should be greater than 1.', 18, -1, @viewid)
	RETURN -1
END

SELECT @viewName=Name
	FROM dbo.Views
	WHERE ViewID = @viewid
IF (@viewName IS NULL OR @@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('FetchViewQueryCnt: Viewid %d does not exist.', 18, -1, @viewid)
	RETURN -1
END

SELECT @count=COUNT(*) 
	FROM dbo.Query q LEFT OUTER JOIN dbo.Object o
		ON	q.GrpObjID = o.ObjID
	WHERE q.ViewID = @viewid

IF (@@ERROR <> 0) 
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('FetchViewQueryCnt: Failed in SELECT @count=COUNT(*)...', 18, -1)
	RETURN -1
END

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


