alter table [group_setting] add [group_unit] [varchar](50) NOT NULL DEFAULT ('%')
GO
alter table [group_setting] add 	[group_weight] [int] NOT NULL CONSTRAINT [DF_group_setting_group_weight]  DEFAULT ((1))
GO
alter table [kpi_setting] add [kpi_unit] [varchar](10) NOT NULL DEFAULT ('%')
GO

/****** Object:  StoredProcedure [dbo].[checktables]    Script Date: 04/16/2008 09:07:59 ******/
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[checktables]') AND type in (N'P', N'PC'))
DROP PROCEDURE [dbo].[checktables]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE procedure [dbo].[checktables](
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
GO
/*** update this year table ***/
declare @thisyear int
select @thisyear = datepart(yy,getdate())
exec ('checktables '+ @thisyear)
GO

/****** Object:  Trigger [dbo].[insertedd]    Script Date: 04/16/2008 08:58:15 ******/
IF  EXISTS (SELECT * FROM sys.triggers WHERE object_id = OBJECT_ID(N'[dbo].[insertedd]'))
DROP TRIGGER [dbo].[insertedd]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE trigger [dbo].[insertedd] on [dbo].[Data]
after insert
as
declare @pastyear varchar(10)
declare @y varchar(4);
declare @t varchar(20);
declare @id int;
declare @time datetime;

/*SQL Server 2005 does not allow for text, ntext, or image column 
references in the inserted and deleted tables for AFTER triggers. */
DECLARE d_cursor CURSOR FOR
select dataid,time from inserted

OPEN d_cursor

FETCH NEXT FROM d_cursor
INTO @id,@time

WHILE @@FETCH_STATUS = 0

BEGIN
select @y = datepart(yy,@time)
exec checktables @y
select @t = 'data_'+@y

exec(
'if not exists(select * from '+@t+' where dataid='+@id+' and time ='''+@time+''')'+
'insert into '+@t+' (DataID,Value,Total,Time)
select DataID,Value,Total,Time from data where dataID = '+@id + ' and time ='''+@time+'''' 
)
-- Get the next author.

FETCH NEXT FROM d_cursor
INTO @id,@time

End
CLOSE d_cursor
DEALLOCATE d_cursor

select @pastyear = cast(datepart(yy,(SELECT DATEADD(m,-13,getdate()))) as varchar(4))+'/' + cast(datepart(mm,(SELECT DATEADD(m,-13,getdate()))) as varchar(2)) + '/' +'1'
delete from data where time < @pastyear
GO

/****** Object:  Trigger [dbo].[updatedd]    Script Date: 04/16/2008 09:00:58 ******/
IF  EXISTS (SELECT * FROM sys.triggers WHERE object_id = OBJECT_ID(N'[dbo].[updatedd]'))
DROP TRIGGER [dbo].[updatedd]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE trigger [dbo].[updatedd] on [dbo].[Data]
after update
as

declare @y varchar(4)
declare @t varchar(20)
declare @id int;
declare @time datetime;
declare @nid int;
declare @nvalue float;
declare @ntotal float;
declare @ntime datetime;

select @y = datepart(yy,(select time from inserted))
exec checktables @y
select @t = 'data_'+@y
select @id = (select dataid from deleted)
select @time = (select time from deleted)

select @nid = (select dataid from inserted)
select @ntime = (select time from inserted)
select @nvalue = (select value from inserted)
select @ntotal = (select total from inserted)

set nocount on;
exec('update t set
t.DataID = '+@nid+',
t.Value = '+@nvalue+',
t.Total = '+@ntotal+',
t.Time = '''+@ntime+'''
from ' +@t +' t 
where (t.dataID = ' + @id +
' and t.time='''+@time+''')' )
GO

/****** Object:  Trigger [dbo].[deleteddhsetting]    Script Date: 04/16/2008 09:01:45 ******/
IF  EXISTS (SELECT * FROM sys.triggers WHERE object_id = OBJECT_ID(N'[dbo].[deleteddhsetting]'))
DROP TRIGGER [dbo].[deleteddhsetting]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
create trigger [dbo].[deleteddhsetting] on [dbo].[DataHeader]
after delete
as

declare @y varchar(4)
declare @t varchar(20)
declare @id int;

select @y = datepart(yy,getdate())
exec checktables @y
select @t = 'dataHeader_'+@y
/*SQL Server 2005 does not allow for text, ntext, or image column 
references in the inserted and deleted tables for AFTER triggers. */
select @id = (select dataID from Deleted)
set nocount on;
exec('delete  '+@t+' where dataID = '+@id)
GO

/****** Object:  Trigger [dbo].[inserteddhsetting]    Script Date: 04/16/2008 09:02:13 ******/
IF  EXISTS (SELECT * FROM sys.triggers WHERE object_id = OBJECT_ID(N'[dbo].[inserteddhsetting]'))
DROP TRIGGER [dbo].[inserteddhsetting]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE trigger [dbo].[inserteddhsetting] on [dbo].[DataHeader]
after insert
as

declare @y varchar(4)
declare @t varchar(20)
declare @id int;

select @y = datepart(yy,getdate())
exec checktables @y
select @t = 'dataHeader_'+@y
/*SQL Server 2005 does not allow for text, ntext, or image column 
references in the inserted and deleted tables for AFTER triggers. */
select @id = (select dataID from inserted)
print(@t);

set nocount on;
--SET IDENTITY_INSERT '+@t+' ON;
-- +'SET IDENTITY_INSERT '+@t+' OFF;'
exec(' insert into '+@t+' (DataID,Legend,MachineName,KPName,HiddenLegend,StreamName,LastVal)
select DataID,Legend,MachineName,KPName,HiddenLegend,StreamName,LastVal from dataHeader where dataID = '+@id 
)
GO
/****** Object:  Trigger [dbo].[updatedhsetting]    Script Date: 04/16/2008 09:02:39 ******/
IF  EXISTS (SELECT * FROM sys.triggers WHERE object_id = OBJECT_ID(N'[dbo].[updatedhsetting]'))
DROP TRIGGER [dbo].[updatedhsetting]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE trigger [dbo].[updatedhsetting] on [dbo].[DataHeader]
after update
as

declare @y varchar(4)
declare @t varchar(20)
declare @id int;
select @y = datepart(yy,getdate())
exec checktables @y
select @t = 'dataHeader_'+@y
select @id = (select dataid from inserted)
set nocount on;

exec('update t set
t.Legend = o.Legend,
t.MachineName = o.MachineName,
t.KPName = o.KPName,
t.HiddenLegend = o.HiddenLegend,
t.StreamName = o.StreamName,
t.LastVal = o.LastVal
from ' +@t +' t
inner join dataHeader o
on o.dataID = t.dataID
and o.dataID ='+@id )
GO
/****** Object:  Trigger [dbo].[deletedgk]    Script Date: 04/16/2008 09:03:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE trigger [dbo].[deletedgk] on [dbo].[group_kpi]
after delete
as

set nocount on;
declare @y varchar(4);
declare @t varchar(20);
declare @gid int;
declare @kid int;
declare @w float;
declare @time datetime;

select @y = datepart(yy,getdate())
exec checktables @y

select @t = 'group_kpi_'+@y
/*SQL Server 2005 does not allow for text, ntext, or image column 
references in the inserted and deleted tables for AFTER triggers. */

DECLARE gk_cursor CURSOR FOR
select group_id,kpi_id,weighting from deleted

OPEN gk_cursor

FETCH NEXT FROM gk_cursor
INTO @gid, @kid, @w

WHILE @@FETCH_STATUS = 0

BEGIN
exec(
'delete '+@t+'  where group_id='+@gid+' and kpi_id='+@kid+' and weighting='+@w
)
    -- Get the next author.

FETCH NEXT FROM gk_cursor
INTO @gid, @kid, @w

End
CLOSE gk_cursor
DEALLOCATE gk_cursor
GO
/****** Object:  Trigger [dbo].[insertedgk]    Script Date: 04/16/2008 09:03:54 ******/
IF  EXISTS (SELECT * FROM sys.triggers WHERE object_id = OBJECT_ID(N'[dbo].[insertedgk]'))
DROP TRIGGER [dbo].[insertedgk]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE trigger [dbo].[insertedgk] on [dbo].[group_kpi]
after insert
as

set nocount on;
declare @y varchar(4);
declare @t varchar(20);
declare @gid int;
declare @kid int;
declare @w float;
declare @time datetime;

select @y = datepart(yy,getdate())
exec checktables @y

select @t = 'group_kpi_'+@y
/*SQL Server 2005 does not allow for text, ntext, or image column 
references in the inserted and deleted tables for AFTER triggers. */

DECLARE gk_cursor CURSOR FOR
select group_id,kpi_id,weighting from inserted

OPEN gk_cursor

FETCH NEXT FROM gk_cursor
INTO @gid, @kid, @w

WHILE @@FETCH_STATUS = 0

BEGIN
exec(
'if not exists(select * from '+@t+' where group_id='+@gid+' and kpi_id='+@kid+' and weighting='+@w+')'
+'insert into '+@t+' (group_id,kpi_id,weighting)
values ('+@gid+','+@kid+','+@w+')' 
)
    -- Get the next author.

FETCH NEXT FROM gk_cursor
INTO @gid, @kid, @w

End
CLOSE gk_cursor
DEALLOCATE gk_cursor
GO

/****** Object:  Trigger [dbo].[updatedgk]    Script Date: 04/16/2008 09:04:25 ******/
IF  EXISTS (SELECT * FROM sys.triggers WHERE object_id = OBJECT_ID(N'[dbo].[updatedgk]'))
DROP TRIGGER [dbo].[updatedgk]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE trigger [dbo].[updatedgk] on [dbo].[group_kpi]
after update
as
set nocount on;
declare @y varchar(4);
declare @t varchar(20);
declare @gid int;
declare @kid int;
declare @w float;
declare @ngid int;
declare @nkid int;
declare @nw float;

select @y = datepart(yy,getdate())
exec checktables @y

select @t = 'group_kpi_'+@y
/*SQL Server 2005 does not allow for text, ntext, or image column 
references in the inserted and deleted tables for AFTER triggers. */

if exists (select * from deleted)
BEGIN
select  @gid = (select top 1 group_id from deleted )
exec('delete '+@t+' where group_id = '+@gid);
exec('insert into '+@t+' (group_id,kpi_id,weighting)'
	+' select group_id,kpi_id,weighting from group_kpi where group_id = '+@gid )
END 

if exists (select * from inserted)
BEGIN
select @gid = (select top 1 group_id from inserted)
exec('delete '+@t+' where group_id = '+@gid);
exec('insert into '+@t+' (group_id,kpi_id,weighting)'
	+' select group_id,kpi_id,weighting from group_kpi where group_id = '+@gid )
END
GO

/****** Object:  Trigger [dbo].[deletedgsetting]    Script Date: 04/16/2008 09:05:03 ******/
IF  EXISTS (SELECT * FROM sys.triggers WHERE object_id = OBJECT_ID(N'[dbo].[deletedgsetting]'))
DROP TRIGGER [dbo].[deletedgsetting]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
create trigger [dbo].[deletedgsetting] on [dbo].[group_setting]
after delete
as

declare @y varchar(4)
declare @t varchar(20)
declare @id int;

select @y = datepart(yy,getdate())
exec checktables @y
select @t = 'group_setting_'+@y
/*SQL Server 2005 does not allow for text, ntext, or image column 
references in the inserted and deleted tables for AFTER triggers. */
select @id = (select group_id from Deleted)
set nocount on;
exec('delete  '+@t+' where group_id = '+@id)
GO
/****** Object:  Trigger [dbo].[insertedgsetting]    Script Date: 04/16/2008 09:05:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE trigger [dbo].[insertedgsetting] on [dbo].[group_setting]
after insert
as

declare @y varchar(4)
declare @t varchar(20)
declare @id int;

select @y = datepart(yy,getdate())
exec checktables @y
select @t = 'group_setting_'+@y
/*SQL Server 2005 does not allow for text, ntext, or image column 
references in the inserted and deleted tables for AFTER triggers. */
select @id = (select group_id from inserted)

set nocount on;
exec('SET IDENTITY_INSERT '+@t+' ON; insert into '+@t+' (group_id,group_name,group_view,group_label_color,group_target,group_unit,group_weight)
select group_id,group_name,group_view,group_label_color,group_target,group_unit,group_weight from group_setting where group_id = '+@id 
+'SET IDENTITY_INSERT '+@t+' OFF;'
)
GO

/****** Object:  Trigger [dbo].[updategsetting]    Script Date: 04/16/2008 09:06:10 ******/
IF  EXISTS (SELECT * FROM sys.triggers WHERE object_id = OBJECT_ID(N'[dbo].[updategsetting]'))
DROP TRIGGER [dbo].[updategsetting]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE trigger [dbo].[updategsetting] on [dbo].[group_setting]
after update
as

declare @y varchar(4)
declare @t varchar(20)
declare @id int;
select @y = datepart(yy,getdate())
exec checktables @y
select @t = 'group_setting_'+@y
select @id = (select group_id from inserted)
set nocount on;

exec('update t set
t.group_name = g.group_name
,t.group_view = g.group_view
,t.group_label_color = g.group_label_color
,t.group_target = g.group_target
,t.group_unit = g.group_unit
,t.group_weight = g.group_weight
from ' +@t +' t
inner join group_setting g
on g.group_id = t.group_id
and g.group_id ='+@id )
GO
/****** Object:  Trigger [dbo].[deletedkpisetting]    Script Date: 04/16/2008 09:06:33 ******/
IF  EXISTS (SELECT * FROM sys.triggers WHERE object_id = OBJECT_ID(N'[dbo].[deletedkpisetting]'))
DROP TRIGGER [dbo].[deletedkpisetting]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE trigger [dbo].[deletedkpisetting] on [dbo].[Kpi_setting]
after delete
as

declare @y varchar(4)
declare @t varchar(20)
declare @id int;

select @y = datepart(yy,getdate())
exec checktables @y
select @t = 'kpi_setting_'+@y
/*SQL Server 2005 does not allow for text, ntext, or image column 
references in the inserted and deleted tables for AFTER triggers. */
select @id = (select kpi_id from Deleted)
set nocount on;

exec('delete  '+@t+' where kpi_id = '+@id)
GO
/****** Object:  Trigger [dbo].[insertedkpisetting]    Script Date: 04/16/2008 09:07:12 ******/
IF  EXISTS (SELECT * FROM sys.triggers WHERE object_id = OBJECT_ID(N'[dbo].[insertedkpisetting]'))
DROP TRIGGER [dbo].[insertedkpisetting]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE trigger [dbo].[insertedkpisetting] on [dbo].[Kpi_setting]
after insert
as

declare @y varchar(4)
declare @t varchar(20)
declare @id int;

select @y = datepart(yy,getdate())
exec checktables @y
select @t = 'kpi_setting_'+@y
/*SQL Server 2005 does not allow for text, ntext, or image column 
references in the inserted and deleted tables for AFTER triggers. */
select @id = (select kpi_id from inserted)

--exec('SET IDENTITY_INSERT '+@t+' OFF')
set nocount on;
exec('SET IDENTITY_INSERT '+@t+' ON; insert into '+@t+' (kpi_id,kpi_name,kpi_title,kpi_filter,kpi_legend_replace,kpi_getmachine,kpi_date_from,kpi_date_to,kpi_topx,kpi_label_color,kpi_view_avg,kpi_view_sample,kpi_view_event,kpi_view_sysuptime,kpi_formula,kpi_unit)
select kpi_id,kpi_name,kpi_title,kpi_filter,kpi_legend_replace,kpi_getmachine,kpi_date_from,kpi_date_to,kpi_topx,kpi_label_color,kpi_view_avg,kpi_view_sample,kpi_view_event,kpi_view_sysuptime,kpi_formula,kpi_unit  from kpi_setting where kpi_id = '+@id 
+'SET IDENTITY_INSERT '+@t+' OFF;'
)
GO
/****** Object:  Trigger [dbo].[updatekpisetting]    Script Date: 04/16/2008 09:07:33 ******/
IF  EXISTS (SELECT * FROM sys.triggers WHERE object_id = OBJECT_ID(N'[dbo].[updatekpisetting]'))
DROP TRIGGER [dbo].[updatekpisetting]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE trigger [dbo].[updatekpisetting] on [dbo].[Kpi_setting]
after update
as

declare @y varchar(4)
declare @t varchar(20)
declare @id int;
select @y = datepart(yy,getdate())
exec checktables @y
select @t = 'kpi_setting_'+@y
select @id = (select kpi_id from inserted)
set nocount on;

exec('update t set
t.kpi_name = k.kpi_name 
,t.kpi_title = k.kpi_title
,t.kpi_filter = k.kpi_filter
,t.kpi_legend_replace = k.kpi_legend_replace
,t.kpi_getmachine = k.kpi_getmachine
,t.kpi_date_from = k.kpi_date_from
,t.kpi_date_to = k.kpi_date_to
,t.kpi_topx = k.kpi_topx
,t.kpi_label_color = k.kpi_label_color
,t.kpi_view_avg = k.kpi_view_avg
,t.kpi_view_sample = k.kpi_view_sample
,t.kpi_view_event = k.kpi_view_event
,t.kpi_view_sysuptime = k.kpi_view_sysuptime
,t.kpi_formula = k.kpi_formula
,t.kpi_unit = k.kpi_unit
from ' +@t +' t
inner join kpi_setting k
on k.kpi_id = t.kpi_id
and k.kpi_id ='+@id )
GO



