IF OBJECT_ID ( 'dbo.CreatendNewObj_debug', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreatendNewObj_debug]
GO


CREATE PROCEDURE [dbo].[CreatendNewObj_debug]
	@name varchar(128),
	@typeid int,
	@platform int,
	@p_name varchar(128),
	@p_typeid int,
	@disctime int,
	@str1 varchar(128),
	@str2 varchar(128),
	@str3 varchar(128),
	@str4 varchar(128),
	@str5 varchar(128),
	@str6 varchar(128),
	@str7 varchar(128),
	@str8 varchar(128),
	@typename varchar(40),
	@p_typename varchar(40),
	@iconid int, 			
	@level_no	int = 0
WITH ENCRYPTION
AS
IF (@p_name IS NULL)
	SELECT @p_name=''
IF (@p_typename IS NULL)
	SELECT @p_typename=''

BEGIN TRANSACTION CreatendNewObj_debug
SAVE TRANSACTION CreatendNewObj_debug
IF (@iconid <> -1)
	INSERT dbo.ndNewObj(name,typeid,platform, p_name,p_typeid,disctime,str1,str2,str3,str4,str5,str6,str7,str8,typename,p_typename, iconid,level_no)
		VALUES (@name, @typeid, @platform,  @p_name, @p_typeid, @disctime, @str1, @str2, @str3, @str4, @str5, @str6, @str7, @str8,@typename,@p_typename, @iconid,@level_no)
ELSE
	INSERT dbo.ndNewObj(name,typeid,platform, p_name,p_typeid,disctime,str1,str2,str3,str4,str5,str6,str7,str8,typename,p_typename, iconid,level_no)
		VALUES (@name, @typeid,@platform,  @p_name, @p_typeid, @disctime, @str1, @str2, @str3, @str4, @str5, @str6, @str7, @str8,@typename,@p_typename, NULL,@level_no)

IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION CreatendNewObj_debug
	COMMIT TRANSACTION CreatendNewObj_debug
	RAISERROR('CreatendNewObj_debug: failed for name %s whose parent name is %s',18,-1,@name,@p_name)
	RETURN -1
END

IF (@iconid <> -1)
	INSERT dbo.ndNewObj_debug(name,typeid,platform, p_name,p_typeid,disctime,str1,str2,str3,str4,str5,str6,str7,str8,typename,p_typename, iconid,level_no)
		VALUES (@name, @typeid, @platform,  @p_name, @p_typeid, @disctime, @str1, @str2, @str3, @str4, @str5, @str6, @str7, @str8,@typename,@p_typename, @iconid,@level_no)
ELSE
	INSERT dbo.ndNewObj_debug(name,typeid,platform, p_name,p_typeid,disctime,str1,str2,str3,str4,str5,str6,str7,str8,typename,p_typename, iconid,level_no)
		VALUES (@name, @typeid,@platform,  @p_name, @p_typeid, @disctime, @str1, @str2, @str3, @str4, @str5, @str6, @str7, @str8,@typename,@p_typename, NULL,@level_no)

IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION CreatendNewObj_debug
	COMMIT TRANSACTION CreatendNewObj_debug
	RAISERROR('CreatendNewObj_debug: failed for name %s whose parent name is %s',18,-1,@name,@p_name)
	RETURN -1
END
COMMIT TRANSACTION CreatendNewObj_debug
RETURN 0


GO


