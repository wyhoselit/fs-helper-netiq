IF OBJECT_ID ( 'dbo.CreateParentJobScript', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateParentJobScript]
GO


CREATE PROCEDURE [dbo].[CreateParentJobScript]
	@jobid int,
    @versid int, 
	@langid int  
WITH ENCRYPTION
AS
DECLARE @rc int, @srcpointer int, @newtxtpt int, @pidx int, @stime int, @ksname varchar (256)

EXEC master..nqp_sp_try 'CreateParentJobScript', @pidx output, @stime output

SELECT @srcpointer=KSScriptXMLPt 
  FROM dbo.KSScript K (NOLOCK), dbo.Job J (NOLOCK)
 WHERE J.KSName = K.Name 
   AND J.VersID = K.VersID
   AND J.LangID = K.LangID 
   AND K.VersID = @versid 
   AND K.LangID = @langid 
   AND J.JobID = @jobid
IF (@@ROWCOUNT <> 1)
BEGIN 
  EXEC master..nqp_sp_error @pidx
  RAISERROR('CreateParentJobScript: failed to get script text ptr for jobid %d',18,-1, @jobid) 
  RETURN -1 
END

EXEC @rc = dbo.CopyTextPt @srcpointer, @newtxtpt output
IF (@rc <> 0)
BEGIN
  EXEC master..nqp_sp_error @pidx
  RAISERROR('CreateParentJobScript: CopyTextPt failed, jobid %d',18,-1, @jobid) 
  RETURN -1
END

INSERT dbo.ParentJobScript(JobID,VersID,LangID,JobScriptXMLPt) 
  VALUES (@jobid,@versid,@langid,@newtxtpt)
IF (@@ERROR <> 0)
BEGIN 
  EXEC master..nqp_sp_error @pidx
  RAISERROR('CreateParentJobScript: failed to create a parent job script for jobid %d',18,-1, @jobid) 
  RETURN -1 
END

EXEC master..nqp_sp_done @pidx, @stime
RETURN 0


GO


