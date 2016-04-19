IF OBJECT_ID ( 'dbo.ViewHierarchy_utr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[ViewHierarchy_utr]
GO


CREATE TRIGGER [dbo].[ViewHierarchy_utr] ON dbo.ViewHierarchy 
WITH ENCRYPTION
FOR UPDATE
AS
IF (@@ROWCOUNT=0) RETURN
DECLARE @mt int
EXEC master..nq_time @mt output

IF NOT UPDATE (QDW_Flag)
	UPDATE dbo.ViewHierarchy
	 SET QDW_Flag = NULL
	  FROM dbo.ViewHierarchy A, inserted B
	   WHERE A.ViewID = B.ViewID
	   AND A.ObjID = B.ObjID
IF UPDATE (Status)
BEGIN
	UPDATE dbo.modtime
	 SET del=CASE WHEN @mt>del THEN @mt ELSE del END
	  WHERE tabid=16 
END


GO


