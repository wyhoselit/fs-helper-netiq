IF OBJECT_ID ( 'dbo.GetDbUsers', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetDbUsers]
GO


CREATE PROCEDURE [dbo].[GetDbUsers]
WITH ENCRYPTION
AS

SET NOCOUNT ON
Create Table #dbuser
( UserName         varchar(128) NULL,
  GroupName        varchar(128) NULL, 
  LoginName        varchar(128) NULL,
  DefDBName        varchar(64)  NULL,
  UserID   	       varchar(64)  NULL,
  SUserID          varchar(64)  NULL )
INSERT INTO #dbuser exec dbo.sp_helpuserx
IF (@@ERROR<>0)
BEGIN
  RAISERROR('GetDbUsers: failed to insert to #dbuser',18,-1)
  RETURN -1
END
Select distinct UserName, LoginName FROM #dbuser
RETURN 0


GO


