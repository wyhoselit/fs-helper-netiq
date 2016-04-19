IF OBJECT_ID ( 'dbo.VirtualKS_iutr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[VirtualKS_iutr]
GO


CREATE TRIGGER [dbo].[VirtualKS_iutr] ON dbo.VirtualKS
WITH ENCRYPTION
FOR INSERT,UPDATE 
AS
  IF (@@ROWCOUNT=0) RETURN
  SET NOCOUNT ON
  DECLARE @mt int, @stime int, @pidx int
  exec master..nqp_iutrig_try 'VirtualKS', @pidx output, @stime output
  EXEC master..nq_time @mt output 
  UPDATE dbo.modtime
   SET ins_upt=CASE WHEN @mt>ins_upt THEN @mt ELSE ins_upt END
    WHERE tabid=7 
exec master..nqp_iutrig_done @pidx, @stime


GO


