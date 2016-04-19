IF OBJECT_ID ( 'dbo.TypeVerify', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[TypeVerify]
GO


CREATE PROCEDURE [dbo].[TypeVerify]
	@filename varchar(255)
WITH ENCRYPTION
AS

DECLARE @serversort int, @servercodepage int
IF (@filename IS NULL OR @filename = '')
BEGIN
  RAISERROR('TypeVerify: invalid filename',18,-1)
  RETURN -1
END
CREATE TABLE #tv (
	dumptype smallint null,
	db varchar(30) null,
	striped smallint null,
	compressed smallint null,
	sequence varchar(6) null,
	volume varchar(6) null,
	devicetype smallint null,
	tbl varchar(30) null,
	dumpsize varchar(15) null,
	stripeset varchar(2) null,
	stripesetname varchar(30) null,
	curseq char(13) null,
	newseq char(13) null,
	createdate char(15) null,
	createtime char(15) null,
	expiredate char(15) null,
	backupstart datetime null,
	backupfinish datetime null,
	serversort int null,
	servercodepage int null,
	tableowner char(30) null,
	operatorname char(30) null,
	processortype int null,
	sqlversionmajor int null,
	sqlversionminor int null,
	sqlversionbuild int null
	) 
IF (@@ERROR<>0)
BEGIN
  RAISERROR('TypeVerify: failed to create temp table #tv',18,-1)
  RETURN -1
END 
INSERT #tv (dumptype,db,striped,compressed,sequence,volume,devicetype,tbl,dumpsize,stripeset,stripesetname,
curseq,newseq,createdate,createtime,expiredate,backupstart,backupfinish,serversort,
servercodepage,tableowner,operatorname,processortype,sqlversionmajor,sqlversionminor,
sqlversionbuild) EXEC dbo.type_verify @filename
IF (@@ERROR<>0) 
BEGIN
  RAISERROR('TypeVerify: failed to insert to #tv',18,-1)
  RETURN -1
END


SELECT @serversort=id, @servercodepage=csid
  FROM master..syscharsets, master..syscurconfigs
  WHERE id = value and config = 1123

IF ((SELECT COUNT(*) FROM #tv)<>3) 
  OR ((SELECT COUNT(*) FROM #tv WHERE serversort=@serversort)<>3)
  OR ((SELECT COUNT(*) FROM #tv WHERE servercodepage=@servercodepage)<>3)
BEGIN
  RAISERROR('TypeVerify: dump file %s does not have three table dumps, or it is of different codepage or sort order from the current server',18,-1,@filename)
  RETURN -1
END

IF (NOT EXISTS (SELECT * FROM #tv WHERE sequence='1' AND tbl='Component'))
  OR (NOT EXISTS (SELECT * FROM #tv WHERE sequence='2' AND tbl='ObjectType'))
  OR (NOT EXISTS (SELECT * FROM #tv WHERE sequence='3' AND tbl='icon'))
BEGIN
  RAISERROR('TypeVerify: invalid dump file %s',18,-1,@filename)
  RETURN -1
END
RETURN 0


GO


