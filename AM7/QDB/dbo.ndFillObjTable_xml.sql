IF OBJECT_ID ( 'dbo.ndFillObjTable_xml', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[ndFillObjTable_xml]
GO


CREATE PROCEDURE [dbo].[ndFillObjTable_xml]
	@viewname varchar(20),
	@jobid int,  
	@version varchar(255),
	@mobjid int = NULL  

WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @rc int, @ndid int, @p_name varchar(128), @p_typename varchar(40), 
	@machinename varchar(128), @machtype int	
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'ndFillObjTable_xml', @pidx output, @stime output



BEGIN TRANSACTION ndFillObjTable_xml
SAVE TRANSACTION ndFillObjTable_xml

SELECT @ndid=MIN(ndid) FROM dbo.ndNewObj
IF (@ndid IS NULL OR @@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION ndFillObjTable_xml
	COMMIT TRANSACTION ndFillObjTable_xml
	exec master..nqp_sp_error @pidx
	RAISERROR('ndFillObjTable_xml: failed to get MIN(ndid)',18,-1)
	RETURN -1
END

IF (@jobid IS NULL) OR (@jobid < 1)
BEGIN
	SELECT @machinename  = Name, @machtype=f.machtype

		FROM dbo.Object O, dbo.fnListAllMachineType(0) f
		WHERE 
		O.TypeID =f.TypeID
		AND Status&0x08000000 = 0
		AND ObjID = @mobjid
	IF (@machinename IS NULL) OR (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION ndFillObjTable_xml
		COMMIT TRANSACTION ndFillObjTable_xml
		exec master..nqp_sp_error @pidx
		RAISERROR('ndFillObjTable_xml: failed to get machinename for machineobjid %d',18,-1,@mobjid)
		RETURN -1
	END
END
ELSE
BEGIN  
	SELECT @machinename=Name, @machtype= f.machtype

		FROM dbo.Object O,dbo.Job J, dbo.fnListAllMachineType(0) f
		WHERE J.JobID=@jobid
		AND J.MachineObjID=O.ObjID
		AND O.TypeID =f.TypeID 

		AND O.Status&0x08000000=0

	IF (@machinename IS NULL) OR (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION ndFillObjTable_xml
		COMMIT TRANSACTION ndFillObjTable_xml
		exec master..nqp_sp_error @pidx
		RAISERROR('ndFillObjTable_xml: failed to get machinename for job %d',18,-1,@jobid)
		RETURN -1
	END
END

SELECT @p_name=p_name,@p_typename=p_typename FROM dbo.ndNewObj WHERE ndid=@ndid
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION ndFillObjTable_xml
	COMMIT TRANSACTION ndFillObjTable_xml
	exec master..nqp_sp_error @pidx
	RAISERROR('ndFillObjTable_xml: failed to select ndNewObj for job %d',18,-1,@jobid)
	RETURN -1
END
IF (@p_name = '' OR @p_name IS NULL OR @p_typename = '' OR @p_typename IS NULL)
BEGIN 
	UPDATE dbo.ndNewObj
		SET p_name=@machinename, p_typename=f.TypeName

		From dbo.fnListAllMachineType(0) f
		WHERE ndid=@ndid 
		And f.machtype = @machtype 
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION ndFillObjTable_xml
		COMMIT TRANSACTION ndFillObjTable_xml
		exec master..nqp_sp_error @pidx
		RAISERROR('ndFillObjTable_xml: failed to update ndNewObj.p_name and p_typename of 1st object',18,-1)
		RETURN -1
	END
END

IF EXISTS (SELECT ndid FROM dbo.ndNewObj WHERE UPPER(typename)='GENERAL_MERGETAG')
BEGIN
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION ndFillObjTable_xml
		COMMIT TRANSACTION ndFillObjTable_xml
		exec master..nqp_sp_error @pidx
		RAISERROR('ndFillObjTable_xml: failed in IF EXISTS (SELECT ndid FROM dbo.ndNewObj...',18,-1)
		RETURN -1
	END

	DECLARE @disctime INT
	SELECT @disctime = MAX(disctime) FROM dbo.ndNewObj
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION ndFillObjTable_xml
		COMMIT TRANSACTION ndFillObjTable_xml
		exec master..nqp_sp_error @pidx
		RAISERROR('ndFillObjTable_xml: in merge, failed to get disctime',18,-1)
		RETURN -1
	END
	DELETE dbo.ndNewObj WHERE UPPER(typename)='GENERAL_MERGETAG'
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION ndFillObjTable_xml
		COMMIT TRANSACTION ndFillObjTable_xml
		exec master..nqp_sp_error @pidx
		RAISERROR('ndFillObjTable_xml: in merge, failed to delete the merge_tag',18,-1)
		RETURN -1
	END
	DELETE dbo.ObjectType WHERE UPPER(Name)='GENERAL_MERGETAG'
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION ndFillObjTable_xml
		COMMIT TRANSACTION ndFillObjTable_xml
		exec master..nqp_sp_error @pidx
		RAISERROR('ndFillObjTable_xml: in merge, failed to delete the merge_tag from ObjectType',18,-1)
		RETURN -1
	END
	CREATE TABLE #ndExistingObj (
		objid int NULL ,
		name varchar (128),
		typeid int NOT NULL default (0),
		platform int NOT NULL  default (0),
		disctime int NULL,
		p_name varchar (128),
		p_typeid int NOT NULL default (0) ,
		typename varchar (40) default (''),
		p_typename varchar (40) default (''),
		iconid int NULL,
		ParentObjID int NULL,
		ParentTypeID int NULL
		)

	CREATE TABLE #ndNewObj2 (
		ndid int IDENTITY (1, 1) NOT NULL ,
		objid int NULL ,
		name varchar (128) NOT NULL ,
		typeid int NOT NULL ,
		platform int NOT NULL default (0),
		p_name varchar (128) NOT NULL ,
		p_typeid int NOT NULL ,
		disctime int NOT NULL ,
		str1 varchar (128) NULL ,
		str2 varchar (128) NULL ,
		str3 varchar (128) NULL ,
		str4 varchar (128) NULL ,
		str5 varchar (128) NULL ,
		str6 varchar (128) NULL ,
		str7 varchar (128) NULL ,
		str8 varchar (128) NULL ,
		typename varchar (40) NULL ,
		p_typename varchar (40) NULL ,
		objpath varchar (255) NULL ,
		objpath2 varchar (255) NULL ,
		iconid int NULL ,
		level_no int DEFAULT 0
		) 
	DECLARE @viewid int, @machineobjid int
	SELECT @viewid = ViewID FROM dbo.Views WHERE Name = @viewname
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION ndFillObjTable_xml
		COMMIT TRANSACTION ndFillObjTable_xml
		exec master..nqp_sp_error @pidx
		RAISERROR('ndFillObjTable_xml: in merge, failed to get viewid',18,-1)
		RETURN -1
	END

	SELECT @machineobjid = ObjID 
		FROM dbo.Object (NOLOCK)
		WHERE Name = @machinename 
		AND Status & 0x08000000 = 0
		AND TypeID IN (SELECT TypeID From fnListAllMachineType(0) )
		
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION ndFillObjTable_xml
		COMMIT TRANSACTION ndFillObjTable_xml
		exec master..nqp_sp_error @pidx
		RAISERROR('ndFillObjTable_xml: in merge, failed to get machineobjid',18,-1)
		RETURN -1
	END

	INSERT #ndExistingObj (objid, name, typeid, platform, p_name, ParentObjID, ParentTypeID)
		SELECT A.ObjID, A.Name,  A.TypeID, A.Platform, C.Name, C.ObjID, C.TypeID
		FROM dbo.Object A (NOLOCK), dbo.ViewHierarchy B (NOLOCK), dbo.Object C (NOLOCK)
		WHERE B.ViewID = @viewid
		AND A.Status&0x08000000 = 0
		AND B.Status&0x08000000 = 0
		AND A.ObjID = B.ObjID
		AND A.RootMachineObjID = @machineobjid
		AND B.ParentObjID = C.ObjID
		ORDER BY A.ObjID
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION ndFillObjTable_xml
		COMMIT TRANSACTION ndFillObjTable_xml
		exec master..nqp_sp_error @pidx
		RAISERROR('ndFillObjTable_xml: in merge, failed to insert into #ndExistingObj',18,-1)
		RETURN -1
	END

	UPDATE #ndExistingObj 
		SET 	typename = B.Name,
		p_typename = C.Name
		FROM #ndExistingObj A, dbo.ObjectType B (NOLOCK), dbo.ObjectType C (NOLOCK)
		WHERE A.typeid = B.TypeID
		AND A.ParentTypeID = C.TypeID
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION ndFillObjTable_xml
		COMMIT TRANSACTION ndFillObjTable_xml
		exec master..nqp_sp_error @pidx
		RAISERROR('ndFillObjTable_xml: in merge, failed to update #ndExistingObj',18,-1)
		RETURN -1
	END


	DELETE #ndExistingObj
		FROM #ndExistingObj A, dbo.ndNewObj B
		WHERE A.name = B.name
		AND A.typename = B.typename
		AND A.p_name = B.p_name
		AND A.p_typename = B.p_typename
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION ndFillObjTable_xml
		COMMIT TRANSACTION ndFillObjTable_xml
		exec master..nqp_sp_error @pidx
		RAISERROR('ndFillObjTable_xml: in merge, failed to delete #ndExistingObj',18,-1)
		RETURN -1
	END

	INSERT #ndNewObj2 (objid, name, typeid, platform, p_name, p_typeid, disctime, str1, str2, str3, str4, str5, str6, str7, str8, typename, p_typename, objpath, objpath2, iconid, level_no)
		SELECT objid, name, typeid, platform, p_name, p_typeid, disctime, str1, str2, str3, str4, str5, str6, str7, str8, typename, p_typename, objpath, objpath2, iconid, level_no
		FROM dbo.ndNewObj ORDER BY ndid
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION ndFillObjTable_xml
		COMMIT TRANSACTION ndFillObjTable_xml
		exec master..nqp_sp_error @pidx
		RAISERROR('ndFillObjTable_xml: in merge, failed to insert #ndNewObj2 from ndNewObj',18,-1)
		RETURN -1
	END


	INSERT #ndNewObj2 (objid, name, disctime, typeid, platform, p_name, p_typeid, typename, p_typename, str1, str2, str3, str4, str5, str6, str7, str8)
		SELECT NULL, A.name, @disctime, 0, A.platform, A.p_name, 0, A.typename, A.p_typename, B.String1, B.String2, B.String3, B.String4, B.String5, B.String6, B.String7, B.String8 
		FROM #ndExistingObj A, dbo.Object B
		WHERE A.objid = B.ObjID
		ORDER BY A.objid
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION ndFillObjTable_xml
		COMMIT TRANSACTION ndFillObjTable_xml
		exec master..nqp_sp_error @pidx
		RAISERROR('ndFillObjTable_xml: in merge, failed to insert #ndNewObj2 from ndExistingObj',18,-1)
		RETURN -1
	END

	DELETE dbo.ndNewObj
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION ndFillObjTable_xml
		COMMIT TRANSACTION ndFillObjTable_xml
		exec master..nqp_sp_error @pidx
		RAISERROR('ndFillObjTable_xml: in merge, failed to delete ndNewObj',18,-1)
		RETURN -1
	END

	SET IDENTITY_INSERT dbo.ndNewObj ON
	INSERT dbo.ndNewObj (ndid, objid, name, typeid, platform, p_name, p_typeid, disctime, str1, str2, str3, str4, str5, str6, str7, str8, typename, p_typename, objpath, objpath2, iconid, level_no)
		SELECT ndid, objid, name, typeid, platform, p_name, p_typeid, disctime, str1, str2, str3, str4, str5, str6, str7, str8, typename, p_typename, objpath, objpath2, iconid, level_no
		FROM #ndNewObj2
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION ndFillObjTable_xml
		COMMIT TRANSACTION ndFillObjTable_xml
		exec master..nqp_sp_error @pidx
		RAISERROR('ndFillObjTable_xml: in merge, failed to insert into ndNewObj from #ndNewObj2',18,-1)
		RETURN -1
	END
	SET IDENTITY_INSERT dbo.ndNewObj OFF

END
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION ndFillObjTable_xml
	COMMIT TRANSACTION ndFillObjTable_xml
	exec master..nqp_sp_error @pidx
	RAISERROR('ndFillObjTable_xml: failed in IF EXISTS (SELECT ndid FROM dbo.ndNewObj...',18,-1)
	RETURN -1
END


UPDATE dbo.ndNewObj
	SET p_typename= f.TypeName

	From dbo.fnListAllMachineType(0) f
	WHERE (p_typename = '' OR p_typename IS NULL)
		And f.machtype = @machtype 
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION ndFillObjTable_xml
	COMMIT TRANSACTION ndFillObjTable_xml
	exec master..nqp_sp_error @pidx
	RAISERROR('ndFillObjTable_xml: failed to update ndNewObj.p_typename',18,-1)
	RETURN -1
END


UPDATE dbo.ndNewObj
	SET typeid=0, p_typeid=0
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION ndFillObjTable_xml
	COMMIT TRANSACTION ndFillObjTable_xml
	exec master..nqp_sp_error @pidx
	RAISERROR('ndFillObjTable_xml: failed to init typeid/p_typeid',18,-1)
	RETURN -1
END

UPDATE dbo.ndNewObj
	SET typeid=T.TypeID
	FROM dbo.ObjectType T
	WHERE typename = T.Name
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION ndFillObjTable_xml
	COMMIT TRANSACTION ndFillObjTable_xml
	exec master..nqp_sp_error @pidx
	RAISERROR('ndFillObjTable_xml: failed to update ndNewObj.typeid',18,-1)
	RETURN -1
END
UPDATE dbo.ndNewObj
	SET p_typeid=T.TypeID
	FROM dbo.ObjectType T
	WHERE p_typename = T.Name
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION ndFillObjTable_xml
	COMMIT TRANSACTION ndFillObjTable_xml
	exec master..nqp_sp_error @pidx
	RAISERROR('ndFillObjTable_xml: failed to update ndNewObj.p_typeid',18,-1)
	RETURN -1
END
IF EXISTS (SELECT * FROM dbo.ndNewObj WHERE typeid=0 OR p_typeid=0)
BEGIN
	ROLLBACK TRANSACTION ndFillObjTable_xml
	COMMIT TRANSACTION ndFillObjTable_xml
	exec master..nqp_sp_error @pidx
	RAISERROR('ndFillObjTable_xml: invalid typename/p_typename',18,-1)
	RETURN -1
END
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION ndFillObjTable_xml
	COMMIT TRANSACTION ndFillObjTable_xml
	exec master..nqp_sp_error @pidx
	RAISERROR('ndFillObjTable_xml: failed in IF EXISTS (SELECT * FROM dbo.ndNewObj WHERE typeid=0 OR p_typeid=0)',18,-1)
	RETURN -1
END

EXEC @rc = dbo.Discovery @viewname, @jobid, @version, @mobjid
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	ROLLBACK TRANSACTION ndFillObjTable_xml
	COMMIT TRANSACTION ndFillObjTable_xml
	exec master..nqp_sp_error @pidx
	RAISERROR('ndFillObjTable_xml: Discovery failed, viewname %s, jobid %d, version %s',18,-1,@viewname, @jobid, @version)
	RETURN -1
END

COMMIT TRANSACTION ndFillObjTable_xml
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


