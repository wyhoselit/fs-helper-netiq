INSERT INTO cybertan_fskpi.dbo.data  (dataid,value,total,time)
select dataid, sum(value) value , count(*) as total ,convert(char(25),cybertan_qdb.dbo.fsUnixTimetodatehour([time]),120) as Time
From cybertan_qdb.dbo.archivedata
where cast(dataid as varchar(25))+convert(char(25),cybertan_qdb.dbo.fsUnixTimetodatehour([time]),120) NOT IN (
select  cast(dataid as varchar(25))+convert(char(25),[time],120) from CyberTan_fskpi.dbo.data
)
group by dataid, cybertan_qdb.dbo.fsUnixTimetodatehour([time])