IF OBJECT_ID ( 'dbo.MPropertyValueType_udttr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[MPropertyValueType_udttr]
GO


CREATE TRIGGER [dbo].[MPropertyValueType_udttr] ON dbo.MPropertyValueType
WITH ENCRYPTION
INSTEAD OF UPDATE
AS
BEGIN
DECLARE @stime int, @pidx int
DECLARE @mt int

SET NOCOUNT ON
EXEC master..nqp_iutrig_try 'MPropertyValueType', @pidx output, @stime output
EXEC master..nq_time @mt output

UPDATE dbo.MPropertyValueType SET PropValueName = i.PropValueName
FROM
inserted AS i INNER JOIN deleted AS d
ON i.PropValueType = d.PropValueType
INNER JOIN dbo.MPropertyValueType AS p
ON i.PropValueType = p.PropValueType

EXEC master..nqp_iutrig_done @pidx, @stime
SET NOCOUNT OFF
END


GO


