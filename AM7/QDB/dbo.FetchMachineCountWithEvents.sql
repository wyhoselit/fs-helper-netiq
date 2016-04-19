IF OBJECT_ID ( 'dbo.FetchMachineCountWithEvents', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchMachineCountWithEvents]
GO


CREATE PROCEDURE [dbo].[FetchMachineCountWithEvents]
  @viewid int
WITH ENCRYPTION
AS
SELECT R.ObjID, R.Name
	   ,SUM(O.C1EventCount) C1EventCount
   	   ,SUM(O.C2EventCount) C2EventCount
	   ,SUM(O.C3EventCount) C3EventCount
	   ,SUM(O.C4EventCount) C4EventCount
FROM   dbo.Object O (NOLOCK), dbo.Object R (NOLOCK), 
       dbo.ViewHierarchy V (NOLOCK)
WHERE  O.RootMachineObjID = R.ObjID 
  AND  O.ObjID = V.ObjID
  AND  V.ViewID = @viewid
  AND  O.Status&0x08000000=0
  AND  R.Status&0x08000000=0
GROUP BY R.ObjID, R.Name 
HAVING (SUM(O.C1EventCount)<>0 OR SUM(O.C2EventCount)<>0 
  OR SUM(O.C3EventCount)<>0 OR SUM(O.C4EventCount)<>0)


GO


