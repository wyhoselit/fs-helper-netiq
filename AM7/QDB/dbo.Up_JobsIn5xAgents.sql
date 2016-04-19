IF OBJECT_ID ( 'dbo.Up_JobsIn5xAgents', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[Up_JobsIn5xAgents]
GO


CREATE Procedure [dbo].[Up_JobsIn5xAgents]
WITH ENCRYPTION
AS
Declare @machine varchar(128)
Declare @component varchar(50)
Declare @build varchar(20)
Declare @buildid varchar(20)     
Declare @buildid2 varchar(20)     
Declare @machineobjid int
SET NOCOUNT ON        
Select  @buildid = '4.5'
Select  @buildid2 = '4.6'
Create Table #jobsinoldagents
(Computer varchar(128),
 JobID   int,
 ParentJobID int,
 KSName  varchar(256),
 BuildID varchar(20),
 AgentBuildID varchar(20),
 CreateBy varchar(20))
Declare c_agent CURSOR For
Select MachineName, 
       Max(Version)
       FROM dbo.Version 
       Group by MachineName
OPEN c_agent
Fetch Next From c_agent into @machine, @build
WHILE (@@Fetch_Status = 0)
BEGIN
    IF (SubString(@build,1,3) >= @buildid AND SubString(@build,1,3) <= @buildid2)
	OR 
	(SUBSTRING(@build,1,3) = '2.0')
    BEGIN
        Select @machineobjid = ObjID 
           From dbo.Object 
           Where UPPER(Name) = UPPER(@machine)
        INSERT INTO #jobsinoldagents 
        Select Machine=@machine, JobID, ParentJobID, KSName, BuildID, AgentBuild=@build,
           'Created By' = Case J.Status & 0x40000000 
           When 0x40000000 Then
             'Monitoring Policy'
           Else Case Charindex(':',J.KSName)
             When 0 Then 'Ad-hoc jobs'
             Else 'KS Group jobs'
             End
           End       
           From dbo.Job J 
           Where MachineObjID = @machineobjid
           And Status & 0x08000000 = 0
           And ParentJobID IS NOT NULL 
    END
    Fetch Next From c_agent into @machine, @build
END
Deallocate c_agent
SELECT ParentJobID As 'Parent Job ID',
       JobID As 'Child Job ID',
       Computer,
       KSName As 'KS Name',
       BuildID As 'KS Build ID',
       AgentBuildID As 'Agent Build ID',
       CreateBy As 'Created By' 
From #jobsinoldagents 
Order By ParentJobID,JobID
SET NOCOUNT OFF


GO


