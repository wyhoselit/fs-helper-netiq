IF OBJECT_ID ( 'dbo.GetMaxTypeID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetMaxTypeID]
GO


CREATE PROCEDURE [dbo].[GetMaxTypeID]
    @typeid int output
WITH ENCRYPTION
AS
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'GetMaxTypeID', @pidx output, @stime output
SELECT @typeid = MAX(TypeID) FROM dbo.ObjectType (NOLOCK)
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


