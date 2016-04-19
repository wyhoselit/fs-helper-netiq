IF OBJECT_ID ( 'dbo.GetMatchingObjList', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetMatchingObjList]
GO


CREATE PROCEDURE [dbo].[GetMatchingObjList]
	@machinename varchar(128),
	@ksname varchar(256)
WITH ENCRYPTION
AS
DECLARE @machineobjid int,@ksid int, @typeid int, @typename varchar(40), 
	@first int, @namelist varchar(255), @objlist varchar(255), 
	@onename varchar(128), @oneobjid int
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'GetMatchingObjList', @pidx output, @stime output

SELECT @machinename=UPPER(@machinename)
SELECT @machineobjid=ObjID
   FROM dbo.Object (NOLOCK)
  WHERE Name=@machinename
	AND TypeID in (SELECT TypeID from dbo.fnListAllMachineType(0) )
	
	AND Status&0x08000000=0
IF (@@ROWCOUNT<>1)
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR('GetMatchingObjList: invalid machinename %s',18,-1,@machinename)
  RETURN -1
END

SELECT @ksid=VirtualKSID FROM dbo.VirtualKS WHERE Name=@ksname
IF (@@ROWCOUNT<>1)
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR('GetMatchingObjList: invalid ksname %s',18,-1,@ksname)
  RETURN -1
END

CREATE TABLE #gmo (typeid int NOT NULL, list varchar(255) NULL)
DECLARE o_p INSENSITIVE CURSOR FOR
    SELECT K.TypeID,T.Name 
    FROM dbo.VirtualKS_ObjectType K, dbo.ObjectType T WHERE K.VirtualKSID=@ksid AND K.TypeID=T.TypeID 
    FOR READ ONLY

OPEN o_p
FETCH NEXT FROM o_p INTO @typeid, @typename
WHILE (@@FETCH_STATUS = 0)
BEGIN
  SELECT @namelist = @typename + ' = "', @objlist = @typename + ' = "', @first=1
  SELECT ObjID,Name INTO #w FROM dbo.Object WHERE RootMachineObjID=@machineobjid AND TypeID=@typeid AND Status&0x08000000=0
nextname:
  SET ROWCOUNT 1
  SELECT @oneobjid=ObjID, @onename=Name FROM #w
  IF (@@ROWCOUNT=1)
  BEGIN
    SET ROWCOUNT 0
    DELETE #w WHERE ObjID=@oneobjid
    IF (@first=0)
      SELECT @namelist = @namelist + ',', @objlist = @objlist + ','
    SELECT @first=0, @objlist = @objlist+RTRIM(CONVERT(varchar(30),@oneobjid)), @namelist = @namelist+@onename
    GOTO nextname
  END
  ELSE
  BEGIN
    SET ROWCOUNT 0
    GOTO nextobj
  END
nextobj:
  SELECT @objlist = @objlist + '"', @namelist = @namelist + '"'
  IF (@first=0)
  BEGIN
    
    INSERT #gmo (typeid, list) VALUES (@typeid, @namelist)
    INSERT #gmo (typeid, list) VALUES (@typeid, @objlist)
    INSERT #gmo (typeid, list) VALUES (@typeid, RTRIM(LTRIM(STR(@typeid))))
  END
  DROP TABLE #w
  FETCH NEXT FROM o_p INTO @typeid, @typename 
END

DEALLOCATE o_p
SELECT list FROM #gmo
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


