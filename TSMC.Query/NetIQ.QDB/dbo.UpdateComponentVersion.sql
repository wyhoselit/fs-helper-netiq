IF OBJECT_ID ( 'dbo.UpdateComponentVersion', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateComponentVersion]
GO


CREATE Procedure [dbo].[UpdateComponentVersion]
       @type varchar(20) = 'Report' 
WITH ENCRYPTION
As
Declare @objtypeqdbname varchar(40)
Declare @component varchar(128)

SET NOCOUNT ON
Create Table #Version_Temp
(MachineName varchar(128) NOT NULL,
 Component   varchar(20)  NOT NULL)

Create Table #rpObjectDispName
(ObjTypeQDBName varchar(40) Not NULL,
 ObjTypeDisplayName varchar(40) Not NULL,
 ComponentName varchar(128) Not Null)

Insert #rpObjectDispName
       Select ObjTypeQDBName,
              ObjTypeDisplayName,
              ComponentName 
       From dbo.rpObjectDispName
 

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

Declare ObjectType_Cursor CURSOR FOR
SELECT distinct ObjTypeQDBName, ComponentName
From #rpObjectDispName Where ComponentName Not IN('All Components','Custom App','DB2')
Open ObjectType_Cursor
Fetch Next From ObjectType_Cursor INTO @objtypeqdbname, @component
WHILE (@@Fetch_Status = 0)
BEGIN
     IF (UPPER(@type) = UPPER('Update'))
     BEGIN
        INSERT INTO dbo.Version 
	SELECT (B.Name),@component, ''
	FROM dbo.Object O (NOLOCK),
             dbo.Object B (NOLOCK),
             dbo.ObjectType OT (NOLOCK)
	WHERE O.TypeID = OT.TypeID
	AND UPPER(OT.Name) = UPPER(@objtypeqdbname)
	AND O.Status & 0x08000000 = 0 
        AND O.RootMachineObjID    = B.ObjID
	AND B.Status & 0x08000000 = 0 
	AND UPPER(B.Name) Not IN(
 	                   Select UPPER(MachineName) From dbo.Version(NOLOCK) 
                           Where  UPPER(Component) = UPPER(@component))      
	Order by B.Name
        IF (@@error <> 0)
        BEGIN
             Raiserror('UpdateComponentVersion:INSERT into dbo.Version failed. component = %s',18,-1, @component)
	     Return -1
        END
	Fetch Next From ObjectType_Cursor INTO @objtypeqdbname, @component
    END
    ELSE
    BEGIN
        INSERT INTO dbo.#Version_Temp 
	SELECT (B.Name),@component
	FROM dbo.Object O (NOLOCK),
             dbo.Object B (NOLOCK),
             dbo.ObjectType OT (NOLOCK)
	WHERE O.TypeID = OT.TypeID
	AND UPPER(OT.Name) = UPPER(@objtypeqdbname)
	AND O.Status & 0x08000000 = 0 
        AND O.RootMachineObjID    = B.ObjID
	AND B.Status & 0x08000000 = 0 
        AND UPPER(B.Name) Not IN(
 	                   Select UPPER(MachineName) From dbo.Version(NOLOCK) 
                           Where Upper(Component) = Upper(@component))
	Order by B.Name
	Fetch Next From ObjectType_Cursor INTO @objtypeqdbname, @component
   END   
END
DEALLOCATE ObjectType_Cursor
IF (UPPER(@type) = UPPER('Report'))  
   SELECT * From #Version_Temp
SET NOCOUNT OFF
RETURN 0


GO


