CREATE trigger [updatedataheader] on dataheader
after insert
as

declare @y varchar(4)
declare @t varchar(20)

select @y = datepart(yy,getdate())
exec checktables @y
select @t = 'dataheader_'+@y

set nocount on;

exec('insert into '+@t+' (DataID,Legend,MachineName,KPName,HiddenLegend,StreamName,LastVal)
select DataID,Legend,MachineName,KPName,HiddenLegend,StreamName,LastVal from inserted')

