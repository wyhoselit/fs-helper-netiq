IF OBJECT_ID ( 'dbo.FetchServerObjInView', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchServerObjInView]
GO


CREATE PROCEDURE [dbo].[FetchServerObjInView]
  @viewid int
WITH ENCRYPTION
AS
  SET NOCOUNT ON
  DECLARE @stime int, @pidx int
  exec master..nqp_sp_try 'FetchServerObjInView', @pidx output, @stime output
  SELECT V.ObjID, V.ParentObjID, O.TypeID, V.IconID, 
		O.C1EventCount, O.C2EventCount, O.C3EventCount, O.C4EventCount,
		O.JobCount, O.RootMachineObjID, O.Status, O.Platform, O.ModificationTime, 0 VersID, O.RootSrvObjID, O.Name,
			Header1,String1,Header2,String2,Header3,String3,Header4,String4,
			Header5,String5,Header6,String6,Header7,String7,Header8,String8
		, dbo.GetAgentVersionByMachineObjID (O.RootMachineObjID)  
  FROM dbo.ViewHierarchy V (NOLOCK), dbo.Object O (NOLOCK), dbo.ObjectType T (NOLOCK)
  WHERE V.ObjID = O.ObjID 
	AND O.TypeID = T.TypeID
	AND V.ViewID = @viewid
	AND V.Status & 0x08000000 = 0
	AND O.Status & 0x08000000 = 0
	AND (T.VTypeID = 1001 OR T.VTypeID IN (SELECT TypeID From fnListAllMachineType(0)))

	AND T.Name <> 'NT_CPUFolder'
	AND T.Name <> 'UNIX_CPUFolder'

   ORDER BY O.RootMachineObjID, O.RootSrvObjID


  exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


