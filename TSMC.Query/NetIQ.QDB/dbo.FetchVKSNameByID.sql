IF OBJECT_ID ( 'dbo.FetchVKSNameByID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchVKSNameByID]
GO



CREATE PROCEDURE [dbo].[FetchVKSNameByID]
	@vksid int,
	@name varchar(256) output
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'FetchVKSNameByID', @pidx output, @stime output

SELECT @name=Name
 FROM dbo.VirtualKS (NOLOCK)
  WHERE VirtualKSID=@vksid
IF (@@ROWCOUNT <> 1)
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR('FetchVKSNameByID: invalid virtualksid %d', 18, -1, @vksid)
  RETURN -1
END 
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


