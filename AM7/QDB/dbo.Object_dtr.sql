IF OBJECT_ID ( 'dbo.Object_dtr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[Object_dtr]
GO


CREATE TRIGGER [dbo].[Object_dtr] ON dbo.Object 
WITH ENCRYPTION
FOR DELETE 
AS
IF (@@ROWCOUNT=0) RETURN
DECLARE @mt int, @stime int, @pidx int
exec master..nqp_dtrig_try 'Object', @pidx output, @stime output
EXEC master..nq_time @mt output


UPDATE dbo.modtime
  SET del=CASE WHEN @mt>del THEN @mt ELSE del END
  WHERE tabid=3 


IF EXISTS (SELECT A.* FROM dbo.MonitoringPolicy A, deleted B WHERE A.ObjID = B.ObjID)
BEGIN
	DECLARE @objid int, @vksid int
	DECLARE delete_cursor CURSOR FOR 
		SELECT DISTINCT A.ObjID, A.VirtualKSID FROM dbo.MonitoringPolicy A, deleted B WHERE A.ObjID = B.ObjID
	OPEN delete_cursor
	FETCH NEXT FROM delete_cursor into @objid, @vksid 
	WHILE (@@FETCH_STATUS = 0)
	BEGIN
		EXEC dbo.DeleteMonitoringPolicy @objid, @vksid
		FETCH NEXT FROM delete_cursor into @objid, @vksid 
	END
	DEALLOCATE delete_cursor
END

exec master..nqp_dtrig_done @pidx, @stime


GO


