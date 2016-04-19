IF OBJECT_ID ( 'dbo.ViewHierarchy_itr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[ViewHierarchy_itr]
GO


CREATE TRIGGER [dbo].[ViewHierarchy_itr] ON dbo.ViewHierarchy
WITH ENCRYPTION
FOR INSERT
AS
IF (@@ROWCOUNT=0) RETURN
DECLARE @mt int
EXEC master..nq_time @mt output
UPDATE dbo.modtime
  SET ins_upt=CASE WHEN @mt>ins_upt THEN @mt ELSE ins_upt END
  WHERE tabid=16 


GO


