IF OBJECT_ID ( 'dbo.FetchAllObjectType', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchAllObjectType]
GO


CREATE PROCEDURE [dbo].[FetchAllObjectType]
WITH ENCRYPTION
AS
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'FetchAllObjectType', @pidx output, @stime output

exec dbo.ResetEventAndJobCount

SELECT TypeID, Name
  FROM dbo.ObjectType
  ORDER BY TypeID

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


