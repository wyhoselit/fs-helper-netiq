IF OBJECT_ID ( 'dbo.Up_FetchJobListByParent', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[Up_FetchJobListByParent]
GO


CREATE Procedure [dbo].[Up_FetchJobListByParent] 
	@override int,
	@parentjobid int,
        @monitoringpolicy int output 
WITH ENCRYPTION
AS


Declare @rc int
Declare @pidx int, @stime int
Declare @buildid varchar(20)
Declare @ksname varchar(256)
Exec master..nqp_sp_try 'Up_FetchJobListByParent', @pidx output, @stime output
EXEC @rc = dbo.ifadmin
IF (@@error <> 0)
BEGIN
    RAISERROR('Up_FetchJobListByParent: ifadmin returns error',18,-1)
    Exec master..nqp_sp_error @pidx
    RETURN -1
END
IF (@rc = 0)
BEGIN
    RAISERROR('Up_FetchJobListByParent: non-admin user cannot perform job upgrade.',18,-1)
    Exec master..nqp_sp_error @pidx
    RETURN -1
END

IF NOT EXISTS(SELECT * FROM dbo.Job WHERE JobID = @parentjobid and ParentJobID IS NULL)
BEGIN
    RAISERROR('Up_FetchJobListByParent: Job %d is not a parentjob.',18,-1,@parentjobid)
    Exec master..nqp_sp_done @pidx, @stime
    return 0
END

IF EXISTS(SELECT * FROM dbo.Job WHERE JobID = @parentjobid and Status&0x40000000=0x40000000)
    Select @monitoringpolicy = 1
Else
    Select @monitoringpolicy = 0

SELECT @ksname = KSName
       From dbo.Job (NOLOCK)
       Where JobID = @parentjobid

IF (Charindex(':',@ksname)>0) 
BEGIN
    SELECT @ksname = Substring(@ksname,Charindex(':',@ksname)+1,256)
    
    IF NOT EXISTS(SELECT * From dbo.KS Where Name = @ksname)
        SELECT @ksname = Name From dbo.KS Where Name like @ksname+'%'
END

SELECT @buildid = SubString(Max(BuildID),1,3) 
       From dbo.KS (NOLOCK)
       Where UPPER(Name) = UPPER(@ksname)



if (@override = 1)
	select @buildid = 'zzz'

SELECT  Distinct J.JobID, 
                 J.ParentJobID, 
                 O.Name, 
                 J.KSName, 
                 SubString(J.BuildID,1,3) As 'buildid', 
                 J.Status, 
                 Max(SubString(V.Version,1,3)) As 'Agentversion'
	FROM dbo.Job J, 
             dbo.Object O, 
             dbo.Version V 
	WHERE ((J.VersID = 1 and SubString(J.BuildID,1,1) <> '2') 
           Or (J.VersID = 2 and SubString(J.BuildID,1,3) < @buildid)
	   OR (J.VersID = 4 and SUBSTRING(J.BuildID,1,3) < @buildid))  
	and J.Status & 0x48000000=0 
	and J.ParentJobID = @parentjobid
        and CHARINDEX('Report',J.KSName)=0  
        and CHARINDEX('SAP',J.KSName)=0

        and J.MachineObjID = O.ObjID
        and UPPER(O.Name) = UPPER(V.MachineName)
        and V.Component <> 'Repository'
        Group by J.JobID,J.ParentJobID,O.Name,J.KSName, SubString(J.BuildID,1,3), J.Status
        Order by J.JobID      
IF (@@error <>0)
BEGIN
    RAISERROR('Up_FetchJobListByParent: Select From Job, Object and Version failed.',18,-1)
    Exec master..nqp_sp_error @pidx
    RETURN -1
END
Exec master..nqp_sp_done @pidx, @stime
Return 0



GO


