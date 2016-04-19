IF OBJECT_ID ( 'dbo.FetchParentJobInherit', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchParentJobInherit]
GO


CREATE PROCEDURE [dbo].[FetchParentJobInherit]
	@vksid int, @objectgroupid int
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @counter int, @ksbagname varchar(256), @vjobid int
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'FetchParentJobInherit', @pidx output, @stime output

SELECT @ksbagname = Name FROM dbo.VirtualKS WHERE VirtualKSID = @vksid
SET ROWCOUNT 1
SELECT @vjobid = VirtualJobID 
 FROM dbo.VirtualJob 
  WHERE ObjectGroupID = @objectgroupid 
  AND Name = @ksbagname 
   ORDER BY VirtualJobID DESC
SET ROWCOUNT 0
SELECT 	DISTINCT JobID
 FROM 	dbo.Job
  WHERE	ParentJobID IS NULL
  AND	VirtualJobID = @vjobid
  AND	Status & 0x08000000 <> 0x08000000
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


