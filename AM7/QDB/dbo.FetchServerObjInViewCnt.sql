IF OBJECT_ID ( 'dbo.FetchServerObjInViewCnt', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchServerObjInViewCnt]
GO


CREATE PROCEDURE [dbo].[FetchServerObjInViewCnt]
		@viewid int
WITH ENCRYPTION
AS
DECLARE @rc int
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'FetchServerObjInViewCnt', @pidx output, @stime output
SELECT @rc = COUNT(V.ObjID)
  FROM dbo.ViewHierarchy V (NOLOCK), dbo.Object O (NOLOCK), dbo.ObjectType T (NOLOCK)
  WHERE V.ObjID = O.ObjID 
	AND O.TypeID = T.TypeID
	AND V.ViewID = @viewid
	AND V.Status & 0x08000000 = 0
	AND O.Status & 0x08000000 = 0
	AND (T.VTypeID = 1001 OR T.VTypeID IN (SELECT TypeID From fnListAllMachineType(0)))
	
	AND T.Name <> 'NT_CPUFolder'
	AND T.Name <> 'UNIX_CPUFolder'

exec master..nqp_sp_done @pidx, @stime
RETURN @rc


GO


