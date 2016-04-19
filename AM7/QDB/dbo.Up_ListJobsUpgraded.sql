IF OBJECT_ID ( 'dbo.Up_ListJobsUpgraded', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[Up_ListJobsUpgraded]
GO


CREATE Procedure [dbo].[Up_ListJobsUpgraded]
WITH ENCRYPTION
As

DECLARE @currentversion varchar(20)
SET NOCOUNT ON
SELECT  @currentversion = SubString(Max(BuildID),1,3) From dbo.KS
Select distinct A.ParentJobID, 
       'KS Name'=  
        Case CHARINDEX(':',A.KSName)
        When 0 Then A.KSName 
        Else SubString(A.KSName,CharIndex(':',A.KSName)+1,256)
        End,
        'KS BuildID' = A.BuildID, 
        'Status' = Case A.Status & 0xFF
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
        'Created By' = Case A.Status & 0x40000000 
        When 0x40000000 Then
        'Monitoring Policy'
        Else Case Charindex(':',A.KSName)
             When 0 Then 'Ad-hoc jobs'
             Else 'KS Group jobs'
             End
        End       
	From 
        dbo.Job A(NOLOCK)
        Where 
        SubString(A.BuildID,1,3) = @currentversion
        and A.ParentJobID IS NOT NULL
        and CHARINDEX('Report',A.KSName)=0  
        and CHARINDEX('SAP',A.KSName)=0     

        and A.Status & 0x08000000=0
        ORDER BY A.ParentJobID
SET NOCOUNT OFF
Return 0


GO


