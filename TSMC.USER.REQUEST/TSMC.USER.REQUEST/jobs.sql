select j.status&0x08000000, j.* from dbo.Job j ;

select j.status, j.status & 0x1  from job j group by j.status

select jo.* from dbo.JobObject jo;
