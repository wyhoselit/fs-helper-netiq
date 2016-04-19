IF OBJECT_ID ( 'dbo.Up_GetKSGroups', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[Up_GetKSGroups]
GO


CREATE Procedure [dbo].[Up_GetKSGroups]
WITH ENCRYPTION
As
Declare @pidx int, @stime int
Exec master..nqp_sp_try 'Up_GetKSGroups', @pidx output, @stime output
Select V.Name As 'KSG Name',
       M.MonitoringPolicyID As 'Monitoring Policy ID', 
       O.Name 'Object', 
       W.Name As 'View'
     From dbo.MonitoringPolicy M(NOLOCK), 
     dbo.VirtualKS V(NOLOCK),
     dbo.Object O(NOLOCK),
     dbo.Views W(NOLOCK) 
     Where V.VirtualKSID 
            IN(
               Select distinct B.ParentVKSID
               From dbo.KS A (NOLOCK), dbo.VirtualKS B(NOLOCK),
                    dbo.KS C (NOLOCK)
               Where A.VirtualKSID = B.VirtualKSID
               And SubString(A.Name,Charindex(':',A.Name)+1,40)= C.Name
               And SubString(A.BuildID,1,3) <= SubString(C.BuildID,1,3)
               And B.ParentVKSID IS NOT NULL

		)
     And M.VirtualKSID = V.VirtualKSID 
     And M.ObjID = O.ObjID
     And M.ViewID = W.ViewID 
 
IF (@@error<>0)
BEGIN
     RAISERROR('Up_GetKSGroups: Select from Job, Object failed.',18,-1)
     Exec master..nqp_sp_error @pidx
     RETURN -1
END
Exec master..nqp_sp_done @pidx, @stime
return 0


GO


