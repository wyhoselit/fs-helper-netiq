IF OBJECT_ID ( 'dbo.Event_iutr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[Event_iutr]
GO


CREATE TRIGGER [dbo].[Event_iutr] ON dbo.Event
WITH ENCRYPTION
FOR INSERT, UPDATE
AS
IF (@@ROWCOUNT=0) RETURN

IF UPDATE(QDW_Flag) AND NOT UPDATE(Status) RETURN
DECLARE @mt int, @eventid int, @machineobjid int, @objid int
DECLARE @stime int, @pidx int
exec master..nqp_iutrig_try 'Event', @pidx output, @stime output
EXEC master..nq_time @mt output


UPDATE dbo.Event
  SET ModificationTime=@mt 
  FROM dbo.Event E, inserted
  WHERE inserted.ParentEventID IS NOT NULL AND E.EventID = inserted.ParentEventID

UPDATE dbo.modtime
  SET ins_upt=CASE WHEN @mt>ins_upt THEN @mt ELSE ins_upt END
  WHERE tabid=2  

UPDATE dbo.Event
  SET QDW_Flag = NULL
  FROM inserted A, dbo.Event B WITH (INDEX = 1)
  WHERE B.EventID = A.EventID
   AND B.QDW_Flag IS NOT NULL
exec master..nqp_iutrig_done @pidx, @stime


GO


