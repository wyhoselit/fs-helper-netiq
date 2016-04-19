IF OBJECT_ID ( 'dbo.DataHeader_dtr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[DataHeader_dtr]
GO


CREATE TRIGGER dbo.[DataHeader_dtr] ON [dbo].[DataHeader] 
WITH ENCRYPTION 
FOR DELETE 
AS
IF (@@ROWCOUNT=0) RETURN
SET NOCOUNT ON
DECLARE @dataid int, @mt int
DECLARE @stime int, @pidx int
exec master..nqp_dtrig_try 'DataHeader', @pidx output, @stime output
EXEC master..nq_time @mt output
UPDATE dbo.modtime
  SET del=CASE WHEN @mt>del THEN @mt ELSE del END
  WHERE tabid=4  
INSERT dbo.DataHeaderDeleted (DataID, JobID, MCMachineObjID, StreamID, StreamName, ModificationTime)
 SELECT DataID, JobID, MCMachineObjID, StreamID, StreamName, @mt
  FROM deleted 
  WHERE DataID NOT IN (SELECT distinct DataID From dbo.DataHeaderDeleted)
exec master..nqp_dtrig_done @pidx, @stime


GO


