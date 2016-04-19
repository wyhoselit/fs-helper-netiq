IF OBJECT_ID ( 'dbo.FetchObjectTypeNameBatch', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchObjectTypeNameBatch]
GO


CREATE PROCEDURE [dbo].[FetchObjectTypeNameBatch]
	@cnt int, 
	@kpname varchar(256), 
	@versid int,
	@status int output,
	@cnt_type int output,
	@objid1  int, 
	@objid2  int, 
	@objid3  int, 
	@objid4  int, 
	@objid5  int, 
	@objid6  int, 
	@objid7  int, 
	@objid8  int, 
	@objid9  int, 
	@objid10 int, 
	@objid11 int, 
	@objid12 int, 
	@objid13 int, 
	@objid14 int, 
	@objid15 int, 
	@objid16 int, 
	@objid17 int, 
	@objid18 int, 
	@objid19 int, 
	@objid20 int 
WITH ENCRYPTION
AS
DECLARE @pidx int, @stime int, @rc int
DECLARE @typename1 varchar(40), @typename2 varchar(40), @typename3 varchar(40),
		@typename4 varchar(40), @typename5 varchar(40), @typename6 varchar(40),
	    @typename7 varchar(40), @typename8 varchar(40), @typename9 varchar(40),
		@typename10 varchar(40), @typename11 varchar(40), @typename12 varchar(40),
		@typename13 varchar(40), @typename14 varchar(40), @typename15 varchar(40),
		@typename16 varchar(40), @typename17 varchar(40),	@typename18 varchar(40),
		@typename19 varchar(40),	@typename20 varchar(40)

IF (@cnt>20 OR @cnt<1) RETURN -1

exec master..nqp_sp_try 'FetchObjectTypeNameBatch', @pidx output, @stime output

CREATE TABLE #objtypename (TypeName varchar (40) NULL)

EXEC @rc = dbo.FetchKSStatusByName @kpname, @versid, @status output
IF (@rc <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('FetchObjectTypeNameBatch: FetchKSStatusByName failed, ksname %s, versid %d',18,-1,@kpname,@versid)
	RETURN -1
END

EXEC @rc = dbo.FetchObjectTypeName @objid1, @typename1 output
INSERT INTO #objtypename VALUES (@typename1)

IF (@cnt > 1)
BEGIN
  EXEC @rc = dbo.FetchObjectTypeName @objid2, @typename2 output
  INSERT INTO #objtypename VALUES (@typename2)
END

IF (@cnt > 2)
BEGIN
  EXEC @rc = dbo.FetchObjectTypeName @objid3, @typename3 output
  INSERT INTO #objtypename VALUES (@typename3)
END

IF (@cnt > 3)
BEGIN
  EXEC @rc = dbo.FetchObjectTypeName @objid4, @typename4 output
  INSERT INTO #objtypename VALUES (@typename4)
END

IF (@cnt > 4)
BEGIN
  EXEC @rc = dbo.FetchObjectTypeName @objid5, @typename5 output
  INSERT INTO #objtypename VALUES (@typename5)
END

IF (@cnt > 5)
BEGIN
  EXEC @rc = dbo.FetchObjectTypeName @objid6, @typename6 output
  INSERT INTO #objtypename VALUES (@typename6)
END

IF (@cnt > 6)
BEGIN
  EXEC @rc = dbo.FetchObjectTypeName @objid7, @typename7 output
  INSERT INTO #objtypename VALUES (@typename7)
END

IF (@cnt > 7)
BEGIN
  EXEC @rc = dbo.FetchObjectTypeName @objid8, @typename8 output
  INSERT INTO #objtypename VALUES (@typename8)
END

IF (@cnt > 8)
BEGIN
  EXEC @rc = dbo.FetchObjectTypeName @objid9, @typename9 output
  INSERT INTO #objtypename VALUES (@typename9)
END

IF (@cnt > 9)
BEGIN
  EXEC @rc = dbo.FetchObjectTypeName @objid10, @typename10 output
  INSERT INTO #objtypename VALUES (@typename10)
END

IF (@cnt > 10)
BEGIN
  EXEC @rc = dbo.FetchObjectTypeName @objid11, @typename11 output
  INSERT INTO #objtypename VALUES (@typename11)
END

IF (@cnt > 11) 
BEGIN
  EXEC @rc = dbo.FetchObjectTypeName @objid12, @typename12 output
  INSERT INTO #objtypename VALUES (@typename12)
END

IF (@cnt > 12)
BEGIN
  EXEC @rc = dbo.FetchObjectTypeName @objid13, @typename13 output
  INSERT INTO #objtypename VALUES (@typename13)
END

IF (@cnt > 13)
BEGIN
  EXEC @rc = dbo.FetchObjectTypeName @objid14, @typename14 output
  INSERT INTO #objtypename VALUES (@typename14)
END

IF (@cnt > 14)
BEGIN
  EXEC @rc = dbo.FetchObjectTypeName @objid15, @typename15 output
  INSERT INTO #objtypename VALUES (@typename15)
END

IF (@cnt > 15)
BEGIN
  EXEC @rc = dbo.FetchObjectTypeName @objid16, @typename16 output
  INSERT INTO #objtypename VALUES (@typename16)
END

IF (@cnt > 16)
BEGIN
  EXEC @rc = dbo.FetchObjectTypeName @objid17, @typename17 output
  INSERT INTO #objtypename VALUES (@typename17)
END

IF (@cnt > 17) 
BEGIN
  EXEC @rc = dbo.FetchObjectTypeName @objid18, @typename18 output
  INSERT INTO #objtypename VALUES (@typename18)
END

IF (@cnt > 18)
BEGIN
  EXEC @rc = dbo.FetchObjectTypeName @objid19, @typename19 output
  INSERT INTO #objtypename VALUES (@typename19)
END

IF (@cnt > 19)
BEGIN
  EXEC @rc = dbo.FetchObjectTypeName @objid20, @typename20 output
  INSERT INTO #objtypename VALUES (@typename20)
END

SELECT @cnt_type = COUNT(DISTINCT TypeName) FROM #objtypename

SELECT DISTINCT TypeName FROM #objtypename

exec master..nqp_sp_done @pidx, @stime
RETURN @rc


GO


