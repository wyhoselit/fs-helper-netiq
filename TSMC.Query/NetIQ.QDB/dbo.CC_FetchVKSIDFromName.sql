IF OBJECT_ID ( 'dbo.CC_FetchVKSIDFromName', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_FetchVKSIDFromName]
GO


CREATE PROCEDURE [dbo].[CC_FetchVKSIDFromName]
	@ksname varchar(256),
	@vksid int OUT
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'CC_FetchVKSIDFromName', @pidx output, @stime output

SELECT @vksid = VirtualKSID FROM dbo.VirtualKS WHERE Name = @ksname
IF (@@ROWCOUNT<>1)
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR('Cannot fetch KS property for KS %s. Object may be deleted or invalid.',18,-1,@ksname)
  RETURN -1
END

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


