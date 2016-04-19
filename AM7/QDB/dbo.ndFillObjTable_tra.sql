IF OBJECT_ID ( 'dbo.ndFillObjTable_tra', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[ndFillObjTable_tra]
GO


CREATE PROCEDURE [dbo].[ndFillObjTable_tra]
	@viewname varchar(20),
	@jobid int,
	@version varchar(255)
WITH ENCRYPTION
AS
DECLARE @rc int
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'ndFillObjTable_tra', @pidx output, @stime output

BEGIN TRANSACTION ndFillObjTable_tra
SAVE TRANSACTION ndFillObjTable_tra

IF (@version < '3')
BEGIN



	UPDATE dbo.ndNewObj
		SET typeid = typeid * -1, p_typeid = p_typeid * -1
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION ndFillObjTable_tra
		COMMIT TRANSACTION ndFillObjTable_tra
		exec master..nqp_sp_error @pidx
		RAISERROR('ndFillObjTable_tra: failed to init typeid/p_typeid',18,-1)
		RETURN -1
	END
	
	UPDATE dbo.ndNewObj
		SET typeid = N.TypeID
		FROM dbo.ObjectType N,dbo.ObjectType20 O
		WHERE O.TypeID = dbo.ndNewObj.typeid * -1 AND O.Name=N.Name
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION ndFillObjTable_tra
		COMMIT TRANSACTION ndFillObjTable_tra
		exec master..nqp_sp_error @pidx
		RAISERROR('ndFillObjTable_tra: failed to update ndNewObj.typeid',18,-1)
		RETURN -1
	END
	UPDATE dbo.ndNewObj
		SET p_typeid = N.TypeID
		FROM dbo.ObjectType N,dbo.ObjectType20 O
		WHERE O.TypeID = dbo.ndNewObj.p_typeid * -1 AND O.Name=N.Name
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION ndFillObjTable_tra
		COMMIT TRANSACTION ndFillObjTable_tra
		exec master..nqp_sp_error @pidx
		RAISERROR('ndFillObjTable_tra: failed to update ndNewObj.p_typeid',18,-1)
		RETURN -1
	END
	IF EXISTS (SELECT * FROM dbo.ndNewObj WHERE typeid<0 OR p_typeid<0)
	BEGIN
		ROLLBACK TRANSACTION ndFillObjTable_tra
		COMMIT TRANSACTION ndFillObjTable_tra
		exec master..nqp_sp_error @pidx
		RAISERROR('ndFillObjTable_tra: invalid typeid/p_typeid',18,-1)
		RETURN -1
	END
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION ndFillObjTable_tra
		COMMIT TRANSACTION ndFillObjTable_tra
		exec master..nqp_sp_error @pidx
		RAISERROR('ndFillObjTable_tra: SELECT * FROM dbo.ndNewObj WHERE typeid<0 OR p_typeid<0',18,-1)
		RETURN -1
	END
END
ELSE
BEGIN
	DECLARE @componentid int
	SELECT @componentid=ComponentID FROM dbo.Component WHERE Name=@viewname
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION ndFillObjTable_tra
		COMMIT TRANSACTION ndFillObjTable_tra
		exec master..nqp_sp_error @pidx
		RAISERROR('ndFillObjTable_tra: SELECT @componentid=ComponentID FROM dbo.Component WHERE Name=@viewname',18,-1)
		RETURN -1
	END
	IF (@componentid IS NULL OR @componentid = 0)
	BEGIN



	
	
	
		SELECT @componentid=ComponentID FROM dbo.Component WHERE Name='Application'
		IF (@@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION ndFillObjTable_tra
			COMMIT TRANSACTION ndFillObjTable_tra
			exec master..nqp_sp_error @pidx
			RAISERROR('ndFillObjTable_tra: SELECT @componentid=ComponentID FROM dbo.Component WHERE Name=''Application''',18,-1)
			RETURN -1
		END

	END
	IF (@componentid <> -1)
	BEGIN
		
		UPDATE dbo.ndNewObj
			SET typeid=N.TypeID
			FROM dbo.ObjectType N
			WHERE ndid=1 AND N.ComponentID=@componentid AND N.VTypeID = dbo.ndNewObj.typeid
		IF (@@ERROR<>0)
		BEGIN
			ROLLBACK TRANSACTION ndFillObjTable_tra
			COMMIT TRANSACTION ndFillObjTable_tra
			exec master..nqp_sp_error @pidx
			RAISERROR('ndFillObjTable_tra: failed to convert vtypeid of the 1st row to typeid, viewname %s, jobid %d',18,-1,@viewname,@jobid)
			RETURN -1
		END
	END
	UPDATE dbo.ndNewObj
		SET typeid = -1*typeid, p_typeid = -1*p_typeid
		WHERE ndid <> 1
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION ndFillObjTable_tra
		COMMIT TRANSACTION ndFillObjTable_tra
		exec master..nqp_sp_error @pidx
		RAISERROR('ndFillObjTable_tra: failed to init typeid/p_typeid of ndNewObj, viewname %s, jobid %d',18,-1,@viewname,@jobid)
		RETURN -1
	END
	UPDATE dbo.ndNewObj
		SET typeid=N.TypeID
		FROM dbo.ObjectType N
		WHERE ndid<>1 AND N.ComponentID=@componentid AND N.VTypeID = -1*dbo.ndNewObj.typeid
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION ndFillObjTable_tra
		COMMIT TRANSACTION ndFillObjTable_tra
		exec master..nqp_sp_error @pidx
		RAISERROR('ndFillObjTable_tra: failed to convert vtypeid to typeid, viewname %s, jobid %d',18,-1,@viewname,@jobid)
		RETURN -1
	END
	UPDATE dbo.ndNewObj
		SET p_typeid=N.TypeID
		FROM dbo.ObjectType N
		WHERE ndid<>1 AND N.ComponentID=@componentid AND N.VTypeID = -1*dbo.ndNewObj.p_typeid
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION ndFillObjTable_tra
		COMMIT TRANSACTION ndFillObjTable_tra
		exec master..nqp_sp_error @pidx
		RAISERROR('ndFillObjTable_tra: failed to convert vp_typeid to p_typeid, viewname %s, jobid %d',18,-1,@viewname,@jobid)
		RETURN -1
	END
	IF (@componentid = -1)
	BEGIN
		UPDATE dbo.ndNewObj
			SET p_typeid = -1 * p_typeid
			WHERE ndid <> 1 AND (p_typeid = -2 OR p_typeid= -16) 
		IF (@@ERROR<>0)
		BEGIN
			ROLLBACK TRANSACTION ndFillObjTable_tra
			COMMIT TRANSACTION ndFillObjTable_tra
			exec master..nqp_sp_error @pidx
			RAISERROR('ndFillObjTable_tra: failed to set ndNewObj.p_typeid to 2',18,-1)
			RETURN -1
		END
	END
	IF EXISTS (SELECT * FROM ndNewObj WHERE typeid < 0 OR p_typeid < 0)
	BEGIN
		ROLLBACK TRANSACTION ndFillObjTable_tra
		COMMIT TRANSACTION ndFillObjTable_tra
		exec master..nqp_sp_error @pidx
		RAISERROR('ndFillObjTable_tra: found invalid typeid/p_typeid, or invalid component name %s - check dbo.Component table.', 18, -1, @viewname)
		RETURN -1
	END
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION ndFillObjTable_xml
		COMMIT TRANSACTION ndFillObjTable_xml
		exec master..nqp_sp_error @pidx
		RAISERROR('ndFillObjTable_xml: failed in IF EXISTS (SELECT * FROM ndNewObj WHERE typeid < 0 OR p_typeid < 0)',18,-1)
		RETURN -1
	END
END

EXEC @rc = dbo.Discovery @viewname, @jobid, @version
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	ROLLBACK TRANSACTION ndFillObjTable_tra
	COMMIT TRANSACTION ndFillObjTable_tra
	exec master..nqp_sp_error @pidx
	RAISERROR('ndFillObjTable_tra: Discovery failed, viewname %s, jobid %d, version %s',18,-1,@viewname, @jobid, @version)
	RETURN -1
END

COMMIT TRANSACTION ndFillObjTable_tra
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


