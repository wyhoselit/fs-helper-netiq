IF OBJECT_ID ( 'dbo.FetchVirtualKSByName', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchVirtualKSByName]
GO


CREATE PROCEDURE [dbo].[FetchVirtualKSByName]
	@vksid int OUTPUT,
	@status int OUTPUT,
 	@platform int OUTPUT,  
	@name varchar(256),
	@createtime int OUTPUT,
	@createusername varchar(30) OUTPUT,
	@versmask int OUTPUT
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'FetchVirtualKSByName', @pidx output, @stime output

SELECT @vksid=VirtualKSID, @status=Status,@platform=Platform,@createtime=CreateTime, @createusername = dbo.fnLookupUserNameFromSID(CreateUserID), @versmask = VersID
	FROM dbo.VirtualKS WHERE Name=@name
IF (@@ROWCOUNT <> 1)
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR('FetchVirtualKSByName: invalid ksname %s', 18, -1, @name)
  RETURN -1
END 
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


