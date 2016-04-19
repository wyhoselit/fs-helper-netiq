IF OBJECT_ID ( 'dbo.Object_utr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[Object_utr]
GO


CREATE TRIGGER [dbo].[Object_utr] ON dbo.Object
WITH ENCRYPTION
FOR UPDATE
AS
IF (@@ROWCOUNT=0) RETURN
DECLARE @mt int, @stime int, @pidx int
EXEC master..nqp_iutrig_try 'Object', @pidx output, @stime output
EXEC master..nq_time @mt output


UPDATE dbo.Object 
  SET dbo.Object.ModificationTime = @mt
  FROM dbo.Object O WITH (index=1), inserted
  WHERE O.ObjID = inserted.ObjID 



IF ((SELECT COUNT(*) FROM inserted)=1)
  IF ((SELECT TypeID FROM inserted)=2) OR ((SELECT TypeID FROM inserted)=16)
    IF UPDATE(Status)  
      IF ((SELECT Status&0x40 FROM inserted)^(SELECT Status&0x40 FROM deleted) <> 0)
      BEGIN
	DECLARE @objid int
	SELECT @objid = ObjID FROM inserted
	UPDATE dbo.Object
		SET ModificationTime=@mt
		WHERE ObjID IN (
			SELECT ObjID
			FROM dbo.ViewHierarchy (NOLOCK)
			WHERE ViewID=0
			AND ParentObjID=@objid
			AND Status&0x08000000=0
			)
        GOTO DO_INS_UPT
      END


IF EXISTS (SELECT inserted.ObjID FROM inserted,deleted WHERE inserted.ObjID=deleted.ObjID AND (inserted.Status^deleted.Status)&0x08000000=0x08000000)
BEGIN
  UPDATE dbo.modtime
   SET del=CASE WHEN @mt>del THEN @mt ELSE del END
    WHERE tabid=3 


END
DO_INS_UPT:
UPDATE dbo.modtime
 SET ins_upt=CASE WHEN @mt>ins_upt THEN @mt ELSE ins_upt END
  WHERE tabid=3 
EXEC master..nqp_iutrig_done @pidx, @stime


GO


