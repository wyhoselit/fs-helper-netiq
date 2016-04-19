IF OBJECT_ID ( 'dbo.CreatePrivateObjectXML', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreatePrivateObjectXML]
GO


CREATE PROCEDURE [dbo].[CreatePrivateObjectXML] 
	@ksname varchar(256), 
	@versid int,
	@xml varchar(8000) OUTPUT
WITH ENCRYPTION
AS



DECLARE @styleversion 	varchar(3)
DECLARE @fullpath 	varchar(3)
DECLARE @dropfolderlist varchar(3)
DECLARE @delim 		varchar(3)
DECLARE @pathdelim 	varchar(3)
DECLARE @ksid		int
DECLARE @typename 	varchar(8000)
DECLARE @status 	int

CREATE TABLE #typename (
	TypeName varchar(40) NOT NULL,
	Status int NOT NULL
	)
SELECT  @styleversion = CASE WHEN  Status & 0x80000000 = 0x80000000 THEN '"4"' ELSE '"1"' END,
	@fullpath = CASE WHEN Status & 0x00400000 = 0x00400000 THEN '"1"' ELSE '"0"' END,
	@dropfolderlist = CASE WHEN Status & 0x00200000 = 0x00200000 THEN '"1"' ELSE '"0"' END,
	@delim = CASE WHEN Delimiter IS NULL THEN '","' ELSE '"'+Delimiter+'"' END,
	@pathdelim = CASE WHEN PathDelimiter IS NULL THEN '":"' ELSE '"'+PathDelimiter+'"' END,
	@ksid = KSID
	FROM dbo.KS 
	WHERE Name = @ksname
	AND VersID = @versid
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CreatePrivateObjectXML: Error select KS; KSName = %s ',18,-1,@ksname)
	RETURN -1
END

SET @xml = '<ObjType'
IF (@styleversion = '"4"')
	SET @xml = @xml + ' styleversion='+@styleversion
ELSE
	SET @xml = @xml + ' v3style='+@styleversion
SET @xml = @xml + ' fullpath='+@fullpath
SET @xml = @xml + ' dropfolderlist='+@dropfolderlist
SET @xml = @xml + ' delim='+@delim
IF (@fullpath = '"1"')
	SET @xml = @xml + ' pathdelim='+@pathdelim
SET @xml = @xml + '>
'
INSERT #typename (TypeName, Status)
	SELECT DISTINCT O.Name, K.Status 
	FROM dbo.KS_ObjectType K, dbo.ObjectType O
	WHERE K.KSID = @ksid
	AND K.TypeID = O.TypeID
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CreatePrivateObjectXML: Error insert #typename',18,-1)
	RETURN -1
END

DECLARE type_cursor CURSOR FOR
	SELECT TypeName, Status FROM #typename
OPEN type_cursor
FETCH NEXT FROM type_cursor INTO @typename, @status
WHILE (@@FETCH_STATUS = 0)
BEGIN
	SET @typename = '	<Type name="'+@typename+'">
'
	IF (@status <> 0)
	BEGIN	
		IF (@status & 0x01000000) = 0x01000000 SET @typename = @typename + '		<Detail1>1</Detail1>
'		
		IF (@status & 0x02000000) = 0x02000000 SET @typename = @typename + '		<Detail2>1</Detail2>
'		
		IF (@status & 0x04000000) = 0x04000000 SET @typename = @typename + '		<Detail3>1</Detail3>
'				
		IF (@status & 0x08000000) = 0x08000000 SET @typename = @typename + '		<Detail4>1</Detail4>
'				
		IF (@status & 0x10000000) = 0x10000000 SET @typename = @typename + '		<Detail5>1</Detail5>
'				
		IF (@status & 0x20000000) = 0x20000000 SET @typename = @typename + '		<Detail6>1</Detail6>
'				
		IF (@status & 0x40000000) = 0x40000000 SET @typename = @typename + '		<Detail7>1</Detail7>
'				
		IF (@status & 0x80000000) = 0x80000000 SET @typename = @typename + '		<Detail8>1</Detail8>
'				
	END
	IF DATALENGTH(@typename) >= 8000 
	BEGIN
		DEALLOCATE type_cursor
		RAISERROR('CreatePrivateObjectXML: Error creating ObjectType for KSName = %s ',18,-1,@ksname)
		RETURN -1
	END
	SET @typename = @typename + ' </Type>
'
	SET @xml = @xml + @typename
	FETCH NEXT FROM type_cursor INTO @typename, @status
END
DEALLOCATE type_cursor
SET @xml = @xml + '</ObjType>'
RETURN 0


GO


