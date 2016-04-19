IF OBJECT_ID ( 'dbo.UpdateVersionForDeleteObjects', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateVersionForDeleteObjects]
GO


CREATE Procedure [dbo].[UpdateVersionForDeleteObjects] 
WITH ENCRYPTION
As 
SET NOCOUNT ON
Create  Table #tmp_Version
(
RootMachineObjID  int, 
MachineName      Varchar(128),
Component        Varchar(20),
Version          Varchar(255),
ObjType		 Varchar (20),
Flag 		 int
)

Create Table #rpObjectDispName
(ObjTypeQDBName varchar(40) Not NULL,
 ObjTypeDisplayName varchar(40) Not NULL,
 ComponentName varchar(128) Not Null)

Insert #rpObjectDispName
       Select ObjTypeQDBName,
              ObjTypeDisplayName,
              ComponentName 
       From dbo.rpObjectDispName
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('UpdateVersionForDeleteObjects: Insert #rpObjectDispName failed.', 18, -1)
	RETURN -1
END 

Update #rpObjectDispName Set ComponentName = 'ACTIVEDS' Where ComponentName = 'AD'
Update #rpObjectDispName Set ComponentName = 'Report' Where ComponentName = 'AM Report'
Update #rpObjectDispName Set ComponentName = 'SITE' Where ComponentName = 'Site Server'
Update #rpObjectDispName Set ComponentName = 'NT' Where ComponentName = 'NT/2000/XP/2003'
Update #rpObjectDispName Set ComponentName = 'FIREWALL1' Where ComponentName = 'FW-1'
Update #rpObjectDispName Set ComponentName = 'ScanMailExch' Where ComponentName = 'ScanMail'
Update #rpObjectDispName Set ComponentName = 'BlackBerry' Where ComponentName = 'BES'
IF Not Exists(Select * From #rpObjectDispName Where ObjTypeQDBName='Web_Module')
BEGIN
   Insert #rpObjectDispName Values('Web_Module', 'WebServices', 'WebServices')
END

Insert Into #tmp_Version
  	Select ObjID, MachineName, Component, Version, NULL, 0 
	From dbo.Version V, dbo.Object O 
	Where O.Name = V.MachineName 
	AND O.TypeID IN (SELECT TypeID From dbo.fnListAllMachineType(0))

	And V.Version <> ''

IF (@@ERROR <> 0)
BEGIN
	RAISERROR('UpdateVersionForDeleteObjects: Insert Into #tmp_Version failed.', 18, -1)
	RETURN -1
END
Update #tmp_Version
	Set ObjType = ObjTypeQDBName 
	From #tmp_Version V, #rpObjectDispName O 
	Where UPPER(V.Component) = UPPER(O.ComponentName)

Update  #tmp_Version Set Flag = 1
	From dbo.Object O , dbo.ObjectType T , #tmp_Version V
	where O.ObjID = O.RootSrvObjID and O.TypeID <>1 And T.TypeID = O.TypeID 
	And O.RootMachineObjID = V.RootMachineObjID And T.Name = V.ObjType
	And O.Status & 0x08000000 = 0
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('UpdateVersionForDeleteObjects: Update #tmp_Version Set Flag = 1 failed.', 18, -1)
	RETURN -1
END
Update  #tmp_Version Set Flag = 1 Where Component = 'Repository'
Delete dbo.Version 
	From dbo.Version V, #tmp_Version TV 
	Where V.MachineName =TV.MachineName
	And V.Component = TV.Component and TV.Flag = 0
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('UpdateVersionForDeleteObjects: Delete dbo.Version failed.', 18, -1)
	RETURN -1
END
Drop Table #tmp_Version
Drop Table #rpObjectDispName
SET NOCOUNT OFF
RETURN 0


GO


