IF OBJECT_ID ( 'dbo.FetchViewQueries', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchViewQueries]
GO


CREATE PROCEDURE [dbo].[FetchViewQueries]
	@viewid int
WITH ENCRYPTION
AS
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'FetchViewQueries', @pidx output, @stime output

IF (@viewid <= 1) 
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('FetchViewQueries: dynamic view id %d should be greater than 1.', 18, -1, @viewid)
	RETURN -1
END

SELECT  q.ViewID, q.CreateTime, q.ParentGrpObjID, q.GrpObjID,
	q.RuleID, q.PrecedenceID, o.Name
	FROM dbo.Query q LEFT OUTER JOIN dbo.Object o
		ON	q.GrpObjID = o.ObjID
	WHERE q.ViewID = @viewid
	ORDER BY q.PrecedenceID

IF (@@ERROR <> 0) 
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('FetchViewQueries: Failed in SELECT q.ViewID, q....', 18, -1)
	RETURN -1
END

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


