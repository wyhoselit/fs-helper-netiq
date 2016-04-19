IF OBJECT_ID ( 'dbo.UpdateMOVersion', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateMOVersion]
GO


CREATE PROCEDURE [dbo].[UpdateMOVersion]
	@machinename varchar(128),
	@filename varchar(255),
	@version varchar(255)
WITH ENCRYPTION
AS
DECLARE @counter int, @filenameshort varchar(255), @componentname varchar(20), @n varchar(1)
SET @filename = UPPER(@filename)
IF (@filename = UPPER('Repository'))
BEGIN
	SELECT @componentname = 'Repository'
	GOTO AfterSetComponentName
END
IF (@filename like UPPER('qexch2k%'))
	SET @filename = UPPER('qexcha.dll')

SELECT @componentname = CASE 
	WHEN @filename LIKE UPPER('qnta%')	THEN 'NT'
	WHEN @filename LIKE UPPER('qwin2ka%')	THEN 'NT'
	WHEN @filename LIKE UPPER('qdotneta%')	THEN 'NT'  
	WHEN @filename LIKE UPPER('qactiveds%') THEN 'ActiveDS'
	WHEN @filename LIKE UPPER('qarcserve%') THEN 'ARCSERVE'
	WHEN @filename LIKE UPPER('Qbkupexec%') THEN 'BKUPEXEC'
	WHEN @filename LIKE UPPER('qbts%') 	THEN 'BTS'
	WHEN @filename LIKE UPPER('qcim%') 	THEN 'CIM'
	WHEN @filename LIKE UPPER('qCommerce%') THEN 'Commerce'
	WHEN @filename LIKE UPPER('qConference%') 	THEN 'Conference'  
	WHEN @filename LIKE UPPER('QDell%') 	THEN 'DELL'
	WHEN @filename LIKE UPPER('qnotes%') 	THEN 'Domino'
	WHEN @filename LIKE UPPER('qexch%') 	THEN 'EXCH'
	WHEN @filename LIKE UPPER('qfwall1%')	THEN 'FIREWALL1'
	WHEN @filename LIKE UPPER('qiis%') 	THEN 'IIS'
	WHEN @filename LIKE UPPER('qmscs%') 	THEN 'MSCS'
	WHEN @filename LIKE UPPER('qmsmq%') 	THEN 'MSMQ'
	WHEN @filename LIKE UPPER('qmts%') 	THEN 'MTS'
	WHEN @filename LIKE UPPER('Qnetfin%') 	THEN 'NETFIN'
	WHEN @filename LIKE UPPER('QNetWorker%') 	THEN 'NETWORKER'
	WHEN @filename LIKE UPPER('Qhpns%') 	THEN 'HPNS'
	WHEN @filename LIKE UPPER('Qorcl%') 	THEN 'Oracle'
	WHEN @filename LIKE UPPER('qproxy%') 	THEN 'Proxy'
	WHEN @filename LIKE UPPER('AMLAYOUT.dll') 	THEN 'Report'
	WHEN @filename LIKE UPPER('qsapprg%') 	THEN 'SAP'
	WHEN @filename LIKE UPPER('qsmex%') 	THEN 'ScanMailExch'
	WHEN @filename LIKE UPPER('Qsiems%') 	THEN 'SIEMENS'
	WHEN @filename LIKE UPPER('qss%') 		THEN 'SITE'
	WHEN @filename LIKE UPPER('qsms%') 	THEN 'SMS'
	WHEN @filename LIKE UPPER('qsna%') 	THEN 'SNA'
	WHEN @filename LIKE UPPER('qsql%') 	THEN 'SQL'
	WHEN @filename LIKE UPPER('qweb%') 	THEN 'WebServices'
	WHEN @filename LIKE UPPER('Qwlbs%') 	THEN 'WLBS'
	WHEN @filename LIKE UPPER('qwmi%') 	THEN 'WMI'
	WHEN @filename LIKE UPPER('qwts%') 	THEN 'WTS'
	
	ELSE NULL 
	END

IF @componentname IS NOT NULL 
	GOTO AfterSetComponentName

SELECT @machinename = UPPER(@machinename)
IF NOT EXISTS (SELECT ObjID FROM dbo.Object (NOLOCK) 
			WHERE Name=@machinename AND Status&0x08000000=0 AND  
			(TypeID IN (SELECT TypeID From fnListAllMachineType(0)) ))

BEGIN
	RAISERROR('UpdateMOVersion: invalid machinename %s',18,-1,@machinename)
	RETURN -1
END

IF CHARINDEX ('.', @filename) > 0
	SELECT @filenameshort = SUBSTRING(@filename,1,CHARINDEX ('.', @filename)-1)



SELECT @n = UPPER(SUBSTRING(@filenameshort,1,1))
IF (@n = 'Q')	
BEGIN
	SELECT @filenameshort = SUBSTRING(@filenameshort,2,255)
	
	SELECT @n = UPPER(SUBSTRING(@filenameshort,LEN(@filenameshort),1))
	IF (@n >= '0' AND @n <= '9')
	BEGIN
		SELECT @filenameshort = SUBSTRING(@filenameshort,1,LEN(@filenameshort)-1)
		SELECT @n = UPPER(SUBSTRING(@filenameshort,LEN(@filenameshort),1))
		IF (@n = 'A')
			SELECT @filenameshort = SUBSTRING(@filenameshort,1,LEN(@filenameshort)-1)
	END
END

SELECT 	@componentname = Name FROM dbo.Component WHERE UPPER(Name) = UPPER(@filenameshort)

AfterSetComponentName:


UPDATE 	dbo.Version SET Version = @version WHERE MachineName = @machinename AND UPPER(Component) = UPPER(@componentname)
IF (@@ERROR<>0)
BEGIN
	RAISERROR('UpdateMOVersion: failed to update Version, machine %s, file %s, version %s',18,-1,@machinename,@filename,@version)
	RETURN -1
END

RETURN 0


GO


