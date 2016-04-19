IF OBJECT_ID ( 'dbo.ViewConnections', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[ViewConnections]
GO


CREATE PROCEDURE [dbo].[ViewConnections]
WITH ENCRYPTION
AS
set nocount on
declare @spid smallint, @u varbinary(85), @m varchar(255)
create table #t (
 spid smallint null, 
 name sysname null, 
 EventType char(30) null,
 Parameters int null,
 EventInfo varchar(255)
)
declare q cursor for select EventInfo from #t
open q
declare p insensitive cursor for select spid,sid from master..sysprocesses for read only
open p
fetch next from p into @spid,@u
while (@@fetch_status=0)
begin
if (@spid >= 7 and @spid <> @@spid)
begin
  select @m = 'DBCC INPUTBUFFER('+CONVERT(varchar,@spid)+')'
  insert into #t(EventType,Parameters,EventInfo) EXEC (@m)
  fetch next from q into @m
  update #t set spid=@spid,name=suser_sname(@u) where current of q
end
fetch next from p into @spid,@u
end
deallocate p
deallocate q
select * from #t
drop table #t


GO


