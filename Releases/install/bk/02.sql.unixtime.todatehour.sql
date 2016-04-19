create function dbo.fsUnixTimetodatehour(
	@unixtime int
)
returns datetime
as

begin
declare @date varchar(10)
declare @hour varchar(6)

set @date = Convert(char(10),dateadd(ss,@unixtime,'1970-01-01'),111)
set @hour = datepart(hh, dateadd(ss,@unixtime,'1970-01-01'))


return cast(@date + ' ' + @hour + ':0:0' as datetime)

end