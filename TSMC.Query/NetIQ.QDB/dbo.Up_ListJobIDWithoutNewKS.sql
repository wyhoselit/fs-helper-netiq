IF OBJECT_ID ( 'dbo.Up_ListJobIDWithoutNewKS', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[Up_ListJobIDWithoutNewKS]
GO


CREATE Procedure [dbo].[Up_ListJobIDWithoutNewKS]
WITH ENCRYPTION
As

DECLARE @currentversion varchar(20)
SET NOCOUNT ON
SELECT  @currentversion = SubString(Max(BuildID),1,3) From dbo.KS
SELECT  'Parent Job ID'=J.JobID,
        'KS Name'=  
        Case CHARINDEX(':',J.KSName)
        When 0 Then J.KSName 
        Else SubString(J.KSName,CharIndex(':',J.KSName)+1,256)
        End,
        'Job Build ID' = J.BuildID, 
        'KS Build ID' = K.BuildID, 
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
        'Created By' = Case J.Status & 0x40000000 
        When 0x40000000 Then
        'Monitoring Policy'
        Else Case Charindex(':',J.KSName)
             When 0 Then 'Ad-hoc jobs'
             Else 'KS Group jobs'
             End
        End       
	FROM dbo.Job J(NOLOCK), 
             dbo.KS  K(NOLOCK) 
	WHERE J.Status & 0x08000000=0  
	and J.ParentJobID IS NULL
        and CHARINDEX('Report',J.KSName)=0  
        and CHARINDEX('SAP',J.KSName)=0     

        and (Upper(J.KSName) = Upper(K.Name) Or
                           (Upper(J.KSName) like '%'+Upper(K.Name)+'%') And Charindex(':',J.KSName)<>0)              
        and CHARINDEX(':',K.Name)=0
        and SubString(K.BuildID,1,3) <> @currentversion
        and J.JobID IN(Select distinct ParentJobID From 
                       dbo.Job Where 
                       SubString(BuildID,1,3) < @currentversion 
                       and ParentJobID IS NOT NULL)
        ORDER BY J.JobID
SET NOCOUNT OFF


GO


