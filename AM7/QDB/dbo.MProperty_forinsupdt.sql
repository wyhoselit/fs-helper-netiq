IF OBJECT_ID ( 'dbo.MProperty_forinsupdt', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[MProperty_forinsupdt]
GO


CREATE TRIGGER [dbo].[MProperty_forinsupdt] ON dbo.MProperty
WITH ENCRYPTION
FOR INSERT,UPDATE
AS
BEGIN
Declare @synctime DateTime 
DECLARE @stime int, @pidx int
DECLARE @mt int
SET NOCOUNT ON
EXEC master..nqp_iutrig_try 'MPropertyEntityType', @pidx output, @stime output
EXEC master..nq_time @mt output


Select @synctime = GetUTCDate() 
UPDATE dbo.MProperty SET PropUName = UPPER(i.PropName),ModTime = @synctime
FROM
inserted as i INNER JOIN dbo.MProperty as d
ON i.PropID = d.PropID
EXEC master..nqp_iutrig_done @pidx, @stime
SET NOCOUNT OFF
END


GO


