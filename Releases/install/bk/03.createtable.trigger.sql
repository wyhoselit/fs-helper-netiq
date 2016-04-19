
create procedure checktables(
	@y  varchar(4) = null
)
as

begin

	declare @dy varchar(50);
	declare @dhy varchar(50);
	declare @gky varchar(50);
	declare @gsy varchar(50);
	declare @ksy varchar(50);

if @y  is null
	return 0
else
	begin
		select @dy = 'Data_'+@y;
		select @dhy = 'DataHeader_'+@y;
		select @gky = 'group_kpi_'+@y;
		select @gsy = 'group_setting_'+@y;
		select @ksy = 'kpi_setting_'+@y;
	End

	if not exists(select * from sysobjects where type = 'U' and name = @dy)
	BEGIN
		exec('select * into '+@dy + ' from data where datepart(yy,time) = '''+@y+'''')
		exec(' CREATE NONCLUSTERED INDEX [IX_Data] ON '+ @dy
		+'(
			[DataID] ASC,
			[Time] ASC
		) ON [PRIMARY]')
	END

	if not exists(select * from sysobjects where type = 'U' and name = @dhy)
	BEGIN
		exec('select * into '+@dhy + ' from dataHeader')
		exec(' CREATE NONCLUSTERED INDEX [IX_DataHeader] ON '+ @dhy
		+'(
		[DataID] ASC,
		[Legend] ASC,
		[KPName] ASC
		) ON [PRIMARY]')
	END
	if not exists(select * from sysobjects where type = 'U' and name = @gky)
	BEGIN
		exec('select * into '+@gky + ' from group_kpi')
		exec(' CREATE NONCLUSTERED INDEX [IX_group_kpi] ON '+ @gky
		+'(
		[group_id] ASC,
		[kpi_id] ASC
		) ON [PRIMARY]')
	END
	if not exists(select * from sysobjects where type = 'U' and name = @gsy)
	BEGIN
		exec('select * into '+@gsy + ' from group_setting ')
		exec(' CREATE NONCLUSTERED INDEX [IX_group_setting] ON '+ @gsy
		+'(
			[group_id] ASC,
			[group_name] ASC,
			[group_view] ASC
		) ON [PRIMARY]')
	END
	if not exists(select * from sysobjects where type = 'U' and name = @ksy)
	BEGIN
		exec('select * into '+@ksy + ' from kpi_setting')
		exec(' CREATE NONCLUSTERED INDEX [IX_Kpi_setting] ON '+ @ksy
		+'
		(
			[kpi_id] ASC,
			[kpi_name] ASC,
			[kpi_title] ASC
		)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]')
	END

return (select count(*) as tables from sysobjects where type = 'U' and name IN (@dy,@dhy,@gky,@gsy,@ksy) )

End
