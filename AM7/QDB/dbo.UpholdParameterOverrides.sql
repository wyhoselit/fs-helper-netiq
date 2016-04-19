IF OBJECT_ID ( 'dbo.UpholdParameterOverrides', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpholdParameterOverrides]
GO


CREATE PROCEDURE [dbo].[UpholdParameterOverrides]
WITH ENCRYPTION
AS

create table #temp(
id int identity(1,1),
entityid int,
entitytype int,
versid int,
actionkp varchar(256),
ksname varchar(256),
propname nvarchar(40),
proptype nvarchar(40),
objid int null,
status int,
valuestamp binary(8) null,
parentjobid int null,
paramindex int,
ksgname varchar(256) null,
ismsaction int
)

create table #temp2(
id int identity(1,1),
entityid int,
entitytype int,
versid int,
actionkp varchar(256),
ksname varchar(256),
propname nvarchar(40),
proptype nvarchar(40),
objid int null,
status int,
valuestamp binary(8) null,
parentjobid int null,
paramindex int,
ksgname varchar(256) null,
ismsaction int
)

create table #temp3(id int)

insert into #temp
select 
	B.JobID,
	0,
	A.versid,
	A.actionkp,
	A.ksname,
	A.propname,
	A.proptype,
	B.MachineObjID,
	A.status,
	null,
	B.ParentJobID,
	A.paramindex,
	null,
	0 
from
dbo.ParameterOverrides A
inner join 
dbo.Job B
on A.ksname = B.KSName
where A.status = 0 and A.entitytype = 1 and B.Status & 0x08000000 = 0

insert into #temp2
select 
	A.entityid,
	0,
	A.versid,
	A.actionkp,
	A.ksname,
	A.propname,
	A.proptype,
	A.objid,
	A.status,
	null,
	A.parentjobid,
	A.paramindex,
	null,
	0 
from
dbo.ParameterOverrides A
where A.status = 0 and A.entitytype = 0


insert into #temp3
select A.id from #temp A inner join #temp2 B on 
A.entityid = B.entityid
and
A.versid = B.versid
and
A.ksname = B.ksname
and
A.propname = B.propname
and
A.proptype = B.proptype
and
A.objid = B.objid
and


(A.parentjobid = B.parentjobid or A.parentjobid IS NULL and B.parentjobid IS NULL)
and
A.paramindex = B.paramindex



delete from #temp where id in (select id from #temp3)

delete from #temp3

insert #temp3 select B.overrideid from dbo.ParameterOverrides B inner join (select ksname,propname,proptype,paramindex from ParameterOverrides where entitytype = 1 and status & dbo.MPex_fnGetOverrideStatusFromName(N'OVERRIDE_STATUS_DELETED') <> 0) AS A on A.ksname = B.ksname and A.propname = B.propname and A.proptype = B.proptype and A.paramindex = B.paramindex where B.entitytype = 0 and status & dbo.MPex_fnGetOverrideStatusFromName(N'OVERRIDE_STATUS_DELETED') = 0

delete from #temp3 where id in (select B.overrideid from dbo.ParameterOverrides B inner join (select ksname,propname,proptype,paramindex from ParameterOverrides where entitytype = 1 and status & dbo.MPex_fnGetOverrideStatusFromName(N'OVERRIDE_STATUS_DELETED') = 0) AS A on A.ksname = B.ksname and A.propname = B.propname and A.proptype = B.proptype and A.paramindex = B.paramindex where B.entitytype = 0 and status & dbo.MPex_fnGetOverrideStatusFromName(N'OVERRIDE_STATUS_DELETED') = 0)

delete from dbo.ParameterOverrides where overrideid in (select id from #temp3)



insert into ParameterOverrides select 
entityid,
entitytype,
versid,
actionkp, 
ksname,
propname,
proptype,
objid,
status,
valuestamp, 
parentjobid,
paramindex,
ksgname,
null, 
ismsaction 
 from #temp

drop table #temp
drop table #temp2
drop table #temp3

return 0


GO


