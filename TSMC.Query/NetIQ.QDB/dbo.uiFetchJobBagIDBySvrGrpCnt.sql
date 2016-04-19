IF OBJECT_ID ( 'dbo.uiFetchJobBagIDBySvrGrpCnt', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[uiFetchJobBagIDBySvrGrpCnt]
GO


CREATE PROCEDURE [dbo].[uiFetchJobBagIDBySvrGrpCnt]
	@objgrpid int
WITH ENCRYPTION
AS
DECLARE @rc int
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'uiFetchJobBagIDBySvrGrpCnt', @pidx output, @stime output
SELECT @rc = COUNT(VirtualJobID)
 FROM dbo.VirtualJob (NOLOCK)
  WHERE ObjectGroupID = @objgrpid
exec master..nqp_sp_done @pidx, @stime
RETURN @rc


GO


