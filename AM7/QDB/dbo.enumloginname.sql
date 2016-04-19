IF OBJECT_ID ( 'dbo.enumloginname', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[enumloginname]
GO


CREATE PROCEDURE [dbo].[enumloginname]
	@tablename varchar(16)
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @acctname varchar(128), @s varchar(255)
CREATE TABLE #xp (acctname varchar(128), type varchar(30), privilege varchar(30), 
	loginname varchar(30), permission varchar(128) NULL)
CREATE TABLE #yp (acctname varchar(128))
CREATE TABLE #zp (acctname varchar(128), type varchar(30), privilege varchar(30), 
	loginname varchar(30) NULL, permission varchar(128) NULL)
INSERT INTO #xp EXEC master..xp_logininfo
IF (@@ERROR <> 0)
BEGIN
  RETURN -1
END
SET ROWCOUNT 1
SELECT @acctname=acctname FROM #xp WHERE type = 'local group' OR type = 'global group'
SET ROWCOUNT 0
WHILE (@acctname IS NOT NULL)
BEGIN

  DELETE #xp WHERE acctname=@acctname

  IF (NOT EXISTS (SELECT * FROM #yp WHERE acctname=@acctname))
  BEGIN
    INSERT #yp VALUES (@acctname)
    TRUNCATE TABLE #zp
    INSERT INTO #zp EXEC master..xp_logininfo @acctname, 'members'
    IF (@@ERROR <> 0)
    BEGIN 
      RETURN -1
    END
    UPDATE #zp SET loginname='guest' WHERE loginname IS NULL
    IF (@@ERROR <> 0)
    BEGIN
      RETURN -1
    END
    DELETE #zp FROM #zp Z, #yp Y WHERE Z.acctname=Y.acctname 
    INSERT INTO #xp SELECT * FROM #zp
  END
  SELECT @acctname = NULL
  SET ROWCOUNT 1
  SELECT @acctname=acctname FROM #xp WHERE type = 'local group' OR type = 'global group'
  SET ROWCOUNT 0
END
UPDATE #xp SET permission=NULL
UPDATE #xp SET permission = S.name FROM #xp X, dbo.sysusers S WHERE SUSER_ID(X.loginname)=S.suid

UPDATE #xp SET permission =  USER_NAME(s.uid)
  FROM dbo.sysalternates a,dbo.sysusers s
  WHERE permission IS NULL AND SUSER_ID(loginname)=a.suid AND a.altsuid=s.suid 

UPDATE #xp SET permission = 'dbo' WHERE loginname='sa' AND permission IS NULL
EXEC ('INSERT INTO '+@tablename+' SELECT DISTINCT * FROM #xp')


GO


