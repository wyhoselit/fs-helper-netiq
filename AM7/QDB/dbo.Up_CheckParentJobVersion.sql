IF OBJECT_ID ( 'dbo.Up_CheckParentJobVersion', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[Up_CheckParentJobVersion]
GO


CREATE Procedure [dbo].[Up_CheckParentJobVersion]
	@jobid int,
	@updated int output
WITH ENCRYPTION
AS

Declare @pidx int, @stime int
Declare @rc int
Declare @buildid varchar(20)
Declare @ksname varchar(256)
EXEC master..nqp_sp_try 'Up_CheckParentJobVersion', @pidx output, @stime output


EXEC @rc = dbo.ifadmin
IF (@@error<>0)
BEGIN
    RAISERROR('Up_CheckParentJobVersion: ifadmin returns error',18,-1)
    EXEC master..nqp_sp_error @pidx
    RETURN -1
END
IF (@rc = 0)
BEGIN
    RAISERROR('Up_CheckParentJobVersion: non-admin user cannot perform job upgrade.',18,-1)
    EXEC master..nqp_sp_error @pidx
    RETURN -1
END

IF NOT EXISTS(SELECT * FROM dbo.Job WHERE JobID = @jobid and ParentJobID IS NULL)
BEGIN
      RAISERROR('Up_CheckParentJobVersion: Cannot find the parent jobid %d.',18,-1,@jobid)
      EXEC master..nqp_sp_error @pidx
      RETURN -1
END 

SELECT @ksname = KSName
       From dbo.Job (NOLOCK)
       Where JobID = @jobid

IF (Charindex(':',@ksname)>0) 
BEGIN
    SELECT @ksname = Substring(@ksname,Charindex(':',@ksname)+1,256)
END

SELECT @buildid = SubString(MAX(BuildID),1,3) 
       From dbo.KS (NOLOCK)
       WHERE UPPER(Name) = UPPER(@ksname)


IF EXISTS(SELECT * FROM dbo.Job WHERE JobID = @jobid And ParentJobID IS NULL
              And SubString(BuildID,1,3) = @buildid)
     SELECT @updated = 1
ELSE
     SELECT @updated = 0

EXEC master..nqp_sp_done @pidx, @stime

Return 0



GO


