/****** Script for SelectTopNRows command from SSMS  ******/
SELECT [ViewID]
      ,ThisObj = dbo.GetNameFromObjID([ObjID])
      ,[ObjID]
      ,[ParentObjID]
      ,[IconID]
      ,[ModificationTime]
      ,[Status]
      ,[QDW_Flag]
  FROM [QDB_TWM].[dbo].[ViewHierarchy]
  
  where viewid = 0
  and parentobjid =1
  
  
  SELECT [ViewID]
      ,ThisObj = dbo.GetNameFromObjID([ObjID])
      ,[ObjID]
      ,[ParentObjID]
      ,[IconID]
      ,[ModificationTime]
      ,[Status]
      ,[QDW_Flag]
  FROM [QDB_TWM].[dbo].[ViewHierarchy]
  
  where viewid = 0
  and parentobjid =456
  
   
  SELECT [ViewID]
      ,ThisObj = dbo.GetNameFromObjID([ObjID])
      ,[ObjID]
      ,[ParentObjID]
      ,[IconID]
      ,[ModificationTime]
      ,[Status]
      ,[QDW_Flag]
  FROM [QDB_TWM].[dbo].[ViewHierarchy]
  
  where viewid = 0
  and parentobjid =454
  
  
