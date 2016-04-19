IF OBJECT_ID ( 'dbo.CreateObject', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateObject]
GO


CREATE PROCEDURE [dbo].[CreateObject]
	@objid int output, @name varchar(128 ), @typeid int,
	@discoverytime int, @status int, @platform int, @proxy int, 
	@rootmachineobjid int,
	@string1 varchar(128),@string2 varchar(128),
	@string3 varchar(128),@string4 varchar(128),
	@string5 varchar(128),@string6 varchar(128),
	@string7 varchar(128),@string8 varchar(128),
	@p_name varchar(128) = NULL,
	@p_typeid int = NULL,
	@rootsrvobjid int = NULL
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @mt int
DECLARE @stime int, @pidx int
EXEC master..nq_time @mt output
exec master..nqp_sp_try 'CreateObject', @pidx output, @stime output



BEGIN TRANSACTION CreateObject
SAVE TRANSACTION CreateObject



IF EXISTS(SELECT * from  dbo.fnListAllMachineType(0) Where TypeID = @typeid)
BEGIN
	SELECT @objid = NULL
	SELECT @objid = ObjID FROM dbo.Object (NOLOCK) WHERE Name=@name AND RootMachineObjID=@rootmachineobjid AND TypeID=@typeid AND Status&0x08000000 <> 0x08000000
	IF (@objid IS NOT NULL)
	BEGIN
		
		UPDATE dbo.Object
			SET String1=@string1,
			String2=@string2,
			String3=@string3,
			String4=@string4,
			String5=@string5,
			String6=@string6,
			String7=@string7,
			String8=@string8,
			RootSrvObjID=@rootsrvobjid,
			Status=
			CASE @typeid WHEN 2 THEN Status&0x7FFFFFFF 
				WHEN 16 THEN Status|0x80000000   
				WHEN 17 THEN Status|0x01000000 	
				ELSE Status|0x81000000 
				END	
			WHERE ObjID=@objid
		IF (@@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION CreateObject
			COMMIT TRANSACTION CreateObject
			exec master..nqp_sp_error @pidx
			RAISERROR('CreateObject: failed to update Object, name=%s, typeid=%d, rootmachineobjid=%d', 18, -1, @name, @typeid, @rootmachineobjid)
			RETURN -1
		END
		GOTO DONE
	END
END



IF (@rootmachineobjid IS NOT NULL AND @rootmachineobjid>1)
BEGIN
	IF (SELECT Status&0x80000000 FROM dbo.Object WHERE ObjID=@rootmachineobjid)=0x80000000
	BEGIN
		IF (@@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION CreateObject
			COMMIT TRANSACTION CreateObject
			exec master..nqp_sp_error @pidx
			RAISERROR('CreateObject: failed to SELECT Status&0x80000000 FROM dbo.Object WHERE ObjID=@rootmachineobjid rootmachineobjid=%d', 18, -1, @rootmachineobjid)
			RETURN -1
		END
		SELECT @status = @status|0x80000000
	END
	ELSE
	BEGIN
		IF (@@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION CreateObject
			COMMIT TRANSACTION CreateObject
			exec master..nqp_sp_error @pidx
			RAISERROR('CreateObject: failed to SELECT Status&0x80000000 FROM dbo.Object WHERE ObjID=@rootmachineobjid rootmachineobjid=%d', 18, -1, @rootmachineobjid)
			RETURN -1
		END
		SELECT @status = @status&0x7FFFFFFF
	END
	
	
	IF (SELECT Status&0x01000000 FROM dbo.Object WHERE ObjID=@rootmachineobjid)=0x01000000
	BEGIN
		IF (@@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION CreateObject
			COMMIT TRANSACTION CreateObject
			exec master..nqp_sp_error @pidx
			RAISERROR('CreateObject: failed to SELECT Status&0x01000000 FROM dbo.Object WHERE ObjID=@rootmachineobjid rootmachineobjid=%d', 18, -1, @rootmachineobjid)
			RETURN -1
		END
		SELECT @status = @status|0x01000000
	END		
	
END

INSERT dbo.Object (Name,TypeID,DiscoveryTime,Status,Platform,Proxy,
	C1EventCount,C2EventCount,C3EventCount,C4EventCount,
	JobCount,RootMachineObjID,String1,String2,String3,String4,
	String5,String6,String7,String8,RootSrvObjID,ModificationTime)
	VALUES (@name,@typeid,@discoverytime,@status,@platform,@proxy,
	0,0,0,0,
	0,@rootmachineobjid,@string1,@string2,@string3,@string4,
	@string5,@string6,@string7,@string8,@rootsrvobjid,@mt)
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION CreateObject
	COMMIT TRANSACTION CreateObject
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateObject: failed to insert Object, name=%s, typeid=%d, rootmachineobjid=%d', 18, -1, @name, @typeid, @rootmachineobjid)
	RETURN -1
END
SELECT @objid = @@IDENTITY

DONE:
COMMIT TRANSACTION CreateObject
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


