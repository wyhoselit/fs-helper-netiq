
Declare @id int;
select @id = 1;
Insert into dataheader (dataid,legend, kpname)
values (@id,'Sample Data 1' , 'SampleRule')

insert into data (dataid, value, total, time)
SELECT @id,'100','1','2008-4-1'
UNION ALL
SELECT @id,'100','1','2008-4-2'
UNION ALL
SELECT @id,'100','1','2008-4-6'
UNION ALL
SELECT @id,'0','1','2008-4-7'
UNION ALL
SELECT @id,'100','1','2008-4-30'
UNION ALL
SELECT @id,'100','1','2008-3-1'
UNION ALL
SELECT @id,'10','1','2008-3-2'
UNION ALL
SELECT @id,'20','1','2008-3-3'
UNION ALL
SELECT @id,'30','1','2008-3-4'
UNION ALL
SELECT @id,'4','1','2008-3-5'
UNION ALL
SELECT @id,'50','1','2008-3-6'
UNION ALL
SELECT @id,'10','1','2008-3-7'
UNION ALL
SELECT @id,'30','1','2008-3-8'
UNION ALL
SELECT @id,'40','1','2008-3-9'
UNION ALL
SELECT @id,'50','1','2008-3-15'
UNION ALL
SELECT @id,'60','1','2008-3-16'
UNION ALL
SELECT @id,'10','1','2008-3-17'
UNION ALL
SELECT @id,'20','1','2008-3-18'
UNION ALL
SELECT @id,'40','1','2008-3-19'
UNION ALL
SELECT @id,'50','1','2008-3-20'
UNION ALL
SELECT @id,'90','1','2008-3-21'
UNION ALL
SELECT @id,'100','1','2008-3-22'
UNION ALL
SELECT @id,'10','1','2008-3-23'
UNION ALL
SELECT @id,'10','1','2008-3-29'
UNION ALL
SELECT @id,'0','1','2008-3-30'
UNION ALL
SELECT @id,'100','1','2008-2-1'
UNION ALL
SELECT @id,'100','1','2008-2-8'
UNION ALL
SELECT @id,'100','1','2008-2-15'
UNION ALL
SELECT @id,'0','1','2008-2-22'
UNION ALL
SELECT @id,'0','1','2008-2-28'
UNION ALL
SELECT @id,'100','1','2008-1-1'
UNION ALL
SELECT @id,'100','1','2008-1-8'
UNION ALL
SELECT @id,'0','1','2008-1-15'
UNION ALL
SELECT @id,'0','1','2008-1-22'
UNION ALL
SELECT @id,'0','1','2008-1-29'
UNION ALL
SELECT @id,'100','1','2007-12-1'
UNION ALL
SELECT @id,'0','1','2007-12-8'
UNION ALL
SELECT @id,'0','1','2007-12-15'
UNION ALL
SELECT @id,'0','1','2007-12-22'
UNION ALL
SELECT @id,'0','1','2007-12-29'
UNION ALL
SELECT @id,'0','1','2007-12-31'
UNION ALL
SELECT @id,'0','1','2007-11-1'
UNION ALL
SELECT @id,'0','1','2007-11-8'
UNION ALL
SELECT @id,'0','1','2007-11-15'
UNION ALL
SELECT @id,'0','1','2007-11-22'
UNION ALL
SELECT @id,'0','1','2007-11-29'
UNION ALL
SELECT @id,'100','1','2007-10-1'
UNION ALL
SELECT @id,'0','1','2007-10-8'
UNION ALL
SELECT @id,'0','1','2007-10-15'
UNION ALL
SELECT @id,'0','1','2007-10-22'
UNION ALL
SELECT @id,'0','1','2007-10-29'
UNION ALL
SELECT @id,'100','1','2007-9-1'
UNION ALL
SELECT @id,'100','1','2007-9-8'
UNION ALL
SELECT @id,'0','1','2007-9-15'
UNION ALL
SELECT @id,'0','1','2007-9-22'
UNION ALL
SELECT @id,'0','1','2007-9-29'
UNION ALL
SELECT @id,'0','1','2007-9-30'
UNION ALL
SELECT @id,'100','1','2007-8-1'
UNION ALL
SELECT @id,'100','1','2007-8-8'
UNION ALL
SELECT @id,'100','1','2007-8-15'
UNION ALL
SELECT @id,'0','1','2007-8-22'
UNION ALL
SELECT @id,'0','1','2007-8-29'
UNION ALL
SELECT @id,'100','1','2007-7-1'
UNION ALL
SELECT @id,'100','1','2007-7-8'
UNION ALL
SELECT @id,'100','1','2007-7-15'
UNION ALL
SELECT @id,'100','1','2007-7-22'
UNION ALL
SELECT @id,'0','1','2007-7-29'
UNION ALL
SELECT @id,'100','1','2007-6-1'
UNION ALL
SELECT @id,'100','1','2007-6-8'
UNION ALL
SELECT @id,'100','1','2007-6-15'
UNION ALL
SELECT @id,'100','1','2007-6-22'
UNION ALL
SELECT @id,'100','1','2007-6-29'
UNION ALL
SELECT @id,'100','1','2007-5-1'
UNION ALL
SELECT @id,'100','1','2007-5-8'
UNION ALL
SELECT @id,'100','1','2007-5-15'
UNION ALL
SELECT @id,'100','1','2007-5-22'
UNION ALL
SELECT @id,'0','1','2007-5-29'
UNION ALL
SELECT @id,'100','1','2007-4-1'
UNION ALL
SELECT @id,'100','1','2007-4-8'
UNION ALL
SELECT @id,'100','1','2007-4-15'
UNION ALL
SELECT @id,'0','1','2007-4-22'
UNION ALL
SELECT @id,'0','1','2007-4-29'
UNION ALL
SELECT @id,'100','1','2007/3/1'
UNION ALL
SELECT @id,'100','1','2007/3/8'
UNION ALL
SELECT @id,'0','1','2007/3/15'
UNION ALL
SELECT @id,'0','1','2007/3/22'
UNION ALL
SELECT @id,'0','1','2007/3/29'

UNION ALL
SELECT @id,'100','1','2007/2/1'
UNION ALL
SELECT @id,'0','1','2007/2/8'
UNION ALL
SELECT @id,'0','1','2007/2/15'
UNION ALL
SELECT @id,'0','1','2007/2/22'
UNION ALL
SELECT @id,'0','1','2007/2/28'

UNION ALL
SELECT @id,'0','1','2007/1/1'
UNION ALL
SELECT @id,'0','1','2007/1/8'
UNION ALL
SELECT @id,'0','1','2007/1/15'
UNION ALL
SELECT @id,'0','1','2007/1/22'
UNION ALL
SELECT @id,'0','1','2007/1/29'

GO

Declare @id int;
select @id = 2;
Insert into dataheader (dataid,legend, kpname)
values (@id,'Sample Data 2' , 'SampleRule')

insert into data (dataid, value, total, time)
SELECT @id,'90','1','2008/4/1'
UNION ALL
SELECT @id,'98','1','2008/4/2'
UNION ALL
SELECT @id,'99','1','2008/4/6'
UNION ALL
SELECT @id,'79','1','2008/4/7'
UNION ALL
SELECT @id,'98','1','2008/3/1'
UNION ALL
SELECT @id,'89','1','2008/3/2'
UNION ALL
SELECT @id,'98','1','2008/3/3'
UNION ALL
SELECT @id,'89','1','2008/3/4'
UNION ALL
SELECT @id,'78','1','2008/3/5'
UNION ALL
SELECT @id,'98','1','2008/3/6'
UNION ALL
SELECT @id,'78','1','2008/3/7'
UNION ALL
SELECT @id,'89','1','2008/3/8'
UNION ALL
SELECT @id,'89','1','2008/3/9'
UNION ALL
SELECT @id,'78','1','2008/3/15'
UNION ALL
SELECT @id,'78','1','2008/3/16'
UNION ALL
SELECT @id,'79','1','2008/3/17'
UNION ALL
SELECT @id,'79','1','2008/3/18'
UNION ALL
SELECT @id,'89','1','2008/3/19'
UNION ALL
SELECT @id,'98','1','2008/3/20'
UNION ALL
SELECT @id,'78','1','2008/3/21'
UNION ALL
SELECT @id,'98','1','2008/3/22'
UNION ALL
SELECT @id,'99','1','2008/3/23'
UNION ALL
SELECT @id,'89','1','2008/3/29'
UNION ALL
SELECT @id,'98','1','2008/3/30'
UNION ALL
SELECT @id,'98','1','2008/2/1'
UNION ALL
SELECT @id,'100','1','2008/2/8'
UNION ALL
SELECT @id,'98','1','2008/2/15'
UNION ALL
SELECT @id,'98','1','2008/2/22'
UNION ALL
SELECT @id,'98','1','2008/2/29'
UNION ALL
SELECT @id,'59','1','2008/1/1'
UNION ALL
SELECT @id,'98','1','2008/1/8'
UNION ALL
SELECT @id,'89','1','2008/1/15'
UNION ALL
SELECT @id,'89','1','2008/1/22'
UNION ALL
SELECT @id,'98','1','2008/1/29'
UNION ALL
SELECT @id,'98','1','2007/12/1'
UNION ALL
SELECT @id,'97','1','2007/12/8'
UNION ALL
SELECT @id,'98','1','2007/12/15'
UNION ALL
SELECT @id,'89','1','2007/12/22'
UNION ALL
SELECT @id,'98','1','2007/12/29'
UNION ALL
SELECT @id,'98','1','2007/12/31'
UNION ALL
SELECT @id,'98','1','2007/11/1'
UNION ALL
SELECT @id,'99','1','2007/11/8'
UNION ALL
SELECT @id,'78','1','2007/11/15'
UNION ALL
SELECT @id,'95','1','2007/11/22'
UNION ALL
SELECT @id,'95','1','2007/11/29'
UNION ALL
SELECT @id,'98','1','2007/10/1'
UNION ALL
SELECT @id,'95','1','2007/10/8'
UNION ALL
SELECT @id,'89','1','2007/10/15'
UNION ALL
SELECT @id,'95','1','2007/10/22'
UNION ALL
SELECT @id,'98','1','2007/10/29'
UNION ALL
SELECT @id,'98','1','2007/9/1'
UNION ALL
SELECT @id,'95','1','2007/9/8'
UNION ALL
SELECT @id,'94','1','2007/9/15'
UNION ALL
SELECT @id,'99','1','2007/9/22'
UNION ALL
SELECT @id,'98','1','2007/9/29'
UNION ALL
SELECT @id,'98','1','2007/9/30'
UNION ALL
SELECT @id,'98','1','2007/8/1'
UNION ALL
SELECT @id,'99','1','2007/8/8'
UNION ALL
SELECT @id,'98','1','2007/8/15'
UNION ALL
SELECT @id,'99','1','2007/8/22'
UNION ALL
SELECT @id,'79','1','2007/8/29'
UNION ALL
SELECT @id,'97','1','2007/7/1'
UNION ALL
SELECT @id,'98','1','2007/7/8'
UNION ALL
SELECT @id,'98','1','2007/7/15'
UNION ALL
SELECT @id,'79','1','2007/7/22'
UNION ALL
SELECT @id,'98','1','2007/7/29'
UNION ALL
SELECT @id,'98','1','2007/6/1'
UNION ALL
SELECT @id,'79','1','2007/6/8'
UNION ALL
SELECT @id,'98','1','2007/6/15'
UNION ALL
SELECT @id,'98','1','2007/6/22'
UNION ALL
SELECT @id,'79','1','2007/6/29'
UNION ALL
SELECT @id,'98','1','2007/5/1'
UNION ALL
SELECT @id,'98','1','2007/5/8'
UNION ALL
SELECT @id,'97','1','2007/5/15'
UNION ALL
SELECT @id,'98','1','2007/5/22'
UNION ALL
SELECT @id,'98','1','2007/5/29'
UNION ALL
SELECT @id,'98','1','2007/4/1'
UNION ALL
SELECT @id,'98','1','2007/4/8'
UNION ALL
SELECT @id,'97','1','2007/4/15'
UNION ALL
SELECT @id,'95','1','2007/4/22'
UNION ALL
SELECT @id,'93','1','2007/4/29'
UNION ALL
SELECT @id,'99','1','2007/3/1'
UNION ALL
SELECT @id,'98','1','2007/3/8'
UNION ALL
SELECT @id,'98','1','2007/3/15'
UNION ALL
SELECT @id,'79','1','2007/3/22'
UNION ALL
SELECT @id,'89','1','2007/3/29'
UNION ALL
SELECT @id,'95','1','2007/2/1'
UNION ALL
SELECT @id,'79','1','2007/2/8'
UNION ALL
SELECT @id,'98','1','2007/2/15'
UNION ALL
SELECT @id,'98','1','2007/2/22'
UNION ALL
SELECT @id,'98','1','2007/2/28'
UNION ALL
SELECT @id,'98','1','2007/1/1'
UNION ALL
SELECT @id,'97','1','2007/1/8'
UNION ALL
SELECT @id,'89','1','2007/1/15'
UNION ALL
SELECT @id,'89','1','2007/1/22'
UNION ALL
SELECT @id,'98','1','2007/1/29'

GO

Declare @id int;
select @id = 3;
Insert into dataheader (dataid, legend, kpname)
values (@id, 'Sample Data 0' , 'SampleRule')
insert into data (dataid, value, total, time)
SELECT @id,'0','1','2008/4/1'
UNION ALL
SELECT @id,'0','1','2008/4/2'
UNION ALL
SELECT @id,'0','1','2008/4/6'
UNION ALL
SELECT @id,'0','1','2008/4/7'
UNION ALL
SELECT @id,'0','1','2008/3/1'
UNION ALL
SELECT @id,'0','1','2008/3/2'
UNION ALL
SELECT @id,'0','1','2008/3/3'
UNION ALL
SELECT @id,'0','1','2008/3/4'
UNION ALL
SELECT @id,'0','1','2008/3/5'
UNION ALL
SELECT @id,'0','1','2008/3/6'
UNION ALL
SELECT @id,'0','1','2008/3/7'
UNION ALL
SELECT @id,'0','1','2008/3/8'
UNION ALL
SELECT @id,'0','1','2008/3/9'
UNION ALL
SELECT @id,'0','1','2008/3/15'
UNION ALL
SELECT @id,'0','1','2008/3/16'
UNION ALL
SELECT @id,'0','1','2008/3/17'
UNION ALL
SELECT @id,'0','1','2008/3/18'
UNION ALL
SELECT @id,'0','1','2008/3/19'
UNION ALL
SELECT @id,'0','1','2008/3/20'
UNION ALL
SELECT @id,'0','1','2008/3/21'
UNION ALL
SELECT @id,'0','1','2008/3/22'
UNION ALL
SELECT @id,'0','1','2008/3/23'
UNION ALL
SELECT @id,'0','1','2008/3/29'
UNION ALL
SELECT @id,'0','1','2008/3/30'
GO

Declare @id int;
select @id = 4;
Insert into dataheader (dataid,legend, kpname)
values (@id,'Sample Data 1' , 'SampleRule 2')

insert into data (dataid, value, total, time)
SELECT @id,'100','1','2008-4-1'
UNION ALL
SELECT @id,'100','1','2008-4-2'
UNION ALL
SELECT @id,'100','1','2008-4-6'
UNION ALL
SELECT @id,'0','1','2008-4-7'
UNION ALL
SELECT @id,'100','1','2008-4-30'
UNION ALL
SELECT @id,'100','1','2008-3-1'
UNION ALL
SELECT @id,'10','1','2008-3-2'
UNION ALL
SELECT @id,'20','1','2008-3-3'
UNION ALL
SELECT @id,'30','1','2008-3-4'
UNION ALL
SELECT @id,'4','1','2008-3-5'
UNION ALL
SELECT @id,'50','1','2008-3-6'
UNION ALL
SELECT @id,'10','1','2008-3-7'
UNION ALL
SELECT @id,'30','1','2008-3-8'
UNION ALL
SELECT @id,'40','1','2008-3-9'
UNION ALL
SELECT @id,'50','1','2008-3-15'
UNION ALL
SELECT @id,'60','1','2008-3-16'
UNION ALL
SELECT @id,'10','1','2008-3-17'
UNION ALL
SELECT @id,'20','1','2008-3-18'
UNION ALL
SELECT @id,'40','1','2008-3-19'
UNION ALL
SELECT @id,'50','1','2008-3-20'
UNION ALL
SELECT @id,'90','1','2008-3-21'
UNION ALL
SELECT @id,'100','1','2008-3-22'
UNION ALL
SELECT @id,'10','1','2008-3-23'
UNION ALL
SELECT @id,'10','1','2008-3-29'
UNION ALL
SELECT @id,'0','1','2008-3-30'
UNION ALL
SELECT @id,'100','1','2008-2-1'
UNION ALL
SELECT @id,'100','1','2008-2-8'
UNION ALL
SELECT @id,'100','1','2008-2-15'
UNION ALL
SELECT @id,'0','1','2008-2-22'
UNION ALL
SELECT @id,'0','1','2008-2-28'
UNION ALL
SELECT @id,'100','1','2008-1-1'
UNION ALL
SELECT @id,'100','1','2008-1-8'
UNION ALL
SELECT @id,'0','1','2008-1-15'
UNION ALL
SELECT @id,'0','1','2008-1-22'
UNION ALL
SELECT @id,'0','1','2008-1-29'
UNION ALL
SELECT @id,'100','1','2007-12-1'
UNION ALL
SELECT @id,'0','1','2007-12-8'
UNION ALL
SELECT @id,'0','1','2007-12-15'
UNION ALL
SELECT @id,'0','1','2007-12-22'
UNION ALL
SELECT @id,'0','1','2007-12-29'
UNION ALL
SELECT @id,'0','1','2007-12-31'
UNION ALL
SELECT @id,'0','1','2007-11-1'
UNION ALL
SELECT @id,'0','1','2007-11-8'
UNION ALL
SELECT @id,'0','1','2007-11-15'
UNION ALL
SELECT @id,'0','1','2007-11-22'
UNION ALL
SELECT @id,'0','1','2007-11-29'
UNION ALL
SELECT @id,'100','1','2007-10-1'
UNION ALL
SELECT @id,'0','1','2007-10-8'
UNION ALL
SELECT @id,'0','1','2007-10-15'
UNION ALL
SELECT @id,'0','1','2007-10-22'
UNION ALL
SELECT @id,'0','1','2007-10-29'
UNION ALL
SELECT @id,'100','1','2007-9-1'
UNION ALL
SELECT @id,'100','1','2007-9-8'
UNION ALL
SELECT @id,'0','1','2007-9-15'
UNION ALL
SELECT @id,'0','1','2007-9-22'
UNION ALL
SELECT @id,'0','1','2007-9-29'
UNION ALL
SELECT @id,'0','1','2007-9-30'
UNION ALL
SELECT @id,'100','1','2007-8-1'
UNION ALL
SELECT @id,'100','1','2007-8-8'
UNION ALL
SELECT @id,'100','1','2007-8-15'
UNION ALL
SELECT @id,'0','1','2007-8-22'
UNION ALL
SELECT @id,'0','1','2007-8-29'
UNION ALL
SELECT @id,'100','1','2007-7-1'
UNION ALL
SELECT @id,'100','1','2007-7-8'
UNION ALL
SELECT @id,'100','1','2007-7-15'
UNION ALL
SELECT @id,'100','1','2007-7-22'
UNION ALL
SELECT @id,'0','1','2007-7-29'
UNION ALL
SELECT @id,'100','1','2007-6-1'
UNION ALL
SELECT @id,'100','1','2007-6-8'
UNION ALL
SELECT @id,'100','1','2007-6-15'
UNION ALL
SELECT @id,'100','1','2007-6-22'
UNION ALL
SELECT @id,'100','1','2007-6-29'
UNION ALL
SELECT @id,'100','1','2007-5-1'
UNION ALL
SELECT @id,'100','1','2007-5-8'
UNION ALL
SELECT @id,'100','1','2007-5-15'
UNION ALL
SELECT @id,'100','1','2007-5-22'
UNION ALL
SELECT @id,'0','1','2007-5-29'
UNION ALL
SELECT @id,'100','1','2007-4-1'
UNION ALL
SELECT @id,'100','1','2007-4-8'
UNION ALL
SELECT @id,'100','1','2007-4-15'
UNION ALL
SELECT @id,'0','1','2007-4-22'
UNION ALL
SELECT @id,'0','1','2007-4-29'
UNION ALL
SELECT @id,'100','1','2007/3/1'
UNION ALL
SELECT @id,'100','1','2007/3/8'
UNION ALL
SELECT @id,'0','1','2007/3/15'
UNION ALL
SELECT @id,'0','1','2007/3/22'
UNION ALL
SELECT @id,'0','1','2007/3/29'
UNION ALL
SELECT @id,'100','1','2007/2/1'
UNION ALL
SELECT @id,'0','1','2007/2/8'
UNION ALL
SELECT @id,'0','1','2007/2/15'
UNION ALL
SELECT @id,'0','1','2007/2/22'
UNION ALL
SELECT @id,'0','1','2007/2/28'
UNION ALL
SELECT @id,'0','1','2007/1/1'
UNION ALL
SELECT @id,'0','1','2007/1/8'
UNION ALL
SELECT @id,'0','1','2007/1/15'
UNION ALL
SELECT @id,'0','1','2007/1/22'
UNION ALL
SELECT @id,'0','1','2007/1/29'
GO


'1','Sample G','1','<w><l><f></f><t>80</t><c>#FF0000</c></l>
<l><f>80</f><t>99</t><c>#FF7300</c></l>
</w>','<targets><target><y>2008</y><v>99</v></target>
</targets>','%','1'

'2','Sample G2','1','<w><l><f></f><t>80</t><c>#FF0000</c></l>
<l><f>80</f><t>99</t><c>#FF7300</c></l>
</w>','<targets><target><y>2008</y><v>99</v></target>
</targets>','%','1'

INSERT INTO [Kpi_setting]
           ([kpi_name]
           ,[kpi_title]
           ,[kpi_filter]
           ,[kpi_legend_replace]
           ,[kpi_getmachine]
           ,[kpi_date_from]
           ,[kpi_date_to]
           ,[kpi_topx]
           ,[kpi_label_color]
           ,[kpi_view_avg]
           ,[kpi_view_sample]
           ,[kpi_view_event]
           ,[kpi_view_sysuptime]
           ,[kpi_formula]
           ,[kpi_unit])
     VALUES
('Sample KPI','Sample KPI Rule ','<filters><filter>KS='SampleRule'</filter></filters>','<labels><label><f>PingMachine (.*?)@(.*)</f><r>$1-$2</r></label>
</labels>','<machines><machine><f>.*@(.*)</f><r>$1</r></machine>
</machines>','','','0','<w><l><f></f><t>80</t><c>#FF0000</c></l>
<l><f>80</f><t>99</t><c>#FF7300</c></l>
</w>','1','1','0','0','V','%')

INSERT INTO [Kpi_setting]
           ([kpi_name]
           ,[kpi_title]
           ,[kpi_filter]
           ,[kpi_legend_replace]
           ,[kpi_getmachine]
           ,[kpi_date_from]
           ,[kpi_date_to]
           ,[kpi_topx]
           ,[kpi_label_color]
           ,[kpi_view_avg]
           ,[kpi_view_sample]
           ,[kpi_view_event]
           ,[kpi_view_sysuptime]
           ,[kpi_formula]
           ,[kpi_unit])
     VALUES
('Sample KPI 2','Sample KPI Rule 2','<filters><filter>KS='SampleRule 2'</filter></filters>','<labels><label><f>PingMachine (.*?)@(.*)</f><r>$1-$2</r></label>
</labels>','<machines><machine><f>.*@(.*)</f><r>$1</r></machine>
</machines>','','','0','<w><l><f></f><t>80</t><c>#FF0000</c></l>
<l><f>80</f><t>99</t><c>#FF7300</c></l>
</w>','1','1','0','0','V','%')


1,1,100
2,2,100



