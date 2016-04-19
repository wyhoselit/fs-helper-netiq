IF OBJECT_ID ( 'dbo.FetchKSStatusByName', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchKSStatusByName]
GO


CREATE PROCEDURE [dbo].[FetchKSStatusByName]
	@kpname varchar(256),
	@versid int,
	@status int output
WITH ENCRYPTION
AS
SELECT @status = Status
    FROM dbo.KS (NOLOCK)
    WHERE Name =  @kpname
	  AND VersID = @versid
IF (@@ROWCOUNT <> 1)
BEGIN
	RAISERROR('FetchKSStatusByName: invalid ksname %s, versid %d',18,-1,@kpname,@versid)
	RETURN -1
END
RETURN 0



GO


