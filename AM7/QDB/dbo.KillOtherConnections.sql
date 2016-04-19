IF OBJECT_ID ( 'dbo.KillOtherConnections', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[KillOtherConnections]
GO


CREATE PROCEDURE [dbo].[KillOtherConnections]
	@progname varchar(255),
	@machinename varchar(255),
	@dbname varchar(30)
WITH ENCRYPTION
AS
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'KillOtherConnections', @pidx output, @stime output


IF IS_SRVROLEMEMBER ('sysadmin') <> 1
BEGIN
  exec master..nqp_sp_done @pidx, @stime
  RETURN 0
END

DECLARE @spid int, @cmd varchar(255), @flag int, @cnt int
SELECT @flag = 0, @cnt = 0
CREATE TABLE #koc (
	spid int NOT NULL 
)

IF (@@ERROR<>0) 
BEGIN
  exec master..nqp_sp_error @pidx
  RETURN -1
END

RETRY:
INSERT #koc SELECT spid FROM master..sysprocesses (NOLOCK) WHERE spid <> @@SPID AND hostname=@machinename AND program_name=@progname AND db_name(dbid)=@dbname

IF (@@ERROR<>0) 
BEGIN
  exec master..nqp_sp_error @pidx
  RETURN -1
END

IF ((SELECT COUNT(*) FROM #koc) <> 0) 
BEGIN
  SELECT @cnt = @cnt + 1, @flag = 0
  IF (@cnt < 1000)
  BEGIN
    DECLARE koc_p CURSOR FOR SELECT spid FROM #koc
    OPEN koc_p
    FETCH NEXT FROM koc_p INTO @spid
    WHILE (@@FETCH_STATUS=0)
    BEGIN
      SELECT @cmd = 'KILL ' + CONVERT(varchar, @spid)
      EXEC (@cmd)
      FETCH NEXT FROM koc_p INTO @spid
    END
    DEALLOCATE koc_p
    TRUNCATE TABLE #koc
    GOTO RETRY
  END
  ELSE BEGIN
    exec master..nqp_sp_error @pidx
    RETURN -1
  END
END
ELSE 
BEGIN
  SELECT @flag = @flag + 1
  TRUNCATE TABLE #koc
  IF (@flag < 7) GOTO RETRY  
END

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


