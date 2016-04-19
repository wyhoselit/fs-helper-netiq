IF OBJECT_ID ( 'dbo.Up_GetKSName', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[Up_GetKSName]
GO


CREATE Procedure [dbo].[Up_GetKSName]
WITH ENCRYPTION
As
Declare @pidx int, @stime int
Declare @currentversion varchar(20)
Exec master..nqp_sp_try 'Up_GetKSName', @pidx output, @stime output
Select @currentversion = SubString(Max(BuildID),1,3) 
       From dbo.KS(NOLOCK)
SELECT  distinct Name
        FROM dbo.KS (NOLOCK)
        WHERE CHARINDEX(':',Name)=0
        and CHARINDEX('Report',Name)=0  
        and CHARINDEX('SAP',Name)=0     

        and CHARINDEX('Action',Name)=0

        and SubString(BuildID,1,3) = @currentversion
        and Name IN (Select distinct Case Charindex(':',KSName)
                     WHEN 0  Then KSName
                     ELSE SubString(KSName,Charindex(':',KSName)+1,255)
                     END
                     From dbo.Job(NOLOCK) 
                     Where SubString(BuildID,1,3)<@currentversion
                     And Status&0x48000000 = 0)
        Order by Name
IF (@@error<>0)
BEGIN
     RAISERROR('Up_GetKSName: Select KS failed.',18,-1)
     Exec master..nqp_sp_error @pidx
     RETURN -1
END
Exec master..nqp_sp_done @pidx, @stime
return 0


GO


