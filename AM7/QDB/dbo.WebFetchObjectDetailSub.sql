IF OBJECT_ID ( 'dbo.WebFetchObjectDetailSub', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[WebFetchObjectDetailSub]
GO


CREATE PROCEDURE [dbo].[WebFetchObjectDetailSub]
	@objid int OUTPUT, 
	@parentobjid int OUTPUT,
	@counter int OUTPUT

WITH ENCRYPTION
AS
DECLARE @w_objid int, @w_parentobjid int, @header1 varchar(40), @rc int
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'WebFetchObjectDetailSub', @pidx output, @stime output

SET @counter = @counter + 1 

INSERT #main_rpObjectDetail (
	idRpObjDetail, ObjID, ParentObjID, ObjName, TypeID, TypeName, RootMachineObjID, 
	String1, String2, String3, String4, String5, String6, String7, String8,
	Header1, Header2, Header3, Header4, Header5, Header6, Header7, Header8)
 SELECT	@counter, ObjID, ParentObjID, ObjName, TypeID, TypeName, RootMachineObjID,
	String1, String2, String3, String4, String5, String6, String7, String8,
	Header1, Header2, Header3, Header4, Header5, Header6, Header7, Header8 
  FROM #w_rpObjectDetail
   WHERE ObjID = @objid
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('WebFetchObjectDetailSub: Failed to insert into #main_rpObjectDetail for ObjID= %d, ParentObjID =%d, Counter = %d',18,-1, @objid, @parentobjid, @counter)
	RETURN -1
END
SELECT @header1 = Header1
 FROM #main_rpObjectDetail
  WHERE ObjID = @objid
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('WebFetchObjectDetailSub: Failed to select @header1 ObjID= %d, ParentObjID =%d, Counter = %d',18,-1, @objid, @parentobjid, @counter)
	RETURN -1
END
IF (@header1 IS NULL)
BEGIN	
	IF EXISTS (SELECT * FROM #main_rpObjectDetail WHERE ObjID = @parentobjid)
	BEGIN
		UPDATE	A
		SET A.Header1 = B.Header1, A.Header2 = B.Header2, A.Header3 = B.Header3, A.Header4 = B.Header4, 
		    A.Header5 = B.Header5, A.Header6 = B.Header6, A.Header7 = B.Header7, A.Header8 = B.Header8
		 FROM #main_rpObjectDetail A,
		      #main_rpObjectDetail B
		  WHERE A.ObjID = @objid
		  AND B.ObjID = @parentobjid
		IF (@@ERROR<>0)
		BEGIN
			exec master..nqp_sp_error @pidx
			RAISERROR('WebFetchObjectDetailSub: Failed to update into #main_rpObjectDetail for ObjID= %d, ParentObjID =%d, Counter = %d',18,-1, @objid, @parentobjid, @counter)
			RETURN -1
		END
	END
END
DELETE #w_rpObjectDetail
 WHERE ObjID = @objid
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('WebFetchObjectDetailSub: Failed to delete #w_rpObjectDetail for ObjID= %d, ParentObjID =%d, Counter = %d',18,-1, @objid, @parentobjid, @counter)
	RETURN -1
END
WHILE EXISTS (SELECT * FROM #w_rpObjectDetail WHERE ParentObjID = @objid)
BEGIN  
	SET @w_parentobjid = @objid
	SET ROWCOUNT 1
	SELECT @w_objid = ObjID 
	 FROM #w_rpObjectDetail
	  WHERE ParentObjID = @w_parentobjid
	IF (@@ERROR<>0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('WebFetchObjectDetailSub: Failed to select @w_objid for ObjID= %d, ParentObjID =%d, Counter = %d',18,-1, @objid, @parentobjid, @counter)
		RETURN -1
	END
	SET ROWCOUNT 0
	EXEC @rc = dbo.WebFetchObjectDetailSub @w_objid OUTPUT, @w_parentobjid OUTPUT, @counter OUTPUT
	IF (@rc<>0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('WebFetchObjectDetailSub: Failed to execute WebFetchObjectDetailSub for ObjID= %d, ParentObjID =%d, Counter = %d',18,-1, @objid, @parentobjid, @counter)
		RETURN -1
	END
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


