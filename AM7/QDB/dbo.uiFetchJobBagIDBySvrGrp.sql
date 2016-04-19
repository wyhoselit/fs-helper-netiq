IF OBJECT_ID ( 'dbo.uiFetchJobBagIDBySvrGrp', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[uiFetchJobBagIDBySvrGrp]
GO


CREATE PROCEDURE [dbo].[uiFetchJobBagIDBySvrGrp]
    @objgrpid int
WITH ENCRYPTION
AS
  SET NOCOUNT ON
  DECLARE @stime int, @pidx int
  exec master..nqp_sp_try 'uiFetchJobBagIDBySvrGrp', @pidx output, @stime output
  SELECT VirtualJobID
   FROM dbo.VirtualJob (NOLOCK)
    WHERE ObjectGroupID = @objgrpid
  exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


