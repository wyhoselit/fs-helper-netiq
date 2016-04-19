IF OBJECT_ID ( 'dbo.GetMatchingObjListEx', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetMatchingObjListEx]
GO


CREATE PROCEDURE [dbo].[GetMatchingObjListEx]
	@machinename varchar(128),
	@ksname varchar(256)
WITH ENCRYPTION
AS
SET NOCOUNT ON
CREATE TABLE #tmp1 (onetwothree int)
CREATE TABLE #tobedeleted (TypeID INT, ObjID INT)
CREATE TABLE #w (ObjID INT, Name VARCHAR(128), TypeID INT)

DECLARE @objectname varchar(128), @objectid int
DECLARE @machineobjid int,@ksid int, @typeid int, @typename varchar(40), 
	@d varbinary(16)
DECLARE @stime int, @pidx int

INSERT #tmp1 Values (1)
INSERT #tmp1 Values (2)
INSERT #tmp1 Values (3)

BEGIN TRANSACTION GetMatchingObjListEx
SAVE TRANSACTION GetMatchingObjListEx

SELECT @stime = 1 FROM dbo.tmpMatchingObjList(TABLOCKX)

DELETE dbo.tmpMatchingObjList  

exec master..nqp_sp_try 'GetMatchingObjListEx', @pidx output, @stime output

SELECT @machinename=UPPER(@machinename)
SELECT @machineobjid=ObjID
  FROM dbo.Object
  WHERE Name=@machinename
	AND TypeID in (SELECT TypeID from dbo.fnListAllMachineType(0) )

	AND Status&0x08000000=0
IF (@@ROWCOUNT<>1)
BEGIN
  ROLLBACK TRANSACTION GetMatchingObjListEx
  COMMIT TRANSACTION GetMatchingObjListEx
  exec master..nqp_sp_error @pidx
  RAISERROR('GetMatchingObjListEx: invalid machinename %s',18,-1,@machinename)
  RETURN -1
END

SELECT @ksid=VirtualKSID FROM dbo.VirtualKS WHERE Name=@ksname
IF (@@ROWCOUNT<>1)
BEGIN
  ROLLBACK TRANSACTION GetMatchingObjListEx
  COMMIT TRANSACTION GetMatchingObjListEx
  exec master..nqp_sp_error @pidx
  RAISERROR('GetMatchingObjListEx: invalid ksname %s',18,-1,@ksname)
  RETURN -1
END

INSERT 	dbo.tmpMatchingObjList (typeid, typename, rowid, list)
  SELECT	K.TypeID, T.Name, onetwothree, 'xxx'
    FROM 	dbo.VirtualKS_ObjectType K,dbo.ObjectType T, #tmp1
    WHERE 	VirtualKSID=@ksid AND K.TypeID=T.TypeID 
IF (@@ERROR<>0)
BEGIN
  ROLLBACK TRANSACTION GetMatchingObjListEx
  COMMIT TRANSACTION GetMatchingObjListEx
  exec master..nqp_sp_error @pidx
  RAISERROR('GetMatchingObjListEx: failed to insert tmpMatchingObjList, ksname %s',18,-1,@ksname)
  RETURN -1
END

INSERT 	#w
  SELECT Distinct ObjID, Name, A.TypeID FROM dbo.Object A, dbo.tmpMatchingObjList B 
    WHERE RootMachineObjID=@machineobjid AND A.TypeID=B.typeid AND A.Status&0x08000000=0
IF (@@ERROR<>0)
BEGIN
  ROLLBACK TRANSACTION GetMatchingObjListEx
  COMMIT TRANSACTION GetMatchingObjListEx
  exec master..nqp_sp_error @pidx
  RAISERROR('GetMatchingObjListEx: failed to insert #w, ksname %s',18,-1,@ksname)
  RETURN -1
END

DECLARE TypeID_ObjID_Initial CURSOR FOR
	SELECT 	TypeID, MIN(ObjID)
	FROM	#w
	GROUP	BY TypeID
OPEN TypeID_ObjID_Initial
FETCH NEXT FROM TypeID_ObjID_Initial INTO @typeid, @objectid
WHILE (@@FETCH_STATUS = 0)
BEGIN
	SELECT	@objectname = Name FROM #w WHERE TypeID = @typeid and ObjID = @objectid
	SELECT 	@objectname = typename + '= "' + @objectname FROM tmpMatchingObjList WHERE typeid = @typeid and rowid = 1

	SELECT 	@d = TEXTPTR(list) 
	  FROM 	dbo.tmpMatchingObjList 
	  WHERE 	typeid = @typeid
	  AND	rowid = 1

	UPDATETEXT dbo.tmpMatchingObjList.list @d 0 NULL WITH LOG @objectname
	IF (@@ERROR<>0)
	BEGIN
	  ROLLBACK TRANSACTION GetMatchingObjListEx
	  COMMIT TRANSACTION GetMatchingObjListEx
	  exec master..nqp_sp_error @pidx
	  RAISERROR('GetMatchingObjListEx: error at initial UPDATETEXT 1 %s',18,-1,@ksname)
	  RETURN -1
	END

	SELECT 	@d = TEXTPTR(list) 
	  FROM 	dbo.tmpMatchingObjList 
	  WHERE 	typeid = @typeid
	  AND	rowid = 2

	SELECT 	@objectname = CONVERT(varchar(128), @objectid)
	SELECT 	@objectname = typename + '= "' + @objectname FROM tmpMatchingObjList WHERE typeid = @typeid and rowid = 2

	UPDATETEXT dbo.tmpMatchingObjList.list @d 0 NULL WITH LOG @objectname
	IF (@@ERROR<>0)
	BEGIN
	  ROLLBACK TRANSACTION GetMatchingObjListEx
	  COMMIT TRANSACTION GetMatchingObjListEx
	  exec master..nqp_sp_error @pidx
	  RAISERROR('GetMatchingObjListEx: error at initial UPDATETEXT 2 %s',18,-1,@ksname)
	  RETURN -1
	END

	SELECT 	@d = TEXTPTR(list) 
	  FROM 	dbo.tmpMatchingObjList 
	  WHERE 	typeid = @typeid
	  AND	rowid = 3

	SELECT 	@objectname = CONVERT(varchar(128), typeid) from tmpMatchingObjList WHERE typeid = @typeid and rowid = 3

	UPDATETEXT dbo.tmpMatchingObjList.list @d 0 NULL WITH LOG @objectname
	IF (@@ERROR<>0)
	BEGIN
	  ROLLBACK TRANSACTION GetMatchingObjListEx
	  COMMIT TRANSACTION GetMatchingObjListEx
	  exec master..nqp_sp_error @pidx
	  RAISERROR('GetMatchingObjListEx: error at initial UPDATETEXT 2 %s',18,-1,@ksname)
	  RETURN -1
	END

	INSERT 	#tobedeleted
	VALUES 	(@typeid, @objectid)

	FETCH NEXT FROM TypeID_ObjID_Initial INTO @typeid, @objectid
END

DEALLOCATE TypeID_ObjID_Initial 

DELETE 	#w
  FROM 	#w A, #tobedeleted B
  WHERE 	A.TypeID = B.TypeID
  AND	A.ObjID	 = B.ObjID
IF (@@ERROR<>0)
BEGIN
  ROLLBACK TRANSACTION GetMatchingObjListEx
  COMMIT TRANSACTION GetMatchingObjListEx
  exec master..nqp_sp_error @pidx
  RAISERROR('GetMatchingObjListEx: failed to delete #w, ksname %s', 18,-1,@ksname)
  RETURN -1
END

DECLARE TypeID_ObjName_ObjID CURSOR FOR
	SELECT 	TypeID, Name, ObjID 
	FROM	#w
OPEN TypeID_ObjName_ObjID 
FETCH NEXT FROM TypeID_ObjName_ObjID  INTO @typeid, @objectname, @objectid
WHILE (@@FETCH_STATUS = 0)
BEGIN
	SELECT 	@d = TEXTPTR(list) 
	FROM 	dbo.tmpMatchingObjList 
	WHERE 	typeid = @typeid
	AND	rowid = 1

	SELECT 	@objectname = ',' + @objectname 
	UPDATETEXT dbo.tmpMatchingObjList.list @d NULL 0 WITH LOG @objectname
	IF (@@ERROR<>0)
	BEGIN
	  ROLLBACK TRANSACTION GetMatchingObjListEx
	  COMMIT TRANSACTION GetMatchingObjListEx
	  exec master..nqp_sp_error @pidx
	  RAISERROR('GetMatchingObjListEx: error at middle UPDATETEXT 1 %s',18,-1,@ksname)
	  RETURN -1
	END

	SELECT 	@d = TEXTPTR(list) 
	FROM 	dbo.tmpMatchingObjList 
	WHERE 	typeid = @typeid
	AND	rowid = 2

	SELECT @objectname = ',' + CONVERT(varchar(128), @objectid)

	UPDATETEXT dbo.tmpMatchingObjList.list @d NULL 0 WITH LOG @objectname
	IF (@@ERROR<>0)
	BEGIN
	  ROLLBACK TRANSACTION GetMatchingObjListEx
	  COMMIT TRANSACTION GetMatchingObjListEx
	  exec master..nqp_sp_error @pidx
	  RAISERROR('GetMatchingObjListEx: error at middle UPDATETEXT 2 %s',18,-1,@ksname)
	  RETURN -1
	END

	FETCH NEXT FROM TypeID_ObjName_ObjID  INTO @typeid, @objectname, @objectid
END
DEALLOCATE TypeID_ObjName_ObjID 

DECLARE typeid_Last CURSOR FOR
	SELECT 	DISTINCT typeid
	FROM	tmpMatchingObjList
OPEN typeid_Last 
FETCH NEXT FROM typeid_Last INTO @typeid
WHILE (@@FETCH_STATUS = 0)
BEGIN

	SELECT 	@d = TEXTPTR(list) 
	FROM 	dbo.tmpMatchingObjList 
	WHERE 	typeid = @typeid
	AND	rowid = 1

	UPDATETEXT dbo.tmpMatchingObjList.list @d NULL 0 WITH LOG '"'
	IF (@@ERROR<>0)
	BEGIN
	  ROLLBACK TRANSACTION GetMatchingObjListEx
	  COMMIT TRANSACTION GetMatchingObjListEx
	  exec master..nqp_sp_error @pidx
	  RAISERROR('GetMatchingObjListEx: error at last UPDATETEXT 1 %s',18,-1,@ksname)
	  RETURN -1
	END

	SELECT 	@d = TEXTPTR(list) 
	FROM 	dbo.tmpMatchingObjList 
	WHERE 	typeid = @typeid
	AND	rowid = 2

	UPDATETEXT dbo.tmpMatchingObjList.list @d NULL 0 WITH LOG '"'
	IF (@@ERROR<>0)
	BEGIN
	  ROLLBACK TRANSACTION GetMatchingObjListEx
	  COMMIT TRANSACTION GetMatchingObjListEx
	  exec master..nqp_sp_error @pidx
	  RAISERROR('GetMatchingObjListEx: error at last UPDATETEXT 2 %s',18,-1,@ksname)
	  RETURN -1
	END

	FETCH NEXT FROM typeid_Last INTO @typeid
END
DEALLOCATE typeid_Last 

SELECT 	list 
  FROM	dbo.tmpMatchingObjList
  ORDER	BY typeid, rowid

COMMIT TRANSACTION GetMatchingObjListEx
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


