IF OBJECT_ID ( 'dbo.Up_MonitoringPolicyReport', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[Up_MonitoringPolicyReport]
GO


CREATE Procedure [dbo].[Up_MonitoringPolicyReport]
WITH ENCRYPTION
As
Set NOCOUNT ON
Declare @objfullpath varchar(255)
Declare @virtualksid int
Declare @objid int
Declare @name varchar(256)
DECLARE @vJobID int

Create table #version
(MachineName varchar(128),
 Version varchar(20))
INSERT #version
SELECT MachineName,Max(Version) 
	From dbo.Version
	Group By MachineName
Create table #mpksg
	([View/ServerGroup] varchar(1024),
	 KSGName varchar(256) NOT NULL,
	 JobID   int NOT NULL,
	 ParentJobID int NOT NULL,
	 Computer varchar(128)NOT NULL,
	 KSName varchar(256)NOT NULL,
	 KSBuildID varchar(20)NOT NULL,
	 Status varchar(40)NOT NULL,
	 AgentBuildID varchar(20))
Declare mpksg_cursor CURSOR FOR
Select distinct A.VirtualKSID, A.ObjID, B.VirtualJobID From dbo.MonitoringPolicy A, dbo.VirtualJob B where A.MonitoringPolicyID = B.MonitoringPolicyID
Open mpksg_cursor
Fetch Next From mpksg_cursor INTO @virtualksid, @objid, @vJobID
While (@@Fetch_Status = 0)
BEGIN
exec dbo.getobjfullpath @objid, @objfullpath output,0
select @objfullpath = SubString(@objfullpath,1,Charindex(Convert(varchar(20),@objid),@objfullpath)-2)
        SELECT  @name = Name From dbo.VirtualKS where VirtualKSID = @virtualksid

	INSERT #mpksg
	SELECT  Distinct 
	@objfullpath,
 	@name AS 'KSGName',
        J.JobID, 
        J.ParentJobID, 
        O.Name, 
        Substring(J.KSName,Charindex(':',J.KSName)+1,256), 
        J.BuildID, 
        'Status' = Case J.Status & 0xFF
        When  1 Then  'Running'
        When  2 Then  'Pending'
        When  4 Then  'Stopped'
        When  8 Then  'Pending'
        When 16 Then  'Closed'
        When 32 Then  'Pending'
        When 64 Then  'Stopped'
        When 128 Then 'Error' 
        Else 'Unknown'
        End, 
        V.Version
	FROM dbo.Job J,dbo.Object O,#version V
	WHERE J.Status & 0x48000000 = 0x40000000 
        and J.ParentJobID IS NOT NULL
        and J.MachineObjID = O.ObjID
        and KSName LIKE  '%' + CONVERT(Varchar(20),@virtualksid) + '%'
        and O.Name = V.MachineName

        and CHARINDEX('Report',J.KSName)=0  
        and CHARINDEX('SAP',J.KSName)   =0  

	AND J.VirtualJobID = @vJobID
        ORDER BY J.JobID
	Fetch Next From mpksg_cursor INTO @virtualksid, @objid, @vJobID
END
Deallocate mpksg_cursor
Select * From #mpksg Order by [View/ServerGroup],KSGName,ParentJobID,JobID
SET NOCOUNT OFF
Return 0


GO


