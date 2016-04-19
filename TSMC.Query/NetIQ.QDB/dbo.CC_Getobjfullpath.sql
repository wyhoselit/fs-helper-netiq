IF OBJECT_ID ( 'dbo.CC_Getobjfullpath', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_Getobjfullpath]
GO


CREATE PROCEDURE [dbo].[CC_Getobjfullpath]
	@objid int,
	@objfullpath varchar(3000) output,
	@flag int = 0	
WITH ENCRYPTION
AS






DECLARE @typeid int, @objname varchar(128), @typename varchar(255)
DECLARE @cobjid int, @pobjid int, @ptypeid int


SELECT @typeid=O.TypeID,@objname=Name, @typename=CASE Status&0x81000000 WHEN 0 THEN 'NT_MachineFolder'
					WHEN 0x01000000 THEN 'NT_VIR_MachineFolder' 
					WHEN 0x80000000 THEN 'UNIX_MachineFolder' 
					ELSE 'UNIX_MachineFolder' END  
	FROM dbo.Object O(NOLOCK)
	WHERE ObjID=@objid AND Status&0x08000000=0 


IF (@typeid IS NULL)
BEGIN
  RAISERROR('CC_Getobjfullpath: invalid objid %d',18,-1,@objid)
  RETURN -1
END

CREATE TABLE #typeid (typeid int)
IF (@@ERROR<>0)
BEGIN
  RAISERROR('CC_Getobjfullpath: failed to create table #typeid',18,-1)
  RETURN -1
END 
INSERT #typeid (typeid) SELECT TypeID FROM dbo.ObjectType (NOLOCK) WHERE Name=@typename
IF (@@ERROR<>0)
BEGIN
  RAISERROR('CC_Getobjfullpath: failed to insert #typeid',18,-1)
  RETURN -1
END

INSERT #typeid (typeid)
	SELECT TypeID FROM ObjectType T (NOLOCK), (SELECT VTypeID=MIN(VTypeID),ComponentID=ComponentID FROM dbo.ObjectType (NOLOCK) WHERE ComponentID in (select ComponentID from Component C where C.Name <> '_AppManager_' AND C.Name <> 'NT' AND C.Name <> 'UNIX') group by ComponentID) O
	WHERE T.VTypeID=O.VTypeID
	AND T.ComponentID=O.ComponentID
IF (@@ERROR<>0)
BEGIN
  RAISERROR('CC_Getobjfullpath: failed to insert #typeid',18,-1)
  RETURN -1
END
IF (@flag=0)
	SELECT @objfullpath=@objname + ':' + LTRIM(STR(@objid))
ELSE
	SELECT @objfullpath=LTRIM(STR(@objid))
IF EXISTS (SELECT typeid FROM #typeid WHERE typeid=@typeid)
BEGIN
	RETURN 0
END

SELECT @cobjid = @objid
NEXTOBJ:
SELECT @pobjid=ParentObjID FROM dbo.ViewHierarchy (NOLOCK) WHERE ViewID=0 AND ObjID=@cobjid AND Status & 0x08000000 <> 0x08000000
IF (@pobjid IS NULL) RETURN 0
SELECT @ptypeid=TypeID,@objname=Name FROM dbo.Object (NOLOCK) WHERE ObjID=@pobjid
IF (@flag=0)
	SELECT @objfullpath = @objname + ':' + @objfullpath
ELSE
	SELECT @objfullpath = LTRIM(STR(@pobjid)) + ':' + @objfullpath
IF EXISTS (SELECT typeid FROM #typeid WHERE typeid=@ptypeid)
BEGIN
  RETURN 0
END
SELECT @cobjid = @pobjid, @pobjid = NULL
GOTO NEXTOBJ


GO


