IF OBJECT_ID ( 'dbo.MCVersLang_iutr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[MCVersLang_iutr]
GO


CREATE TRIGGER [dbo].[MCVersLang_iutr] ON dbo.MCVersLang
WITH ENCRYPTION
FOR INSERT,UPDATE 
AS
IF (@@ROWCOUNT=0) RETURN
DECLARE @mt int
EXEC master..nq_time @mt output
UPDATE dbo.MCVersLang
  SET ModificationTime=@mt
  FROM dbo.MCVersLang A, inserted B
  WHERE A.MCMachineObjID=B.MCMachineObjID 
UPDATE dbo.Object
  SET ModificationTime=@mt
  FROM dbo.Object A, inserted B
  WHERE A.ObjID=B.MCMachineObjID 
UPDATE dbo.modtime
  SET ins_upt=CASE WHEN @mt>ins_upt THEN @mt ELSE ins_upt END
  WHERE tabid=15 
  OR tabid=3 


GO


