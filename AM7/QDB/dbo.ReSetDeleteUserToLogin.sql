IF OBJECT_ID ( 'dbo.ReSetDeleteUserToLogin', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[ReSetDeleteUserToLogin]
GO




CREATE PROCEDURE [dbo].[ReSetDeleteUserToLogin]
	@login  nvarchar(256) = 'sa'
WITH ENCRYPTION
AS
BEGIN

	UPDATE dbo.Job SET SubmitUserID = SUser_SID(@login)
		FROM dbo.Job WHERE dbo.fnLookupUserNameFromSID(SubmitUserID) IS NULL  AND SubmitUserID IS NOT NULL	

	UPDATE dbo.Job SET StopUserID =SUser_SID(@login)
	 	FROM dbo.Job WHERE dbo.fnLookupUserNameFromSID(StopUserID) IS NULL  AND StopUserID IS NOT NULL	

	UPDATE dbo.Job SET PauseUserID = SUser_SID(@login)
	 	FROM dbo.Job WHERE dbo.fnLookupUserNameFromSID(PauseUserID) IS NULL  AND PauseUserID IS NOT NULL	

	UPDATE dbo.EventDetail SET AckUserID = SUser_SID(@login)
	 	FROM dbo.EventDetail WHERE dbo.fnLookupUserNameFromSID(AckUserID) IS NULL  AND AckUserID IS NOT NULL	
END


GO


