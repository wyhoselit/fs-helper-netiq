IF OBJECT_ID ( 'dbo.ndFillObjTable_check', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[ndFillObjTable_check]
GO


CREATE PROCEDURE [dbo].[ndFillObjTable_check]  
	@viewid int, 
	@rootsrvobjid int,
	@machineobjid int
WITH ENCRYPTION
AS
DECLARE @rowcount int, @error int
DECLARE @dummystr varchar(255), @mt int
DECLARE @stime int, @pidx int
EXEC master..nqp_sp_try 'ndFillObjTable_check', @pidx output, @stime output

CREATE TABLE #ndCheck (
	id int identity (1,1) NOT NULL,
	name varchar(128) NOT NULL,
	typeid int NOT NULL,
	platform int NOT NULL,
	p_name varchar(128) NOT NULL,
	p_typeid int NOT NULL,
	str1 varchar(128) NULL,
	str2 varchar(128) NULL,
	str3 varchar(128) NULL,
	str4 varchar(128) NULL,
	str5 varchar(128) NULL,
	str6 varchar(128) NULL,
	str7 varchar(128) NULL,
	str8 varchar(128) NULL
)

INSERT #ndCheck (name, typeid, platform, p_name, p_typeid, str1, str2, str3, str4, str5, str6, str7, str8)
 SELECT A.Name, A.TypeID, ISNULL(A.Platform, 0), B.Name, B.TypeID, A.String1, A.String2, A.String3, A.String4, A.String5, A.String6, A.String7, A.String8
  FROM dbo.Object A, dbo.Object B, dbo.ViewHierarchy C
   WHERE A.RootSrvObjID = @rootsrvobjid
   AND A.RootMachineObjID = @machineobjid


   AND A.Status&0x08000000 = 0
   AND B.Status&0x08000000 = 0
   AND C.Status&0x08000000 = 0
   AND C.ViewID = 0
   AND A.ObjID = C.ObjID
   AND C.ParentObjID = B.ObjID
   ORDER BY A.ObjID
IF (@@ERROR<>0)
BEGIN
	RAISERROR('ndFillObjTable_check: failed to insert into #ndCheck',18,-1)
	EXEC master..nqp_sp_error @pidx
	RETURN -1
END
UPDATE #ndCheck
 SET p_name = B.p_name
  FROM #ndCheck A, dbo.ndNewObj B
   WHERE B.ndid = 1
   AND A.id = 1
IF (@@ERROR<>0)
BEGIN
	RAISERROR('ndFillObjTable_check: failed to update #ndCheck',18,-1)
	EXEC master..nqp_sp_error @pidx
	RETURN -1
END

EXEC master..nq_now @mt output
SET @dummystr = CAST(@mt as varchar)+'###DUMMYSTR###'


DECLARE @dummyint int
SELECT @dummyint = 1 
 FROM dbo.ndNewObj A FULL JOIN #ndCheck B
  ON A.ndid = B.id
   WHERE A.name <> B.name
   OR A.typeid <> B.typeid
   OR A.platform <> B.platform
   OR A.p_typeid <> B.p_typeid
   OR A.p_name <> B.p_name
   OR A.name IS NULL
   OR B.name IS NULL
   OR ISNULL(A.str1,@dummystr) <> ISNULL(B.str1,@dummystr) 
   OR ISNULL(A.str2,@dummystr) <> ISNULL(B.str2,@dummystr) 
   OR ISNULL(A.str3,@dummystr) <> ISNULL(B.str3,@dummystr) 
   OR ISNULL(A.str4,@dummystr) <> ISNULL(B.str4,@dummystr) 
   OR ISNULL(A.str5,@dummystr) <> ISNULL(B.str5,@dummystr) 
   OR ISNULL(A.str6,@dummystr) <> ISNULL(B.str6,@dummystr) 
   OR ISNULL(A.str7,@dummystr) <> ISNULL(B.str7,@dummystr) 
   OR ISNULL(A.str8,@dummystr) <> ISNULL(B.str8,@dummystr) 
SELECT @rowcount = @@ROWCOUNT, @error = @@ERROR
IF (@rowcount<>0)
BEGIN

	EXEC master..nqp_sp_done @pidx, @stime
	RETURN 1
END
IF (@error<>0)
BEGIN
	EXEC master..nqp_sp_error @pidx
	RETURN -1
END


EXEC master..nqp_sp_done @pidx, @stime
RETURN 0


GO


