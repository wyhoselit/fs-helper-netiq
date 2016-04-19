IF OBJECT_ID ( 'dbo.Up_ActiveDS_Discovery', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[Up_ActiveDS_Discovery]
GO


CREATE PROCEDURE [dbo].[Up_ActiveDS_Discovery] 
WITH ENCRYPTION 
AS
SET NOCOUNT ON

IF EXISTS (SELECT 1 FROM dbo.KS WHERE Name = 'Discovery_ActiveDS' AND SUBSTRING(BuildID, 1,3) <> '6.0')
	RETURN 0


DECLARE @server varchar(8000), @db varchar(8000), @str varchar(8000), @installpath nvarchar(1000)
DECLARE @HiveName nvarchar(255), @KeyName nvarchar(255), @ValueName nvarchar(255)
DECLARE @rc int

SELECT @server  = CONVERT(nvarchar(255), SERVERPROPERTY('servername'))
SELECT @db	= db_name()

SELECT @HiveName  = 'HKEY_LOCAL_MACHINE'
SELECT @KeyName   = 'SOFTWARE\NetIQ\AppManager\4.0'
SELECT @ValueName = 'InstallPath'
EXEC @rc = master.dbo.xp_regread @HiveName, @KeyName, @ValueName, @installpath OUTPUT 
IF (@@ERROR<>0) OR (@rc<>0)
	RETURN 0

SET @str = '"'+@installpath + '\bin\upgradejobs70.exe" -s ' + @server + ':' + @db + ':: '

SET @str = 'upgradejobs70.exe -s ' + @server + ':' + @db + ':: '



DECLARE @pJobID VARCHAR(8000)
SET @pJobID= ''
SELECT @pJobID = @pJobID + ',' + CAST(ParentJobID AS VARCHAR(15))
	FROM dbo.Job
	WHERE ParentJobID IS NOT NULL
	AND KSName LIKE '%Discovery_ActiveDS'
	AND Status & 0x48000000 = 0  
	and SUBSTRING(BuildID,1,3) < '6.0'
	GROUP BY ParentJobID
SET @pJobID = SUBSTRING(@pJobID, 2, 8000)
IF (@pJobID <> '') 
BEGIN  
	DECLARE @pJobCmd varchar(8000)
	SET @pJobCmd = @str + ' -j ' + @pJobID + ' -m Force -w txt '

	
	EXEC master..xp_cmdshell @pJobCmd,  no_output
	WAITFOR DELAY '00:00:10'
END

CREATE TABLE #ad_ksg (
	KSBag nvarchar(255) NOT NULL,
	VKSID int NOT NULL
)

INSERT #ad_ksg (KSBag, VKSID)
	SELECT DISTINCT '"'+A.Name+'"', A.VirtualKSID
	FROM dbo.VirtualKS A, dbo.VirtualKS B, dbo.MonitoringPolicy C, dbo.KS D
	WHERE A.Status&0x200 = 0x200
	AND A.VirtualKSID = B.ParentVKSID 
	AND B.Name LIKE '%:Discovery_ActiveDS'
	AND A.VirtualKSID = C.VirtualKSID
	AND B.VirtualKSID = D.VirtualKSID
	AND SUBSTRING(D.BuildID,1,3) < '6.0'
	
DECLARE @ksgname varchar(256), @mpJobCmd varchar(8000)
DECLARE ad_ksg_cursor CURSOR FOR 
	SELECT KSBag FROM #ad_ksg
OPEN ad_ksg_cursor
FETCH NEXT FROM ad_ksg_cursor INTO @ksgname
WHILE (@@FETCH_STATUS = 0)
BEGIN
	SET @mpJobCmd = @str
	SET @mpJobCmd = @mpJobCmd + ' -g ' + @ksgname + ' -m Force -w txt'


	
	EXEC master..xp_cmdshell @mpJobCmd,  no_output

	WAITFOR DELAY '00:00:10'

	FETCH NEXT FROM ad_ksg_cursor INTO @ksgname
END
DEALLOCATE ad_ksg_cursor

RETURN 0


GO


