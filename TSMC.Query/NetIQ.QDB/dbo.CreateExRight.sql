IF OBJECT_ID ( 'dbo.CreateExRight', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateExRight]
GO


CREATE PROCEDURE [dbo].[CreateExRight] 
     @roleid       int,
     @machineobjid int,
     @rightid      int
WITH ENCRYPTION
AS

IF NOT EXISTS(SELECT * FROM dbo.SRole WHERE RoleID = @roleid)
BEGIN
  RAISERROR('CreateExRight: invalid roleid %d',18,-1,@roleid)
  RETURN -1
END


IF NOT EXISTS(SELECT * FROM dbo.Object WHERE ObjID = @machineobjid AND Status&0x08000000=0)
BEGIN
  RAISERROR('CreateExRight: invalid machineobjid %d',18,-1,@machineobjid)
  RETURN -1
END


IF NOT EXISTS(SELECT * FROM dbo.SRoleRight WHERE RightID = @rightid)
BEGIN
  RAISERROR('CreateExRight: invalid rightid %d',18,-1, @rightid)
  RETURN -1
END

IF EXISTS(SELECT * FROM dbo.SExRight WHERE RoleID = @roleid AND MachineObjID = @machineobjid AND RightID = @rightid) 
BEGIN
  RAISERROR('CreateExRight: Exceptional Right already exist.',18,-1)
  RETURN -1
END

INSERT SExRight(RoleID,MachineObjID,RightID) VALUES(@roleid,@machineobjid,@rightid)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('CreateExRight: Failed to create exceptional rightid %d, roleid %d, machineobjid %d',18,-1, @rightid,@roleid,@machineobjid)
  RETURN -1
END
RETURN 0


GO


