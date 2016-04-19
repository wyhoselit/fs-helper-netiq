IF OBJECT_ID ( 'dbo.GrantRevokeRight', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GrantRevokeRight]
GO


CREATE PROCEDURE [dbo].[GrantRevokeRight] 
      @username varchar(128),
      @rightid  int,
      @status   varchar(20)   
WITH ENCRYPTION
AS
DECLARE @spname varchar(128), @l_status  varchar(20)
DECLARE @count int, @maxcount int, @val int
DECLARE @ifadmin int


IF UPPER(SUBSTRING(@status,2,1))='F'
  SELECT @status = 'OFF'
ELSE
  SELECT @status = 'ON'


IF NOT EXISTS (SELECT * FROM dbo.sysusers WHERE name = @username)
BEGIN
	RAISERROR('GrantRevokeRight: invalid username %s',18,-1,@username)
	RETURN -1019
END


IF (SELECT MAX(R.Value) FROM dbo.SRoleRight R,dbo.SUser U WHERE R.RightID=@rightid AND U.UserName=@username AND R.RoleID=U.RoleID)=1
BEGIN
	SELECT @status = 'ON'
END


EXEC @ifadmin = dbo.checkifadmin @username 

CREATE TABLE #temp(name varchar(128))


IF (@rightid <> 1002)
  INSERT INTO #temp SELECT distinct storedprocedure FROM dbo.Ssp (NOLOCK) WHERE rightid = @rightid 
ELSE
  INSERT INTO #temp SELECT distinct storedprocedure FROM dbo.Ssp (NOLOCK) WHERE rightid in (@rightid, 1001) 
SELECT @count = 1, @status = UPPER(@status)
SELECT @maxcount = COUNT(name) FROM #temp

WHILE (@count <= @maxcount)
BEGIN
  SET ROWCOUNT @count
  SELECT @spname=name FROM #temp
  SET ROWCOUNT 0

  
  SELECT @val = MAX(Value)
    FROM dbo.SRoleRight R (NOLOCK), dbo.Ssp S (NOLOCK), dbo.SUserRole U (NOLOCK)
    WHERE R.RightID = S.rightid 
    AND  R.RoleID = U.RoleID 
    AND R.RightID <> @rightid
    AND S.storedprocedure = @spname
    AND U.UserName = @username  

  IF (@@ROWCOUNT > 0 AND @val > 0)
    SELECT @l_status = 'ON'
  ELSE
    SELECT @l_status = @status
 
  IF (@l_status = 'ON')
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
  SELECT @count = @count + 1
END
RETURN 0


GO


