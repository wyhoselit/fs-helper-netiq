IF OBJECT_ID ( 'dbo.Up_FetchJobListByKSG', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[Up_FetchJobListByKSG]
GO


CREATE Procedure [dbo].[Up_FetchJobListByKSG]
       @jobid int,
       @ksgroupname varchar(256) output
WITH ENCRYPTION
As

Declare @ksname varchar(256)
Declare @virtualksid int
Declare @pidx int, @stime int
Declare @rc   int
Exec master..nqp_sp_try 'Up_FetchJobListByKSG', @pidx output, @stime output

EXEC @rc = dbo.ifadmin
IF (@@error<>0)
BEGIN
    RAISERROR('Up_FetchJobListByKSG: ifadmin returns error',18,-1)
    Exec master..nqp_sp_error @pidx
    RETURN -1
END
IF (@rc=0)
BEGIN
    RAISERROR('Up_FetchJobListByKSG: non-admin user cannot perform job upgrade.',18,-1)
    Exec master..nqp_sp_error @pidx
    RETURN -1
END
Select @ksname = KSName 
       From dbo.Job 
       Where JobID = @jobid 
       And CharIndex(':',KSName)<>0
IF (@@rowcount <> 1 or @@error <> 0)
BEGIN
    Raiserror('Up_FetchJobListByKSG: jobid %d does not belong to a KSG/MP.',18,-1,@jobid)
    Exec master..nqp_sp_error @pidx
    return -1
END
Select @virtualksid = CONVERT(int,SubString(@ksname,1,Charindex(':',@ksname)-1))
Select @ksgroupname = Name 
       From dbo.VirtualKS
       Where VirtualKSID = @virtualksid
SELECT  Distinct
        J.JobID, 
        J.ParentJobID, 
        O.Name, 
        Substring(J.KSName,Charindex(':',J.KSName)+1,256), 
        J.BuildID, 
        J.Status,
        V.Version
	FROM dbo.Job J,dbo.Object O,dbo.Version V
	WHERE J.Status & 0x48000000 = 0x40000000 
        and J.ParentJobID IS NOT NULL
        and J.MachineObjID = O.ObjID
        and KSName LIKE  '%' + CONVERT(Varchar(20),@virtualksid) + '%'
        and O.Name = V.MachineName
        and CHARINDEX('Report',J.KSName)=0  
        and CHARINDEX('SAP',J.KSName)   =0  

        and (UPPER(J.KSName) like UPPER('%' + V.Component + '%'))
	ORDER BY J.JobID
IF (@@error<>0)
BEGIN
    raiserror('Up_FetchJobListByKSG: Select from Job,Object and Version tables failed. jobid = %d.',18,-1,@jobid)
    Exec master..nqp_sp_error @pidx
    return -1
END
Exec master..nqp_sp_done @pidx, @stime

Return 0


GO


