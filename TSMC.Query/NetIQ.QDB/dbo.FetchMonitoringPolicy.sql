IF OBJECT_ID ( 'dbo.FetchMonitoringPolicy', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchMonitoringPolicy]
GO


CREATE PROCEDURE [dbo].[FetchMonitoringPolicy]
	@objid int
WITH ENCRYPTION
AS

IF (@objid = -1)
BEGIN
	SELECT DISTINCT A.VirtualKSID, C.Name KSBagName, A.ModificationTime, A.NumberOfRetry, dbo.fnLookupUserNameFromSID(A.CreateUserID)
	 FROM dbo.MonitoringPolicy A, dbo.VirtualKS C (NOLOCK)
	  WHERE A.VirtualKSID = C.VirtualKSID
	RETURN 0
END

SELECT DISTINCT A.VirtualKSID, C.Name KSBagName, A.ModificationTime, A.NumberOfRetry, dbo.fnLookupUserNameFromSID(A.CreateUserID)
 FROM dbo.MonitoringPolicy A, dbo.Object B (NOLOCK), dbo.VirtualKS C (NOLOCK)
  WHERE A.ObjID = B.ObjID
  AND A.VirtualKSID = C.VirtualKSID
  AND A.ObjID = @objid
  AND B.ObjID = @objid
RETURN 0


GO


