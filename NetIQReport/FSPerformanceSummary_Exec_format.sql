
declare @Summary table
(
    MachineName nvarchar(128),
    [CPU MAX] float, [CPU AVG] float, [CPU MIN] float,
    [MEM MAX] float, [MEM AVG] float, [MEM MIN] float,
    [DISK IO MAX] float, [DISK IO AVG] float, [DISK IO MIN] float,
    [KBytes Sent MAX] float, [KBytes Sent AVG] float, [KBytes Sent MIN] float,
    [KBytes Received MAX] float, [KBytes Received AVG] float, [KBytes Received MIN] float

)

insert into @Summary
	EXEC	 [dbo].[FSPerformanceSummary] @startdaytime = '2008/9/1', @enddaytime = '2008/10/30'


select 
	Computer = MachineName,TYPE = 'MAX', 
	CPU = [CPU MAX], 
	MEM = [MEM MAX], 
	[DISK IO] = [DISK IO MAX],
	[NETWORK IO Received] = [KBytes Received MAX], 
	[NETWORK IO Sent] = [KBytes Sent Max]   
	 from @Summary
	 UNION
select 
	Computer = MachineName,TYPE = 'AVG', 
	CPU = [CPU AVG], 
	MEM = [MEM AVG], 
	[DISK IO] = [DISK IO AVG],
	[NETWORK IO Received] = [KBytes Received AVG], 
	[NETWORK IO Sent] = [KBytes Sent AVG]   
	 from @Summary
	 UNION
select 
	Computer = MachineName,TYPE = 'MIN', 
	CPU = [CPU MIN], 
	MEM = [MEM MIN], 
	[DISK IO] = [DISK IO MIN],
	[NETWORK IO Received] = [KBytes Received MIN], 
	[NETWORK IO Sent] = [KBytes Sent MIN]   
	 from @Summary
order by Computer