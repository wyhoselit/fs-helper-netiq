IF OBJECT_ID ( 'dbo.QDW_UpdateObjectSub', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[QDW_UpdateObjectSub]
GO


CREATE PROCEDURE [dbo].[QDW_UpdateObjectSub]
	@objid int,
	@header1 varchar(20) out,
	@header2 varchar(20) out,
	@header3 varchar(20) out,
	@header4 varchar(20) out,
	@header5 varchar(20) out, 
	@header6 varchar(20) out,
	@header7 varchar(20) out,
	@header8 varchar(20) out
WITH ENCRYPTION
AS



DECLARE @w_typeid int
DECLARE @w_objid int
DECLARE @stime int, @pidx int

exec master..nqp_sp_try 'QDW_UpdateObjectSub', @pidx output, @stime output

SELECT @header1 = NULL, @header2 = NULL, @header3 = NULL, @header4 = NULL, @header5 = NULL, @header6 = NULL, @header7 = NULL, 
	@header8 = NULL, @w_typeid = TypeID 
	FROM dbo.Object WHERE ObjID = @objid
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('QDW_UpdateObjectSub: failed to SELECT from Object for objid  %d', 18, -1, @objid) 
	exec master..nqp_sp_error @pidx
	RETURN -1
END
WHILE (@header1 IS NULL)
BEGIN
	SELECT 	@header1 = Header1, @header2 = Header2, @header3 = Header3, @header4 = Header4, @header5 = Header5,
		@header6 = Header6 , @header7 = Header7 , @header8 = Header8 
		FROM dbo.ObjectType (NOLOCK) WHERE TypeID = @w_typeid
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('QDW_UpdateObjectSub: failed to SELECT from ObjectType for typeid  %d', 18, -1, @w_typeid) 
		exec master..nqp_sp_error @pidx
		RETURN -1
	END
	IF (@header1 IS NULL)
	BEGIN
		SELECT @w_typeid = B.TypeID , @w_objid = B.ObjID
			FROM dbo.ViewHierarchy A, dbo.Object B 
			WHERE A.ObjID = @objid
			AND A.ViewID = 0
			AND A.ParentObjID = B.ObjID
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('QDW_UpdateObjectSub: failed to SELECT from ViewHierachy for objid  %d', 18, -1, @objid) 
			exec master..nqp_sp_error @pidx
			RETURN -1
		END
		IF (@w_objid IS NULL) OR (@w_objid = @objid)
		BEGIN
			exec master..nqp_sp_done @pidx, @stime
			RETURN 0
		END
		SELECT @objid = @w_objid
	END
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


