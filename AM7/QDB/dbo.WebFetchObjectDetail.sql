IF OBJECT_ID ( 'dbo.WebFetchObjectDetail', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[WebFetchObjectDetail]
GO


CREATE PROCEDURE [dbo].[WebFetchObjectDetail]
	@objid int, 
	@viewid int,
	@option int = 1

WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'WebFetchObjectDetail', @pidx output, @stime output

IF NOT EXISTS (SELECT * FROM dbo.ViewHierarchy (NOLOCK) where ObjID = @objid AND ViewID = @viewid)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('WebFetchObjectDetail: ObjID = %d and ViewID = %d does not exist in the ViewHierarchy table',18,-1, @objid, @viewid)   
	RETURN -1
END
DECLARE @w_objid int, @w_parentobjid int, @counter int, @w_typeid int
DECLARE @parentobjid int, @rc int
DECLARE @header1 varchar(128), @string1 varchar(128)

SET @w_objid = @objid

CREATE TABLE #w_counter (	
	TypeID		int NOT NULL,
	Counter		int NOT NULL
)
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('WebFetchObjectDetail: Failed to Create temp table #w_counter',18,-1)
	RETURN -1
END
CREATE TABLE #w_VH1 (	
	ObjID		int NOT NULL,
	ParentObjID	int NULL
)
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('WebFetchObjectDetail: Failed to Create temp table #w_VH1',18,-1)
	RETURN -1
END
CREATE TABLE #w_VH2 (	
	ObjID		int NOT NULL,
	ParentObjID	int NULL
)
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('WebFetchObjectDetail: Failed to Create temp table #w_VH2',18,-1)
	RETURN -1
END
CREATE TABLE #w_rpObjectDetail (
	idRpObjDetail		int NOT NULL IDENTITY (1,1) ,
	ObjID			int NOT NULL ,
	ParentObjID		int NULL ,
	ObjName 		varchar (128) NULL ,
	TypeID 			int NULL ,
	TypeName 		varchar (40) NULL ,
	RootMachineObjID 	int  NULL ,
	String1 		varchar (128) NULL ,
	String2 		varchar (128) NULL ,
	String3 		varchar (128) NULL ,
	String4 		varchar (128) NULL ,
	String5 		varchar (128) NULL ,
	String6 		varchar (128) NULL ,
	String7 		varchar (128) NULL ,
	String8 		varchar (128) NULL ,
	Header1 		varchar (40)  NULL ,
	Header2 		varchar (40)  NULL ,
	Header3 		varchar (40)  NULL ,
	Header4 		varchar (40)  NULL ,
	Header5 		varchar (40)  NULL ,
	Header6 		varchar (40)  NULL ,
	Header7 		varchar (40)  NULL ,
	Header8 		varchar (40)  NULL 
)
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('WebFetchObjectDetail: Failed to Create temp table #w_rpObjectDetail',18,-1)
	RETURN -1
END
CREATE TABLE #main_rpObjectDetail (
	idRpObjDetail 		int NULL ,
	ObjID			int NOT NULL ,
	ParentObjID		int NULL ,
	ObjName			varchar (128) NULL ,
	TypeID			int NULL ,
	TypeName		varchar (40) NULL ,
	RootMachineObjID	int  NULL ,
	String1			varchar (128) NULL ,
	String2			varchar (128) NULL ,
	String3			varchar (128) NULL ,
	String4			varchar (128) NULL ,
	String5			varchar (128) NULL ,
	String6 		varchar (128) NULL ,
	String7 		varchar (128) NULL ,
	String8 		varchar (128) NULL ,
	Header1 		varchar (40)  NULL ,
	Header2 		varchar (40)  NULL ,
	Header3 		varchar (40)  NULL ,
	Header4 		varchar (40)  NULL ,
	Header5 		varchar (40)  NULL ,
	Header6 		varchar (40)  NULL ,
	Header7 		varchar (40)  NULL ,
	Header8 		varchar (40)  NULL 
)
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('WebFetchObjectDetail: Failed to Create temp table #main_rpObjectDetail',18,-1)
	RETURN -1
END
IF (@option = 2)
BEGIN	
	

	SELECT @header1 = B.Header1, @string1 = A.String1, @w_typeid = A.TypeID
	 FROM dbo.Object A(NOLOCK), dbo.ObjectType B(NOLOCK)
	  WHERE A.ObjID = @objid
	  AND A.TypeID = B.TypeID
	IF (@@ERROR<>0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('WebFetchObjectDetail: Failed to set @header1 and @string1 and @w_typeid for @option = 2',18,-1)
		RETURN -1
	END

	IF (@header1 IS NOT NULL) AND (@string1 IS NOT NULL)
	BEGIN
		SELECT A.ObjID, A.Name ObjName, A.TypeID, B.Name TypeName, A.RootMachineObjID,
			A.String1, A.String2, A.String3, A.String4, A.String5, A.String6, A.String7, A.String8,
			B.Header1, B.Header2, B.Header3, B.Header4, B.Header5, B.Header6, B.Header7, B.Header8
		 FROM dbo.Object A(NOLOCK), dbo.ObjectType B(NOLOCK)
		  WHERE A.ObjID = @objid
		  AND A.TypeID = B.TypeID
		IF (@@ERROR<>0)
		BEGIN
			exec master..nqp_sp_error @pidx
			RAISERROR('WebFetchObjectDetail: Failed to select out the Listing for @option = 2 and @h1 and @s1 both NOT NULL',18,-1)
			RETURN -1
		END
		exec master..nqp_sp_done @pidx, @stime
		RETURN 0
	END

	IF (@header1 IS NULL) AND (@string1 IS NULL)
	BEGIN
		INSERT #w_rpObjectDetail (ObjID, ObjName, TypeID, TypeName, RootMachineObjID,
			String1, String2, String3, String4, String5, String6, String7, String8,
			Header1, Header2, Header3, Header4, Header5, Header6, Header7, Header8)
		 SELECT DISTINCT A.ObjID, A.Name ObjName, A.TypeID, B.Name TypeName, A.RootMachineObjID,
			A.String1, A.String2, A.String3, A.String4, A.String5, A.String6, A.String7, A.String8,
			B.Header1, B.Header2, B.Header3, B.Header4, B.Header5, B.Header6, B.Header7, B.Header8
		  FROM dbo.Object A(NOLOCK), dbo.ObjectType B(NOLOCK), dbo.ViewHierarchy C(NOLOCK)
		   WHERE C.ParentObjID = @objid
		   AND C.ViewID = @viewid
		   AND A.ObjID = C.ObjID
		   AND A.TypeID = B.TypeID
		   AND C.Status & 0x08000000 = 0
		IF (@@ERROR<>0)
		BEGIN
			exec master..nqp_sp_error @pidx
			RAISERROR('WebFetchObjectDetail: Failed to insert into #w_rpObjectDetail, the Listing for @option = 2 and @h1 and @s1 both NULL',18,-1)
			RETURN -1
		END
		DELETE #w_rpObjectDetail 
		 WHERE Header1 IS NULL 
		 OR String1 IS NULL
		IF (@@ERROR<>0)
		BEGIN
			exec master..nqp_sp_error @pidx
			RAISERROR('WebFetchObjectDetail: Failed to delete from #w_rpObjectDetail, the Listing for @option = 2 and @h1 and @s1 both NULL',18,-1)
			RETURN -1
		END
		
		SELECT ObjID, ObjName, TypeID, TypeName, RootMachineObjID,
			String1, String2, String3, String4, String5, String6, String7, String8,
			Header1, Header2, Header3, Header4, Header5, Header6, Header7, Header8
		 FROM #w_rpObjectDetail 
		  ORDER BY TypeID
		IF (@@ERROR<>0)
		BEGIN
			exec master..nqp_sp_error @pidx
			RAISERROR('WebFetchObjectDetail: Failed to select out from #w_rpObjectDetail, the Listing for @option = 2 and @h1 and @s1 both NULL',18,-1)
			RETURN -1
		END
		exec master..nqp_sp_done @pidx, @stime
		RETURN 0
	END

	IF (@header1 IS NULL) AND (@string1 IS NOT NULL)
	BEGIN
		SELECT @w_typeid = B.TypeID
		 FROM dbo.ViewHierarchy A(NOLOCK), dbo.Object B(NOLOCK)
		  WHERE A.ObjID = @objid
		  AND A.ViewID = @viewid
		  AND (A.Status & 0x08000000) = 0
		  AND A.ParentObjID = B.ObjID
		  AND A.ParentObjID IS NOT NULL
		IF (@@ERROR<>0)
		BEGIN
			exec master..nqp_sp_error @pidx
			RAISERROR('WebFetchObjectDetail: Failed to set @w_typeid for @option = 2 and @h1 IS NULL and @s1 is NOT NULL',18,-1)
			RETURN -1
		END
		SELECT A.ObjID, A.Name ObjName, A.TypeID, B.Name TypeName, A.RootMachineObjID,
			A.String1, A.String2, A.String3, A.String4, A.String5, A.String6, A.String7, A.String8,
			B.Header1, B.Header2, B.Header3, B.Header4, B.Header5, B.Header6, B.Header7, B.Header8
		 FROM dbo.Object A(NOLOCK), dbo.ObjectType B(NOLOCK)
		  WHERE A.ObjID = @objid
		  AND B.TypeID = @w_typeid
		  AND A.String1 IS NOT NULL
		  AND B.Header1 IS NOT NULL
		  AND (A.Status & 0x08000000) = 0
		IF (@@ERROR<>0)
		BEGIN
			exec master..nqp_sp_error @pidx
			RAISERROR('WebFetchObjectDetail: Failed to select out for @option = 2 and @h1 IS NULL and @s1 is NOT NULL',18,-1)
			RETURN -1
		END
		exec master..nqp_sp_done @pidx, @stime
		RETURN 0
	END

	IF (@header1 IS NOT NULL) AND (@string1 IS NULL)
	BEGIN
		INSERT #w_rpObjectDetail (ObjID, ObjName, TypeID, TypeName, RootMachineObjID,
			String1, String2, String3, String4, String5, String6, String7, String8,
			Header1, Header2, Header3, Header4, Header5, Header6, Header7, Header8)
		 SELECT DISTINCT A.ObjID, A.Name ObjName, A.TypeID, B.Name TypeName, A.RootMachineObjID,
			A.String1, A.String2, A.String3, A.String4, A.String5, A.String6, A.String7, A.String8,
			B.Header1, B.Header2, B.Header3, B.Header4, B.Header5, B.Header6, B.Header7, B.Header8
		  FROM dbo.Object A(NOLOCK), dbo.ObjectType B(NOLOCK), dbo.ViewHierarchy C(NOLOCK)
		   WHERE C.ParentObjID = @objid
		   AND C.ViewID = @viewid
		   AND A.ObjID = C.ObjID
		   AND C.Status & 0x08000000 = 0
		   AND B.TypeID = @w_typeid

		DELETE #w_rpObjectDetail 
		 WHERE Header1 IS NULL 
		 OR String1 IS NULL
		
		SELECT ObjID, ObjName, TypeID, TypeName, RootMachineObjID,
			String1, String2, String3, String4, String5, String6, String7, String8,
			Header1, Header2, Header3, Header4, Header5, Header6, Header7, Header8
		 FROM #w_rpObjectDetail 
		  ORDER BY TypeID
		exec master..nqp_sp_done @pidx, @stime
		RETURN 0
	END
END

INSERT #w_VH1 (ObjID)
 VALUES (@objid)
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('WebFetchObjectDetail: Failed to insert ObjID = %d into #w_VH1 table',18,-1, @objid)   
	RETURN -1
END

WHILE EXISTS (SELECT ObjID FROM #w_VH1)
BEGIN
	DELETE	#w_VH2
	IF (@@ERROR<>0)
	BEGIN	
		exec master..nqp_sp_error @pidx
		RAISERROR('WebFetchObjectDetail: Failed to delete #w_VH2 for ObjID = %d, ViewID = %d',18,-1, @objid, @viewid)
		RETURN -1
	END
	INSERT	#w_VH2 (ObjID, ParentObjID)
	 SELECT DISTINCT A.ObjID, A.ParentObjID 
	  FROM dbo.ViewHierarchy A (NOLOCK), #w_VH1 B
	   WHERE A.ParentObjID = B.ObjID
	   AND (A.Status & 0x08000000) = 0
	   AND A.ViewID = @viewid
	IF (@@ERROR<>0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('WebFetchObjectDetail: Failed to insert into #w_VH2 for ObjID= %d, ViewID = %d',18,-1, @objid, @viewid)
		RETURN -1
	END
	INSERT #w_rpObjectDetail(ObjID, ParentObjID) 
	 SELECT ObjID, ParentObjID
	  FROM #w_VH1  
	IF (@@ERROR<>0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('WebFetchObjectDetail: Failed to delete from #w_rpObjectDetail for ObjID= %d, ViewID = %d',18,-1, @objid, @viewid)
		RETURN -1
	END
	DELETE #w_VH1
	IF (@@ERROR<>0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('WebFetchObjectDetail: Failed to delete all #w_VH1 for ObjID= %d, ViewID = %d',18,-1, @objid, @viewid)
		RETURN -1
	END
	INSERT #w_VH1 (ObjID, ParentObjID)
	 SELECT ObjID, ParentObjID
	  FROM #w_VH2
	IF (@@ERROR<>0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('WebFetchObjectDetail: Failed to insert into #w_VH1 for ObjID= %d, ViewID = %d',18,-1, @objid, @viewid)
		RETURN -1
	END
END
IF (@option = 0)
BEGIN	
	SELECT A.ObjID, A.ParentObjID, B.Name ObjName, B.RootSrvObjID
	 FROM #w_rpObjectDetail A, dbo.Object B(NOLOCK)
	  WHERE A.ObjID = B.ObjID
	  ORDER BY idRpObjDetail
	IF (@@ERROR<>0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('WebFetchObjectDetail: Failed to select out for Option = 0',18,-1)
		RETURN -1
	END
	exec master..nqp_sp_done @pidx, @stime
	RETURN 0
END

UpdateLabel:

UPDATE #w_rpObjectDetail
 SET ObjName = B.Name,
     TypeID = B.TypeID, RootMachineObjID = B.RootMachineObjID, TypeName = C.Name,
     String1 = B.String1, String2 = B.String2, String3 = B.String3, String4 = B.String4, String5 = B.String5, String6 = B.String6, String7 = B.String7, String8 = B.String8,
     Header1 = C.Header1, Header2 = C.Header2, Header3 = C.Header3, Header4 = C.Header4, Header5 = C.Header5, Header6 = C.Header6, Header7 = C.Header7, Header8 = C.Header8
  FROM #w_rpObjectDetail A, dbo.Object B (NOLOCK), dbo.ObjectType C (NOLOCK)
   WHERE A.ObjID = B.ObjID
   AND B.TypeID = C.TypeID
   AND (B.Status & 0x08000000) = 0
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('WebFetchObjectDetail: Failed to update #w_rpObjectDetail for ObjID= %d, ViewID = %d',18,-1, @objid, @viewid)
	RETURN -1
END
SELECT @header1 = Header1 
 FROM #w_rpObjectDetail 
  WHERE ObjID = @w_objid
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('WebFetchObjectDetail: Failed to retrieve @header1 info for ObjID= %d, ViewID = %d',18,-1, @objid, @viewid)
	RETURN -1
END
WHILE (@header1 IS NULL)
BEGIN
	SELECT @w_parentobjid = ParentObjID 
	 FROM dbo.ViewHierarchy(NOLOCK)
	  WHERE ViewID = @viewid
	  AND ObjID = @w_objid
	IF (@@ERROR<>0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('WebFetchObjectDetail: Failed to retrieve @w_parentobjid info for @w_objid= %d',18,-1, @w_objid)
		RETURN -1
	END
	IF @w_parentobjid IS NULL
		GOTO EXITLOOP
	SELECT @header1 = B.Header1
	 FROM dbo.Object A(NOLOCK), dbo.ObjectType B(NOLOCK)
	  WHERE A.ObjID = @w_parentobjid
	  AND A.TypeID = B.TypeID
	IF (@@ERROR<>0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('WebFetchObjectDetail: Failed to retrieve @header1 info for @w_parentobjid= %d',18,-1, @w_parentobjid)
		RETURN -1
	END
	IF (@header1 IS NULL)
	BEGIN
		SET @w_objid = @w_parentobjid
	END
	ELSE
	BEGIN
		UPDATE B
		 SET Header1 = C.Header1, Header2 = C.Header2, Header3 = C.Header3, Header4 = C.Header4, Header5 = C.Header5, Header6 = C.Header6, Header7 = C.Header7, Header8 = C.Header8
		  FROM dbo.Object A(NOLOCK), dbo.ObjectType C(NOLOCK), #w_rpObjectDetail B
		   WHERE A.ObjID = @w_parentobjid
		   AND A.TypeID = C.TypeID
		   AND B.ObjID = @objid
		IF (@@ERROR<>0)
		BEGIN
			exec master..nqp_sp_error @pidx
			RAISERROR('WebFetchObjectDetail: Failed to update #w_rpObjectDetail for ObjID = %d, ParentObjID = %d, ViewID = %d',18,-1, @objid, @w_parentobjid, @viewid)
			RETURN -1
		END
	END
END
EXITLOOP:
SET @counter = 0
EXEC @rc=dbo.WebFetchObjectDetailSub @objid OUTPUT, @parentobjid OUTPUT, @counter OUTPUT
IF (@rc<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('WebFetchObjectDetail: Failed to execute WebFetchObjectDetailSub for ObjID= %d, ViewID = %d',18,-1, @objid, @viewid)
	RETURN -1
END
SELECT idRpObjDetail, ObjID, ParentObjID, ObjName, TypeID, TypeName, RootMachineObjID,
	String1, String2, String3, String4, String5, String6, String7, String8,
	Header1, Header2, Header3, Header4, Header5, Header6, Header7, Header8
 FROM #main_rpObjectDetail
  ORDER BY idRpObjDetail
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('WebFetchObjectDetail: Failed to select OUT for ObjID = %d, ViewID = %d',18,-1, @objid, @viewid)
	RETURN -1
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


