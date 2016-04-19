IF OBJECT_ID ( 'dbo.FetchVirtualKS', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchVirtualKS]
GO


CREATE PROCEDURE [dbo].[FetchVirtualKS]
	@umbrellaksid int,
	@status int OUT,
	@platform int OUT, 
	@name varchar(256) OUT,
	@createtime int OUT, 
	@createusername varchar(30) OUT,
	@versmask int OUT
WITH ENCRYPTION
AS
SELECT 	@name = Name, @status = Status, @platform = Platform, @createtime = CreateTime, @createusername = ISNULL(dbo.fnLookupUserNameFromSID(CreateUserID),''), @versmask = VersID
	FROM 	dbo.VirtualKS 
	WHERE 	VirtualKSID = @umbrellaksid 
IF (@@ROWCOUNT <> 1)
BEGIN
  RAISERROR('FetchVirtualKS: invalid virtualksid %d',18,-1,@umbrellaksid)
  RETURN -1
END

RETURN 0


GO


