IF OBJECT_ID ( 'dbo.GrantRevokeBasicExecute', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GrantRevokeBasicExecute]
GO


CREATE PROCEDURE [dbo].[GrantRevokeBasicExecute] 
      @username varchar(128),
      @status   varchar(20)   
WITH ENCRYPTION
AS

DECLARE @ifadmin int, @count2 int, @maxcount2 int


IF UPPER(SUBSTRING(@status,2,1))='F'
	SELECT @status = 'OFF'
ELSE
	SELECT @status = 'ON'


IF NOT EXISTS (SELECT * FROM dbo.sysusers WHERE name = @username)
BEGIN
	RAISERROR('GrantRevokeBasiceExecute: invalid username %s',18,-1,@username)
	RETURN -1019
END
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('GrantRevokeBasiceExecute: failed in IF NOT EXISTS (SELECT * FROM dbo.sysusers WHERE name = @username), username %s',
		18,-1,@username)
	RETURN -1
END


EXEC @ifadmin = dbo.checkifadmin @username

CREATE TABLE #temp2 (name varchar(128))
DECLARE @spname varchar(128)
INSERT INTO #temp2 SELECT name FROM sysobjects WHERE type = 'P'  OR type = 'FN'

SELECT @count2 = 1, @status = UPPER(@status)
SELECT @maxcount2 = COUNT(name) FROM #temp2

SET ROWCOUNT @count2 
SELECT @spname = name FROM #temp2
SET ROWCOUNT 0

WHILE (@count2 <= @maxcount2)
BEGIN
  IF (@status = 'ON')
  BEGIN
    IF (@ifadmin = 1)
    BEGIN
      EXEC ('GRANT EXECUTE ON ' +@spname+ ' TO [' +@username+ '] WITH GRANT OPTION')  
    END
    ELSE
    BEGIN 
      EXEC ('GRANT EXECUTE ON ' +@spname+ ' TO [' +@username+']') 
    END
  END
  ELSE
  BEGIN









    EXEC ('REVOKE EXECUTE ON ' +@spname+ ' FROM [' +@username+ '] CASCADE')

  END
  SELECT @count2 = @count2 + 1

  SET ROWCOUNT @count2
  SELECT @spname=name FROM #temp2
  SET ROWCOUNT 0
END
RETURN 0


GO


