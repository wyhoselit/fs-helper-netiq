IF OBJECT_ID ( 'dbo.GetLogonByType', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetLogonByType]
GO


CREATE PROCEDURE [dbo].[GetLogonByType]
	@logontype int
WITH ENCRYPTION
AS
IF (@logontype=2)
BEGIN
  
  SELECT MachineName,LogonTime
    FROM dbo.Logon
    WHERE Type=@logontype AND LogonTime=(SELECT MAX(LogonTime) FROM dbo.Logon WHERE Type=@logontype)
END
ELSE
  
  SELECT MachineName,LogonTime
    FROM dbo.Logon
    WHERE Type=@logontype
IF (@@ERROR<>0)
BEGIN
  RAISERROR('GetLogonComponent: failed',18,-1)
  RETURN -1
END
RETURN 0


GO


