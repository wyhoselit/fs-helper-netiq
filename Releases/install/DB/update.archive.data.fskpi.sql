INSERT INTO fskpi.dbo.data  (dataid,value,total,time)
select dataid, sum(value) value , count(*) as total ,convert(char(10),dateadd(ss,[time],'1970-01-01'),111) Time
From archivedata
where cast(dataid as varchar(25))+convert(char(10),dateadd(ss,[time],'1970-01-01'),111) NOT IN (
select  cast(dataid as varchar(25))+convert(char(10),[time],111) from fskpi.dbo.data 
)
group by dataid, convert(char(10),dateadd(ss,[time],'1970-01-01'),111)

