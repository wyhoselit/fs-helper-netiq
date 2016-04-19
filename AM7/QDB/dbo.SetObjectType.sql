IF OBJECT_ID ( 'dbo.SetObjectType', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[SetObjectType]
GO


CREATE PROCEDURE [dbo].[SetObjectType]
	@netiq int,
	@componentname varchar(128),
	@componentid int output,
	@typeid int output,
	@vtypeid int output,
	@name varchar(40),
	@iconid int,
	@header1 varchar(20),
	@header2 varchar(20),
	@header3 varchar(20),
	@header4 varchar(20),
	@header5 varchar(20),
	@header6 varchar(20),
	@header7 varchar(20),
	@header8 varchar(20)
WITH ENCRYPTION
AS

DECLARE @mt int, @stime int, @pidx int
EXEC master..nq_time @mt output
exec master..nqp_sp_try 'SetObjectType', @pidx output, @stime output
DECLARE @myerror int, @myrowcount int

BEGIN TRANSACTION SetObjectType
SAVE TRANSACTION SetObjectType
SELECT @componentid=ComponentID FROM dbo.Component WHERE Name=@componentname
SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
IF (@myerror <> 0)
BEGIN
	ROLLBACK TRANSACTION SetObjectType
	COMMIT TRANSACTION SetObjectType 
	RAISERROR('SetObjectType: failed to select ComponentID from dbo.Component; %s',18,-1,@componentname)
	exec master..nqp_sp_error @pidx
	RETURN -1
END
IF (@myrowcount <> 1)
BEGIN
	IF NOT EXISTS (SELECT * FROM dbo.Component)
	BEGIN
		IF (@@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION SetObjectType
			COMMIT TRANSACTION SetObjectType 
			RAISERROR('SetObjectType: failed to select ComponentID from dbo.Component.',18,-1)
			exec master..nqp_sp_error @pidx
			RETURN -1
		END
		SELECT @componentid = 0
		SET IDENTITY_INSERT dbo.Component ON
		INSERT dbo.Component (ComponentID,Name) VALUES (@componentid, @componentname) 
		IF (@@ERROR<>0)
		BEGIN
			SET IDENTITY_INSERT dbo.Component OFF
			ROLLBACK TRANSACTION SetObjectType
			COMMIT TRANSACTION SetObjectType 
			RAISERROR('SetObjectType: failed to insert %s to dbo.Component',18,-1,@componentname)
			exec master..nqp_sp_error @pidx
			RETURN -1
		END
		SET IDENTITY_INSERT dbo.Component OFF
	END
	ELSE 
	BEGIN 
		IF (@@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION SetObjectType
			COMMIT TRANSACTION SetObjectType 
			RAISERROR('SetObjectType: failed to select ComponentID from dbo.Component.',18,-1)
			exec master..nqp_sp_error @pidx
			RETURN -1
		END
		IF (@netiq=0)
		BEGIN
		
			INSERT dbo.Component (Name) VALUES (@componentname)
			IF (@@ERROR<>0)
			BEGIN
				ROLLBACK TRANSACTION SetObjectType
				COMMIT TRANSACTION SetObjectType 
				RAISERROR('SetObjectType: failed to insert %s to dbo.Component',18,-1,@componentname)
				exec master..nqp_sp_error @pidx
				RETURN -1
			END
			SELECT @componentid=@@IDENTITY
		END
		ELSE
		BEGIN
			SELECT @componentid=MIN(ComponentID)-1 FROM dbo.Component 
			IF (@@ERROR<>0)
			BEGIN 
				ROLLBACK TRANSACTION SetObjectType
				COMMIT TRANSACTION SetObjectType 
				RAISERROR('SetObjectType: failed to select min componentid-1 from Component; %s',18,-1,@componentname)
				exec master..nqp_sp_error @pidx
				RETURN -1 
			END
			SET IDENTITY_INSERT dbo.Component ON
			INSERT dbo.Component (ComponentID,Name) VALUES (@componentid, @componentname)
			IF (@@ERROR<>0)
			BEGIN 
				SET IDENTITY_INSERT dbo.Component OFF
				ROLLBACK TRANSACTION SetObjectType
				COMMIT TRANSACTION SetObjectType 
				RAISERROR('SetObjectType: failed to insert %s to Component',18,-1,@componentname)
				exec master..nqp_sp_error @pidx
				RETURN -1 
			END
			SET IDENTITY_INSERT dbo.Component OFF 
		END
	END
END
SELECT @vtypeid=MAX(VTypeID)+1 FROM dbo.ObjectType WHERE ComponentID=@componentid
IF (@@ERROR<>0)
BEGIN 
	ROLLBACK TRANSACTION SetObjectType
	COMMIT TRANSACTION SetObjectType 
	RAISERROR('SetObjectType: failed to SELECT @vtypeid=MAX(VTypeID)+1 FROM dbo.ObjectType',18,-1)
	exec master..nqp_sp_error @pidx
	RETURN -1 
END
IF (@vtypeid IS NULL)
BEGIN
	SELECT @vtypeid= CASE @componentid WHEN 0 THEN 1 ELSE 1001 END
END
IF (@componentid=0)
BEGIN
	SELECT @typeid = TypeID FROM dbo.ObjectType WHERE ComponentID=@componentid AND Name=@name
	IF (@@ERROR<>0)
	BEGIN 
		ROLLBACK TRANSACTION SetObjectType
		COMMIT TRANSACTION SetObjectType 
		RAISERROR('SetObjectType: failed to SELECT @typeid = TypeID FROM dbo.ObjectType',18,-1)
		exec master..nqp_sp_error @pidx
		RETURN -1 
	END
	IF (@typeid IS NULL)
	BEGIN
		SELECT @typeid=MAX(TypeID)+1 FROM dbo.ObjectType WHERE TypeID<=20
		IF (@@ERROR<>0)
		BEGIN 
			ROLLBACK TRANSACTION SetObjectType
			COMMIT TRANSACTION SetObjectType 
			RAISERROR('SetObjectType: failed to SELECT @typeid=MAX(TypeID)+1 FROM dbo.ObjectType',18,-1)
			exec master..nqp_sp_error @pidx
			RETURN -1 
		END
		IF (@typeid IS NULL)
		BEGIN 
			SELECT @typeid=1
		END
		IF (@typeid>20)
		BEGIN
			ROLLBACK TRANSACTION SetObjectType
			COMMIT TRANSACTION SetObjectType 
			RAISERROR('SetObjectType: more than 20 rows for ComponentID 0',18,-1)
			exec master..nqp_sp_error @pidx
			RETURN -1
		END
		SET IDENTITY_INSERT dbo.ObjectType ON
		INSERT dbo.ObjectType (TypeID,Name,IconID,ComponentID,VTypeID,Header1,Header2,Header3,Header4,Header5,Header6,Header7,Header8)
			VALUES (@typeid,@name,@iconid,@componentid,@vtypeid,@header1,@header2,@header3,@header4,@header5,@header6,@header7,@header8)
		IF (@@ERROR<>0)
		BEGIN
			SET IDENTITY_INSERT dbo.ObjectType OFF
			ROLLBACK TRANSACTION SetObjectType
			COMMIT TRANSACTION SetObjectType 
			RAISERROR('SetObjectType: failed to insert component %s id %d to ObjectType',18,-1,@name,@componentid)
			exec master..nqp_sp_error @pidx
			RETURN -1 
		END
		SET IDENTITY_INSERT dbo.ObjectType OFF
	END
	ELSE
	BEGIN
		
		SELECT @vtypeid=VTypeID FROM dbo.ObjectType WHERE TypeID=@typeid
		IF (@@ERROR<>0)
		BEGIN
			ROLLBACK TRANSACTION SetObjectType
			COMMIT TRANSACTION SetObjectType 
			RAISERROR('SetObjectType: failed to SELECT @vtypeid=VTypeID FROM dbo.ObjectType',18,-1)
			exec master..nqp_sp_error @pidx
			RETURN -1
		END
		UPDATE dbo.ObjectType
			SET IconID=@iconid, Header1=@header1, Header2=@header2, Header3=@header3, Header4=@header4, Header5=@header5, Header6=@header6, Header7=@header7, Header8=@header8
			WHERE TypeID=@typeid
		IF (@@ERROR<>0)
		BEGIN
			ROLLBACK TRANSACTION SetObjectType
			COMMIT TRANSACTION SetObjectType 
			RAISERROR('SetObjectType: failed to update ObjectType for component %s, id %d',18,-1,@name,@componentid)
			exec master..nqp_sp_error @pidx
			RETURN -1
		END
	END
END
ELSE
BEGIN
	SELECT @typeid = TypeID FROM dbo.ObjectType WHERE ComponentID=@componentid AND Name=@name
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION SetObjectType
		COMMIT TRANSACTION SetObjectType 
		RAISERROR('SetObjectType: failed to SELECT @typeid=TypeID FROM dbo.ObjectType',18,-1)
		exec master..nqp_sp_error @pidx
		RETURN -1
	END
	IF (@typeid IS NULL)
	BEGIN
		
		
		SELECT @typeid=MIN(TypeID)+1
			FROM dbo.ObjectType
			WHERE TypeID > 20 AND TypeID+1 NOT IN (SELECT TypeID FROM dbo.ObjectType WHERE TypeID>20)
		IF (@@ERROR<>0)
		BEGIN
			ROLLBACK TRANSACTION SetObjectType
			COMMIT TRANSACTION SetObjectType 
			RAISERROR('SetObjectType: failed to SELECT @typeid=MIN(TypeID)+1 FROM dbo.ObjectType',18,-1)
			exec master..nqp_sp_error @pidx
			RETURN -1
		END
		IF (@typeid IS NULL)
			SELECT @typeid = 21
		SET IDENTITY_INSERT dbo.ObjectType ON
		INSERT dbo.ObjectType (TypeID,Name,IconID,ComponentID,VTypeID,Header1,Header2,Header3,Header4,Header5,Header6,Header7,Header8)
			VALUES (@typeid,@name,@iconid,@componentid,@vtypeid,@header1,@header2,@header3,@header4,@header5,@header6,@header7,@header8)
		IF (@@ERROR<>0)
		BEGIN
			SET IDENTITY_INSERT dbo.ObjectType OFF
			ROLLBACK TRANSACTION SetObjectType
			COMMIT TRANSACTION SetObjectType 
			RAISERROR('SetObjectType: failed to insert component %s id %d to ObjectType',18,-1,@name,@componentid)
			exec master..nqp_sp_error @pidx
			RETURN -1
		END
		SET IDENTITY_INSERT dbo.ObjectType OFF
	END
	ELSE
	BEGIN
		
		SELECT @vtypeid=VTypeID FROM dbo.ObjectType WHERE TypeID=@typeid
		IF (@@ERROR<>0)
		BEGIN
			ROLLBACK TRANSACTION SetObjectType
			COMMIT TRANSACTION SetObjectType 
			RAISERROR('SetObjectType: failed to SELECT @vtypeid=VTypeID FROM dbo.ObjectType',18,-1)
			exec master..nqp_sp_error @pidx
			RETURN -1
		END
		UPDATE dbo.ObjectType
			SET IconID=@iconid, Header1=@header1, Header2=@header2, Header3=@header3, Header4=@header4, Header5=@header5, Header6=@header6, Header7=@header7, Header8=@header8
			WHERE TypeID=@typeid
		IF (@@ERROR<>0)
		BEGIN
			ROLLBACK TRANSACTION SetObjectType
			COMMIT TRANSACTION SetObjectType 
			RAISERROR('SetObjectType: failed to update ObjectType for component %s, id %d',18,-1,@name,@componentid)
			exec master..nqp_sp_error @pidx
			RETURN -1
		END
	END
END
COMMIT TRANSACTION SetObjectType 
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


