IF OBJECT_ID ( 'dbo.machineinfo_iutr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[machineinfo_iutr]
GO


CREATE TRIGGER [dbo].[machineinfo_iutr] ON dbo.machineinfo 
WITH ENCRYPTION
FOR INSERT,UPDATE 
AS
IF (@@ROWCOUNT=0) RETURN
DECLARE @mt int, @dataid int
EXEC master..nq_time @mt output
UPDATE dbo.machineinfo
  SET modificationtime=@mt
  FROM inserted A, dbo.machineinfo B
  WHERE  B.objid = A.objid
UPDATE dbo.modtime
  SET ins_upt=CASE WHEN @mt>ins_upt THEN @mt ELSE ins_upt END
  WHERE tabid=13 


GO


