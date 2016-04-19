IF OBJECT_ID ( 'dbo.VirtualKS_dtr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[VirtualKS_dtr]
GO


CREATE TRIGGER [dbo].[VirtualKS_dtr] ON dbo.VirtualKS
WITH ENCRYPTION
FOR DELETE 
AS
IF (@@ROWCOUNT=0) RETURN
DECLARE @mt int, @stime int, @pidx int
exec master..nqp_dtrig_try 'VirtualKS', @pidx output, @stime output
EXEC master..nq_time @mt output
UPDATE dbo.modtime
  SET del=CASE WHEN @mt>del THEN @mt ELSE del END
  WHERE tabid=7 
exec master..nqp_dtrig_done @pidx, @stime


GO


