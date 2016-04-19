IF OBJECT_ID ( 'dbo.GrantRevokeBasicRights', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GrantRevokeBasicRights]
GO


CREATE PROCEDURE [dbo].[GrantRevokeBasicRights] 
      @username varchar(128),
      @status   varchar(20)   
WITH ENCRYPTION
AS
DECLARE @ifadmin int


IF UPPER(SUBSTRING(@status,2,1))='F'
  SELECT @status = 'OFF'
ELSE
  SELECT @status = 'ON'


IF NOT EXISTS (SELECT * FROM dbo.sysusers WHERE name = @username)
BEGIN
	RAISERROR('GrantRevokeBasicRights: invalid username %s',18,-1,@username)
	RETURN -1019
END

SELECT @status = UPPER(@status)
EXEC @ifadmin = dbo.checkifadmin @username 

CREATE TABLE #temp(name varchar(128))
DECLARE @count int, @maxcount int
DECLARE @spname varchar(128)

IF (@status = 'ON')
BEGIN

  IF (@ifadmin = 0)
  BEGIN
    INSERT INTO #temp SELECT distinct storedprocedure FROM dbo.Ssp WHERE rightid <> 8000  
  END
  ELSE
  BEGIN
    INSERT INTO #temp SELECT distinct storedprocedure FROM dbo.Ssp  
  END
 
  SELECT @count = 1
  SELECT @maxcount = COUNT(name) FROM #temp

  SET ROWCOUNT @count 
  SELECT @spname = name FROM #temp
  SET ROWCOUNT 0

  WHILE (@count <= @maxcount)
  BEGIN

	IF (@ifadmin = 1)
	BEGIN 
	  EXEC ('GRANT EXECUTE ON ' +@spname+ ' FROM [' +@username+ '] WITH GRANT OPTION') 
	END 
	ELSE
	BEGIN 
	  EXEC ('GRANT EXECUTE ON ' +@spname+ ' FROM [' +@username+']') 
	END

    SELECT @count = @count + 1

    SET ROWCOUNT @count
    SELECT @spname=name FROM #temp
    SET ROWCOUNT 0
  END
END
ELSE
BEGIN

  IF (@ifadmin = 1)
  BEGIN
    INSERT INTO #temp SELECT distinct storedprocedure FROM dbo.Ssp WHERE rightid <> 8000 
  END
  ELSE
  BEGIN
    INSERT INTO #temp SELECT distinct storedprocedure FROM dbo.Ssp  
  END
   
  SELECT @count = 1
  SELECT @maxcount = COUNT(name) FROM #temp

  SET ROWCOUNT @count 
  SELECT @spname = name FROM #temp
  SET ROWCOUNT 0

  WHILE (@count <= @maxcount)
  BEGIN









    EXEC ('REVOKE EXECUTE ON ' +@spname+ ' FROM [' +@username+ '] CASCADE') 

    SELECT @count = @count + 1

    SET ROWCOUNT @count
    SELECT @spname=name FROM #temp
    SET ROWCOUNT 0
  END
END

RETURN 0


GO


