CREATE trigger [updategroupsetting] on group_setting
after insert
as

declare @y varchar(4)
declare @t varchar(20)

select @y = datepart(yy,getdate())
exec checktables @y
select @t = 'group_setting_'+@y

set nocount on;

exec('insert into '+@t+' (group_id,group_name,group_view,group_label_color,group_target)
select group_id,group_name,group_view,group_label_color,group_target from inserted')

