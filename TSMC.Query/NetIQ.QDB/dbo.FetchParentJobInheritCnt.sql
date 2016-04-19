IF OBJECT_ID ( 'dbo.FetchParentJobInheritCnt', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchParentJobInheritCnt]
GO


CREATE PROCEDURE [dbo].[FetchParentJobInheritCnt]
	@vksid int,
	@objectgroupid int
WITH ENCRYPTION
AS
DECLARE @counter int, @ksbagname varchar(256), @vjobid int
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'FetchParentJobInheritCnt', @pidx output, @stime output

SELECT @ksbagname = Name FROM dbo.VirtualKS WHERE VirtualKSID = @vksid

SET ROWCOUNT 1
SELECT @vjobid = VirtualJobID 
 FROM dbo.VirtualJob 
  WHERE ObjectGroupID = @objectgroupid 
  AND Name = @ksbagname 
   ORDER BY VirtualJobID DESC
SET ROWCOUNT 0
IF (@vjobid IS NULL)
BEGIN
	exec master..nqp_sp_done @pidx, @stime
	RETURN 0
END

SELECT 	@counter = COUNT(DISTINCT JobID)
 FROM 	dbo.Job
  WHERE	ParentJobID IS NULL
  AND	VirtualJobID = @vjobid
  AND	Status & 0x08000000 <> 0x08000000 

exec master..nqp_sp_done @pidx, @stime
RETURN @counter


GO


