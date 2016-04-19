IF OBJECT_ID ( 'dbo.CreateServerGroup', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateServerGroup]
GO


CREATE PROCEDURE [dbo].[CreateServerGroup]
	@viewid int,
	@grpobjid int output,
	@grpname varchar(128),
	@parentobjid int,
	@str1 varchar(128),
	@str2 varchar(128),
	@str3 varchar(128),
	@str4 varchar(128),
	@str5 varchar(128),
	@str6 varchar(128), 
	@str7 varchar(128),
	@str8 varchar(128)
WITH ENCRYPTION
AS
DECLARE @rc int, @ct int
DECLARE @platform int 
SELECT @platform = 0     
EXEC master..nq_now @ct output
BEGIN TRANSACTION CreateServerGroup
SAVE TRANSACTION CreateServerGroup
EXEC @rc = dbo.CreateObject @grpobjid out, @grpname,
	1, @ct, 0,@platform,  0, NULL, @str1, @str2, @str3, @str4,
	@str5, @str6, @str7, @str8
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	ROLLBACK TRANSACTION CreateServerGroup
	COMMIT TRANSACTION CreateServerGroup
	RAISERROR('CreateServerGroup: failed to create an obj for %s', 18,-1,@grpname)
	RETURN -1
END

UPDATE dbo.Object SET RootSrvObjID=@grpobjid WHERE ObjID=@grpobjid
IF (@@ERROR <> 0)
BEGIN 
	ROLLBACK TRANSACTION CreateServerGroup
	COMMIT TRANSACTION CreateServerGroup
	RAISERROR('CreateServerGroup: Failed to update rootsrvobjid for %s',18,-1,@grpname)
	RETURN -1
END

EXEC @rc = dbo.CreateViewHierarchy @viewid,@grpobjid,@parentobjid,73 
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	ROLLBACK TRANSACTION CreateServerGroup
	COMMIT TRANSACTION CreateServerGroup
	RAISERROR('CreateServerGroup: failed to create viewhierarchy for name %s, objid %d, parentobjid %d', 18,-1,@grpname,@grpobjid,@parentobjid)
	RETURN -1
END
COMMIT TRANSACTION CreateServerGroup
RETURN 0


GO


