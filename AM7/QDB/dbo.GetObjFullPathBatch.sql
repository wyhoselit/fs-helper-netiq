IF OBJECT_ID ( 'dbo.GetObjFullPathBatch', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetObjFullPathBatch]
GO


CREATE PROCEDURE [dbo].[GetObjFullPathBatch]
    @cnt int,
	@objid1 int,
	@objid2 int,
	@objid3 int,
	@objid4 int,
	@objid5 int,
	@objid6 int,
	@objid7 int,
	@objid8 int,
	@objid9 int,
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
DECLARE @fullpath1 varchar(255), @fullpath2 varchar(255), @fullpath3 varchar(255),
		@fullpath4 varchar(255), @fullpath5 varchar(255), @fullpath6 varchar(255),
	    @fullpath7 varchar(255), @fullpath8 varchar(255), @fullpath9 varchar(255),
		@fullpath10 varchar(255), @fullpath11 varchar(255), @fullpath12 varchar(255),
		@fullpath13 varchar(255), @fullpath14 varchar(255), @fullpath15 varchar(255),
		@fullpath16 varchar(255), @fullpath17 varchar(255),	@fullpath18 varchar(255),
		@fullpath19 varchar(255),	@fullpath20 varchar(255)

DECLARE @pidx int, @stime int, @rc int
IF (@cnt>20 OR @cnt<1) RETURN -1

exec master..nqp_sp_try 'GetObjFullPathBatch', @pidx output, @stime output

CREATE TABLE #objfullpath (FullPath varchar (255) NULL)

EXEC @rc = dbo.getobjfullpath @objid1, @fullpath1 output
INSERT INTO #objfullpath VALUES (@fullpath1)

IF (@cnt > 1)
BEGIN
  EXEC @rc = dbo.getobjfullpath @objid2, @fullpath2 output
  INSERT INTO #objfullpath VALUES (@fullpath1)
END

IF (@cnt > 2)
BEGIN
  EXEC @rc = dbo.getobjfullpath @objid3, @fullpath3 output
  INSERT INTO #objfullpath VALUES (@fullpath1)
END

IF (@cnt > 3)
BEGIN
  EXEC @rc = dbo.getobjfullpath @objid4, @fullpath4 output
  INSERT INTO #objfullpath VALUES (@fullpath4)
END

IF (@cnt > 4)
BEGIN
  EXEC @rc = dbo.getobjfullpath @objid5, @fullpath5 output
  INSERT INTO #objfullpath VALUES (@fullpath5)
END

IF (@cnt > 5)
BEGIN
  EXEC @rc = dbo.getobjfullpath @objid6, @fullpath6 output
  INSERT INTO #objfullpath VALUES (@fullpath6)
END

IF (@cnt > 6)
BEGIN
  EXEC @rc = dbo.getobjfullpath @objid7, @fullpath7 output
  INSERT INTO #objfullpath VALUES (@fullpath7)
END

IF (@cnt > 7)
BEGIN
  EXEC @rc = dbo.getobjfullpath @objid8, @fullpath8 output
  INSERT INTO #objfullpath VALUES (@fullpath8)
END

IF (@cnt > 8)
BEGIN
  EXEC @rc = dbo.getobjfullpath @objid9, @fullpath9 output
  INSERT INTO #objfullpath VALUES (@fullpath9)
END

IF (@cnt > 9)
BEGIN
  EXEC @rc = dbo.getobjfullpath @objid10, @fullpath10 output
  INSERT INTO #objfullpath VALUES (@fullpath10)
END

IF (@cnt > 10)
BEGIN
  EXEC @rc = dbo.getobjfullpath @objid11, @fullpath11 output
  INSERT INTO #objfullpath VALUES (@fullpath11)
END

IF (@cnt > 11) 
BEGIN
  EXEC @rc = dbo.getobjfullpath @objid12, @fullpath12 output
  INSERT INTO #objfullpath VALUES (@fullpath12)
END

IF (@cnt > 12)
BEGIN
  EXEC @rc = dbo.getobjfullpath @objid13, @fullpath13 output
  INSERT INTO #objfullpath VALUES (@fullpath13)
END

IF (@cnt > 13)
BEGIN
  EXEC @rc = dbo.getobjfullpath @objid14, @fullpath14 output
  INSERT INTO #objfullpath VALUES (@fullpath14)
END

IF (@cnt > 14)
BEGIN
  EXEC @rc = dbo.getobjfullpath @objid15, @fullpath15 output
  INSERT INTO #objfullpath VALUES (@fullpath15)
END

IF (@cnt > 15)
BEGIN
  EXEC @rc = dbo.getobjfullpath @objid16, @fullpath16 output
  INSERT INTO #objfullpath VALUES (@fullpath16)
END

IF (@cnt > 16)
BEGIN
  EXEC @rc = dbo.getobjfullpath @objid17, @fullpath17 output
  INSERT INTO #objfullpath VALUES (@fullpath17)
END

IF (@cnt > 17) 
BEGIN
  EXEC @rc = dbo.getobjfullpath @objid18, @fullpath18 output
  INSERT INTO #objfullpath VALUES (@fullpath18)
END

IF (@cnt > 18)
BEGIN
  EXEC @rc = dbo.getobjfullpath @objid19, @fullpath19 output
  INSERT INTO #objfullpath VALUES (@fullpath19)
END

IF (@cnt > 19)
BEGIN
  EXEC @rc = dbo.getobjfullpath @objid20, @fullpath20 output
  INSERT INTO #objfullpath VALUES (@fullpath20)
END

SELECT FullPath FROM #objfullpath

exec master..nqp_sp_done @pidx, @stime
RETURN @rc


GO


