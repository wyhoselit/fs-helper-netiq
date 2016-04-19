IF OBJECT_ID ( 'dbo.MPropertyLastSync_forinsudttr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[MPropertyLastSync_forinsudttr]
GO


CREATE TRIGGER dbo.MPropertyLastSync_forinsudttr ON dbo.MPropertyLastSync
WITH ENCRYPTION
for insert,update
as
begin
DECLARE @stime int, @pidx int
DECLARE @mt int
declare @synctime datetime
set nocount on
EXEC master..nqp_iutrig_try 'MPropertyValueType', @pidx output, @stime output
EXEC master..nq_time @mt output
select @synctime = getutcdate()
update MPropertyLastSync set ModTime = @synctime from inserted as i inner join dbo.MPropertyLastSync as d
on i.TableName = d.TableName
EXEC master..nqp_iutrig_done @pidx, @stime
end


GO


