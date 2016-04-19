IF OBJECT_ID ( 'dbo.Up_FetchPJobListByKS', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[Up_FetchPJobListByKS]
GO


CREATE Procedure [dbo].[Up_FetchPJobListByKS]
	@override int,
        @ksname varchar(256)
WITH ENCRYPTION
As

Declare @rc int
Declare @pidx int, @stime int
Declare @currentversion varchar(20)
Exec master..nqp_sp_try 'Up_FetchPJobListByKS', @pidx output, @stime output
Exec @rc = dbo.ifadmin
IF (@@error<>0)
BEGIN
     RAISERROR('Up_FetchPJobListByKS: ifadmin returns error',18,-1)
     Exec master..nqp_sp_error @pidx
     RETURN -1
END
IF (@rc=0)
BEGIN
     RAISERROR('Up_FetchPJobListByKS: non-admin user cannot perform job upgrade.',18,-1)
     Exec master..nqp_sp_error @pidx
     RETURN -1
END
SELECT @currentversion = SubString(Max(BuildID),1,3) 
       From dbo.KS (NOLOCK)


if (@override = 1)
	select @currentversion = 'zzz'

SELECT  J.JobID, J.ParentJobID, 
        @ksname, 
        SubString(J.BuildID,1,3), 
        J.Status
	FROM dbo.Job J
	WHERE (J.KSName = @ksname Or
        J.KSName Like '%:'+@ksname)
	and J.Status & 0x48000000=0  
	and J.ParentJobID IS NULL
        and CHARINDEX('Report',J.KSName)=0  
        and CHARINDEX('SAP',J.KSName)=0     

        and J.JobID IN(Select distinct ParentJobID From 
                       dbo.Job A(NOLOCK)
                       Where 
                       SubString(A.BuildID,1,3) < @currentversion  
                       and ParentJobID IS NOT NULL)
        ORDER BY J.JobID
IF (@@error<>0)
BEGIN
     RAISERROR('Up_FetchPJobListByKS: Select from Job Object failed.',18,-1)
     Exec master..nqp_sp_error @pidx
     RETURN -1  
END
Exec master..nqp_sp_done @pidx, @stime
Return 0


GO


