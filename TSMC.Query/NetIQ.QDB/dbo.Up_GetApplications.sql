IF OBJECT_ID ( 'dbo.Up_GetApplications', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[Up_GetApplications]
GO


CREATE Procedure [dbo].[Up_GetApplications]
WITH ENCRYPTION
As
Declare @pidx int, @stime int
Declare @currentversion varchar(20)
Exec master..nqp_sp_try 'Up_GetApplications', @pidx output, @stime output
SELECT @currentversion = SubString(Max(BuildID),1,3) 
        From dbo.KS (NOLOCK)
SELECT distinct 
	'KS Category' = Case Charindex(':',KSName)
	When 0 Then
	SubString(KSName,1,Charindex('_',KSName)-1) 
	Else
	SubString(KSName,Charindex(':',KSName)+1,Charindex('_',KSName)-(Charindex(':',KSName)+1)) 
	End
	From dbo.Job (NOLOCK)



	Where Status & 0x48000000 = 0 

	And Charindex('_',KSName) <> 0 
IF (@@error<>0)
BEGIN
     RAISERROR('Up_GetApplications: Select KS cateory failed.',18,-1)
     Exec master..nqp_sp_error @pidx
     RETURN -1
END
Exec master..nqp_sp_done @pidx, @stime
return 0


GO


