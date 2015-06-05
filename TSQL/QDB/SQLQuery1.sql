Declare @Dashboard TABLE
(
	[TopNState] nvarchar(200),
	[SPName] nvarchar(200),
	[ServerName] nvarchar(200),
	[Value] nvarchar(200)
)
Declare @T1 TABLE
(
	[MARK] decimal,
	[MACHINE] nvarchar(100),
	[Value] nvarchar(200)
)
Declare @T2 TABLE
(
	[MARK] decimal,
	[MACHINE] nvarchar(100),
	[Instance] nvarchar(100),
	[Value] decimal
)
insert into @T1
exec [dbo].[FSsp_GetTopCPUList] 10

insert into @Dashboard
 select VALUE,'FSsp_GetTopCPUList',MACHINE,MARK from @T1

delete from @T1

insert into @T2
exec [dbo].[FSsp_GetTopDiskIOList] 10, 'all'
insert into @Dashboard
 select VALUE,'FSsp_GetTopDiskIOList',MACHINE + '/'+ lTrim(Instance),MARK from @T2
delete from @T2

insert into @T2
exec [dbo].[FSsp_GetTopDiskSpace] 10, 'all'
insert into @Dashboard
 select VALUE,'FSsp_GetTopDiskSpace',MACHINE + '/'+ lTrim(Instance),MARK from @T2
 delete from @T2


insert into @T1
 exec [dbo].[FSsp_GetTopPhyMemList] 10
insert into @Dashboard
 select VALUE,'FSsp_GetTopPhyMemList',MACHINE,MARK from @T1
delete from @T1



insert into @T2
exec [dbo].[FSsp_GetTopNICList] 8
insert into @Dashboard
 select VALUE,'FSsp_GetTopNICList',MACHINE + '/'+ lTrim(Instance),MARK from @T2
 delete from @T2

 insert into @T1
 exec [dbo].[FSsp_GetTopPingList]  10, 60
insert into @Dashboard
 select VALUE,'FSsp_GetTopPingList',MACHINE,MARK from @T1
delete from @T1


 insert into @T1
 exec [dbo].[FSsp_GetTopPortCheckList]  10, 60
insert into @Dashboard
 select VALUE,'FSsp_GetTopPortCheckList',MACHINE,MARK from @T1
delete from @T1

 insert into @T1
 exec [dbo].[FSsp_GetTopConnectionList] 10
insert into @Dashboard
 select VALUE,'FSsp_GetTopConnectionList',MACHINE,MARK from @T1
delete from @T1

 insert into @T1
 exec [dbo].[FSsp_GetTopServerList] 10, 30
insert into @Dashboard
 select VALUE,'FSsp_GetTopServerList',MACHINE,MARK from @T1
delete from @T1

insert into @T2
exec [dbo].[FSsp_GetTopServiceList] 10

insert into @Dashboard
 select VALUE,'FSsp_GetTopServiceList',MACHINE + '/'+ lTrim(Instance),MARK from @T2
 delete from @T2

select * from @Dashboard