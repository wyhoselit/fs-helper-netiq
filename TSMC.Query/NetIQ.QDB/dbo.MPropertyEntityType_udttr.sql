IF OBJECT_ID ( 'dbo.MPropertyEntityType_udttr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[MPropertyEntityType_udttr]
GO




CREATE TRIGGER [dbo].[MPropertyEntityType_udttr] ON dbo.MPropertyEntityType
WITH ENCRYPTION
INSTEAD OF UPDATE
AS
BEGIN
DECLARE @stime int, @pidx int
DECLARE @mt int

SET NOCOUNT ON
EXEC master..nqp_iutrig_try 'MPropertyEntityType', @pidx output, @stime output
EXEC master..nq_time @mt output

UPDATE dbo.MPropertyEntityType SET PropEntityName = i.PropEntityName
FROM
inserted AS i INNER JOIN deleted AS d
ON i.PropEntityType = d.PropEntityType
INNER JOIN dbo.MPropertyEntityType AS p
ON i.PropEntityType = p.PropEntityType
EXEC master..nqp_iutrig_done @pidx, @stime
SET NOCOUNT OFF
END


GO


