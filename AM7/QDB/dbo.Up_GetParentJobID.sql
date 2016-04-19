IF OBJECT_ID ( 'dbo.Up_GetParentJobID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[Up_GetParentJobID]
GO


CREATE Procedure [dbo].[Up_GetParentJobID]
      @override         int
WITH ENCRYPTION
As
Declare @pidx int, @stime int
Declare @currentversion varchar(20)
Declare @minimumversion varchar(20)
Declare @overrideversion varchar(20)
Exec master..nqp_sp_try 'Up_GetParentJobID', @pidx output, @stime output
SELECT @currentversion = SubString(Max(BuildID),1,3) From dbo.KS
if (@override = 1) 
begin
  
  IF (@currentversion = NULL)
  Begin
	select @currentversion='zzz'
  End
  select @overrideversion = @currentversion 
  select @minimumversion = ''
end
else
begin
  select @overrideversion = @currentversion
  select @minimumversion = @currentversion
end

SELECT  J.JobID As 'Parent Job ID',
        'KS Name'=   
        Case CHARINDEX(':',J.KSName)
        When 0 Then J.KSName 
        Else SubString(J.KSName,CharIndex(':',J.KSName)+1,255)
        End ,
        'Job Build ID' = ISNULL(J.BuildID, 'Multiple build IDs'),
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
        'Created By' = Case CHARINDEX(':',J.KSName)
        When 0 Then 
             'Ad-hoc Job'
        Else 'KS Group Job'
        End
        FROM dbo.Job J(NOLOCK), 
        dbo.KS K(NOLOCK),
        dbo.vwVirtualKSReconciled V(NOLOCK)
	WHERE J.Status & 0x48000000=0  
	and J.ParentJobID IS NULL
        and CHARINDEX('Report',J.KSName)=0  
        and CHARINDEX('SAP',J.KSName)=0     

        and Upper(J.KSName) = Upper(V.Name)
        and Upper(K.Name) = Upper(V.[Proper KS Name])


        and SubString(K.BuildID,1,3) >= @minimumversion
        and J.JobID IN(Select distinct ParentJobID From dbo.Job 
			Where SubString(BuildID,1,3) < @overrideversion
                       	and  ParentJobID IS NOT NULL
			and Status&0x08000000 = 0)
UNION 
SELECT  J.JobID As 'Parent Job ID',
        'KS Name'=   
        Case CHARINDEX(':',J.KSName)
        When 0 Then J.KSName 
        Else SubString(J.KSName,CharIndex(':',J.KSName)+1,255)
        End ,
        'Job Build ID' = ISNULL(J.BuildID, 'Multiple build IDs'),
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
        'Created By' = Case CHARINDEX(':',J.KSName)
        When 0 Then 
             'Ad-hoc Job'
        Else 'KS Group Job'
        End
        FROM dbo.Job J(NOLOCK), 
        dbo.KS K(NOLOCK)
	WHERE J.Status & 0x48000000=0  
	and J.ParentJobID IS NULL
        and CHARINDEX('Report',J.KSName)=0  
        and CHARINDEX('SAP',J.KSName)=0     

        and not exists (select 1 from dbo.vwVirtualKSReconciled V(NOLOCK) where Upper(V.Name) = Upper(J.KSName))
        and Upper(K.Name) = Upper(RTrim(SubString(J.KSName, CHARINDEX(':',J.KSName)+1, Len(J.KSName)-CHARINDEX(':',J.KSName) )) )


        and SubString(K.BuildID,1,3) >= @minimumversion
        and J.JobID IN(Select distinct ParentJobID From dbo.Job 
			Where SubString(BuildID,1,3) < @overrideversion
                       	and  ParentJobID IS NOT NULL
			and Status&0x08000000 = 0)

UNION All 
SELECT  J.JobID As 'Parent Job ID',
        'KS Name'=   
        Case CHARINDEX(':',J.KSName)
        When 0 Then J.KSName 
        Else SubString(J.KSName,CharIndex(':',J.KSName)+1,255)
        End ,
        'Job Build ID' = ISNULL(J.BuildID, 'Multiple build IDs'),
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
        'Created By' = Case CHARINDEX(':',J.KSName)
        When 0 Then 
            'Ad-hoc Job'
        Else 'KS Group Job'
        End
        FROM dbo.Job J(NOLOCK)
	WHERE J.Status & 0x48000000=0  
	and J.ParentJobID IS NULL
        and CHARINDEX('Report',J.KSName)=0  
        and CHARINDEX('SAP',J.KSName)=0     

        and Len(J.KSName) = 40
        and Charindex(':',J.KSName,1) <> 0

        and J.JobID IN(Select distinct ParentJobID From 
                       dbo.Job Where 

                       SubString(BuildID,1,3) < @overrideversion 
                       and ParentJobID IS NOT NULL
			and Status&0x08000000 = 0)

        ORDER BY J.JobID
IF (@@error<>0)
BEGIN
     RAISERROR('Up_GetParentJobID: Select from Job failed.',18,-1)
     Exec master..nqp_sp_error @pidx
     RETURN -1
END
Exec master..nqp_sp_done @pidx, @stime

Return 0


GO


