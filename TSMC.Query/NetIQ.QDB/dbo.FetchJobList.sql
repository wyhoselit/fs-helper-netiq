IF OBJECT_ID ( 'dbo.FetchJobList', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchJobList]
GO


CREATE PROCEDURE [dbo].[FetchJobList]
	@machinename varchar(128 ),
	@status int 
WITH ENCRYPTION
AS

DECLARE @mask int
DECLARE @stime int, @pidx int

SELECT @mask = 0xFF, @machinename=UPPER(@machinename)
exec master..nqp_sp_try 'FetchJobList', @pidx output, @stime output

IF ((NOT(@machinename IS NULL)) AND (NOT(@status IS NULL)))
BEGIN
  SELECT J.JobID,O.Name,J.MachineObjID,O.Status,J.Status
    FROM dbo.Job J WITH (NOLOCK,index=Job_MachineObjID_idx),dbo.Object O WITH (NOLOCK, index=Object_Name_idx)
    WHERE O.Name=@machinename AND O.ObjID=J.MachineObjID AND (J.Status&@mask = @status) AND (J.Status&0x08000000=0) AND (J.ParentJobID IS NOT NULL) AND O.Status&0x08000000=0
END
IF ((NOT(@machinename IS NULL)) AND (@status IS NULL))
BEGIN
  SELECT J.JobID,O.Name,J.MachineObjID,O.Status,J.Status
    FROM dbo.Job J WITH (NOLOCK, index=Job_MachineObjID_idx),dbo.Object O WITH (NOLOCK, index=Object_Name_idx)
    WHERE O.Name=@machinename AND O.ObjID=J.MachineObjID AND (J.Status&0x08000000=0) AND (J.ParentJobID IS NOT NULL) AND O.Status&0x08000000=0
END 
IF ((@machinename IS NULL) AND (NOT(@status IS NULL)))
BEGIN
  SELECT J.JobID,O.Name,J.MachineObjID,O.Status,J.Status
    FROM dbo.Job J WITH (NOLOCK, index=Job_MachineObjID_idx),dbo.Object O WITH (NOLOCK)
    WHERE O.ObjID=J.MachineObjID AND (J.Status&@mask = @status) AND (J.Status&0x08000000=0) AND (J.ParentJobID IS NOT NULL) AND O.Status&0x08000000=0
END
IF ((@machinename IS NULL) AND (@status IS NULL))
BEGIN
  SELECT J.JobID,O.Name,J.MachineObjID,O.Status,J.Status
    FROM dbo.Job J WITH (NOLOCK, index=Job_MachineObjID_idx),dbo.Object O WITH (NOLOCK)
    WHERE O.ObjID=J.MachineObjID AND (J.Status&0x08000000=0) AND 
	  (J.ParentJobID IS NOT NULL) AND O.Status&0x08000000=0
END

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


