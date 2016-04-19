IF OBJECT_ID ( 'dbo.FetchJobObject', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchJobObject]
GO


CREATE PROCEDURE [dbo].[FetchJobObject]
 @jobid int,
 @bfullpath int 
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @rcnt int, @fullpath varchar(255), @objid int, @rc int
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'FetchJobObject', @pidx output, @stime output

IF NOT EXISTS (SELECT JobID FROM dbo.Job (NOLOCK) WHERE JobID=@jobid AND Status&0x08000000=0)
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR('FetchJobObject: invalid jobid %d',18,-1,@jobid)
  RETURN
END

IF (@bfullpath = 1)
   SELECT E.TargetObjID, dbo.fnGetObjFullPath (E.TargetObjID, DEFAULT), T.Name
		FROM dbo.JobObject E (NOLOCK),
			 dbo.Object O (NOLOCK),
			 dbo.ObjectType T (NOLOCK)
	  WHERE E.JobID = @jobid
		AND E.TargetObjID = O.ObjID
		AND O.TypeID = T.TypeID
		AND E.Status & 0x08000000=0
		AND O.Status & 0x08000000=0
ELSE
 SELECT E.TargetObjID, O.Name, T.Name 
	FROM dbo.JobObject E (NOLOCK),
		 dbo.Object O (NOLOCK),
		 dbo.ObjectType T (NOLOCK)
  WHERE E.JobID = @jobid
	AND E.TargetObjID = O.ObjID
	AND O.TypeID = T.TypeID
	AND E.Status & 0x08000000=0
	AND O.Status & 0x08000000=0
exec master..nqp_sp_done @pidx, @stime
RETURN 0



GO


