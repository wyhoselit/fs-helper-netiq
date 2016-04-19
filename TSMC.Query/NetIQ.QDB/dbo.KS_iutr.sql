IF OBJECT_ID ( 'dbo.KS_iutr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[KS_iutr]
GO


CREATE TRIGGER [dbo].[KS_iutr] ON dbo.KS
WITH ENCRYPTION
FOR INSERT, UPDATE
AS
IF (@@ROWCOUNT=0) RETURN
DECLARE @mt int, @vksid int, @pvksid int
DECLARE @stime int, @pidx int
exec master..nqp_iutrig_try 'KS', @pidx output, @stime output
EXEC master..nq_time @mt output
UPDATE dbo.KS
 SET ModificationTime = @mt
  FROM dbo.KS K, inserted I
   WHERE K.KSID = I.KSID
UPDATE dbo.VirtualKS
 SET ModificationTime = @mt
  FROM dbo.VirtualKS V, inserted I
   WHERE I.VirtualKSID = V.VirtualKSID
UPDATE V2
 SET ModificationTime = @mt
  FROM dbo.VirtualKS V, inserted I, dbo.VirtualKS V2
   WHERE I.VirtualKSID = V.VirtualKSID
   AND V.ParentVKSID = V2.VirtualKSID


DECLARE @KSID INT
DECLARE @CHECKSUM INT
DECLARE csKSID CURSOR FOR
SELECT KSID FROM inserted

OPEN csKSID
FETCH NEXT FROM csKSID INTO @KSID
WHILE @@FETCH_STATUS = 0
BEGIN
   EXEC dbo.UpdateKSChkSum @KSID, @CHECKSUM OUTPUT
   FETCH NEXT FROM csKSID INTO @KSID
END
CLOSE csKSID
DEALLOCATE csKSID

exec master..nqp_iutrig_done @pidx, @stime


GO


