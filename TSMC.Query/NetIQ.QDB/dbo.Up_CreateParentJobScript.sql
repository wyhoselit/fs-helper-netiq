IF OBJECT_ID ( 'dbo.Up_CreateParentJobScript', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[Up_CreateParentJobScript]
GO


CREATE Procedure [dbo].[Up_CreateParentJobScript]
     @jobid int,
     @ksname varchar(256),
     @versid int,
     @langid int
WITH ENCRYPTION
As
Declare @rc int
Declare @pidx int, @stime int
Declare @srcpointer int
Declare @newtxtpt int

Exec master..nqp_sp_try 'Up_CreateParentJobScript', @pidx output, @stime output


EXEC @rc = dbo.ifadmin
IF (@@error <> 0)
BEGIN
  	RAISERROR('Up_CreateParentJobScript: ifadmin returns error',18,-1)
	Exec master..nqp_sp_error @pidx
	RETURN -1
END
IF (@rc = 0)
BEGIN
	  RAISERROR('Up_CreateParentJobScript: non-admin user cannot perform job upgrade.',18,-1)
	  Exec master..nqp_sp_error @pidx
	  RETURN -1
END

BEGIN TRANSACTION Up_CreateParentJobScript
SAVE TRANSACTION Up_CreateParentJobScript

Select @srcpointer=KSScriptXMLPt 
  FROM dbo.KSScript 
  WHERE Name = @ksname  
   AND VersID = @versid 
   AND LangID = @langid 
   AND KSID = (Select Max(KSID) 
               From dbo.KSScript 
               Where Name = @ksname  
   		AND VersID = @versid 
   		AND LangID = @langid) 
IF (@@ROWCOUNT <> 1)
BEGIN 
  ROLLBACK TRANSACTION Up_CreateParentJobScript
  COMMIT TRANSACTION Up_CreateParentJobScript
  EXEC master..nqp_sp_error @pidx
  RAISERROR('Up_CreateParentJobScript: failed to get script text ptr for jobid %d',18,-1, @jobid) 
  RETURN -1 
END

EXEC @rc = dbo.CopyTextPt @srcpointer, @newtxtpt output

IF (@@error <> 0 Or @rc <> 0 Or @rc IS NULL)
BEGIN
  ROLLBACK TRANSACTION Up_CreateParentJobScript
  COMMIT TRANSACTION Up_CreateParentJobScript
  EXEC master..nqp_sp_error @pidx
  RAISERROR('Up_CreateParentJobScript: CopyTextPt failed, jobid %d',18,-1, @jobid) 
  RETURN -1
END

INSERT dbo.ParentJobScript(JobID,VersID,LangID,JobScriptXMLPt) 
  VALUES (@jobid,@versid,@langid,@newtxtpt)

IF (@@ERROR <> 0)
BEGIN 
  ROLLBACK TRANSACTION Up_CreateParentJobScript
  COMMIT TRANSACTION Up_CreateParentJobScript
  EXEC master..nqp_sp_error @pidx
  RAISERROR('Up_CreateParentJobScript: failed to create a parent job script for jobid %d',18,-1, @jobid) 
  RETURN -1 
END

COMMIT TRANSACTION Up_CreateParentJobScript
exec master..nqp_sp_done @pidx, @stime
Return 0


GO


