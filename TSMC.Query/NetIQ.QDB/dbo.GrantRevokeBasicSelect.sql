IF OBJECT_ID ( 'dbo.GrantRevokeBasicSelect', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GrantRevokeBasicSelect]
GO


CREATE PROCEDURE [dbo].[GrantRevokeBasicSelect] 
      @username varchar(128),
      @status   varchar(20)   
WITH ENCRYPTION
AS

DECLARE @ifadmin int
DECLARE @count1 int 
DECLARE @maxcount1 int
DECLARE @tablename varchar(128)


IF UPPER(SUBSTRING(@status,2,1))='F'
  SELECT @status = 'OFF'
ELSE
  SELECT @status = 'ON'


IF NOT EXISTS (SELECT * FROM dbo.sysusers WHERE name = @username)
BEGIN
	RAISERROR('GrantRevokeBasicSelect: invalid username %s',18,-1,@username)
	RETURN -1019
END
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('GrantRevokeBasicSelect: failed in IF NOT EXISTS (SELECT * FROM dbo.sysusers WHERE name = @username), username %s',
		18,-1,@username)
	RETURN -1
END



EXEC @ifadmin = dbo.checkifadmin @username 

CREATE TABLE #temp1 (name varchar(128))
INSERT INTO #temp1 SELECT name FROM sysobjects WHERE type = 'U' or type ='V'  OR type = 'IF' OR type = 'TF'
SELECT @count1 = 1, @status = UPPER(@status)
SELECT @maxcount1 = COUNT(name) FROM #temp1

SET ROWCOUNT @count1 
SELECT @tablename = name FROM #temp1
SET ROWCOUNT 0

WHILE (@count1 <= @maxcount1)
BEGIN
  IF (@status = 'ON')
  BEGIN
    IF (@ifadmin = 1)
    BEGIN
      EXEC ('GRANT SELECT ON ' +@tablename+ ' TO [' +@username+ '] WITH GRANT OPTION')  
    END
    ELSE
    BEGIN
      EXEC ('GRANT SELECT ON ' +@tablename+ ' TO [' +@username+']') 
    END
  END
  ELSE
  BEGIN









    EXEC ('REVOKE SELECT ON ' +@tablename+ ' FROM [' +@username+ '] CASCADE')

  END
  SELECT @count1 = @count1 + 1

  SET ROWCOUNT @count1 
  SELECT @tablename=name FROM #temp1 
  SET ROWCOUNT 0
END
RETURN 0


GO


