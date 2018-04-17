
declare @fromdate nvarchar(100);
declare @todate nvarchar(100)
set @fromdate = '2017/03/01'
set @todate = '2018/03/01'

declare @fromunix bigint, @tounix bigint

set @fromunix =  DATEDIFF(second, '1970/01/01 00:00:00', @fromdate)
set @tounix = DATEDIFF(second, '1970/01/01 00:00:00', @todate)

Declare @Report Table
(
	MachineName nvarchar(128),
	DbName nvarchar(128),
	TableName nvarchar(128),
	Legend nvarchar(128),
	KPName nvarchar(256),
	DataId int,
	DataValue float,
	DataTime int
)
select * from (
select 
	 machinename
	,DBName = SUBSTRING(legend, 1,CHARINDEX(' : ', Legend))
	,TableName = SUBSTRING(legend, CHARINDEX('tablespace ', Legend)+11,CHARINDEX('(Database', Legend)-CHARINDEX('tablespace ', Legend)-12)
	,legend
	,AvgValue
	,MinValue 
	,MaxValue 
	,thisyear = YEAR(Time)
	,thismonth= Month(Time) 
	,Time
	, ROW_NUMBER() OVER (
				PARTITION BY 
					machinename, legend
					,YEAR(Time)
					, Month(Time) 
				ORDER BY Time DESC
				) 'RowRank'
	 from 
	(
		select dh.MachineName,dh.Legend, avgValue = avg(d.Value),MinValue = min(d.Value),MaxValue = max(d.Value), [Time]= max(DATEADD(second,Time, CAST('1970-01-01 08:00:00' AS datetime)))
			 from DataHeader dh
				inner join data d on d.DataID = dh.DataID
						and time between @fromunix and @tounix
						--and YEAR(DATEADD(second,Time, CAST('1970-01-01 08:00:00' AS datetime))) = @yearfilter
				where 
					 (
						dh.legend like '%used space in tablespace%Database%' or 
						dh.legend like '%total space in tablespace%Database%'
					) 
				Group by dh.MachineName,Legend, CAST(DATEADD(second,Time, CAST('1970-01-01 08:00:00' AS datetime)) AS DATE)
		UNION ALL
		select dh.MachineName,dh.Legend,  avgValue = avg(d.Value),MinValue = min(d.Value),MaxValue = max(d.Value), [Time]= max(DATEADD(second,Time, CAST('1970-01-01 08:00:00' AS datetime)))
			 from ArchiveDataHeader dh
				inner join ArchiveData d on d.DataID = dh.DataID
						and time between @fromunix and @tounix
						--and  YEAR(DATEADD(second,Time, CAST('1970-01-01 08:00:00' AS datetime))) = @yearfilter
				where 
					 (
						dh.legend like '%used space in tablespace%Database%' or 
						dh.legend like '%total space in tablespace%Database%'
					) 
				Group by dh.MachineName,Legend, CAST(DATEADD(second,Time, CAST('1970-01-01 08:00:00' AS datetime)) AS DATE)
		UNION ALL
		select dh.MachineName,dh.Legend, AvgValue =avg(d.AvgValue),MinValue= min(d.MinValue),maxValue= max(d.MaxValue),  [Time]= max(DATEADD(second,Time, CAST('1970-01-01 08:00:00' AS datetime)))
			 from ArcAvgHourlyDataHeader dh
				inner join ArcAvgDailyData d on d.DataID = dh.DataID
						and time between @fromunix and @tounix
						--and  YEAR(DATEADD(second,Time, CAST('1970-01-01 08:00:00' AS datetime))) = @yearfilter
				where 
					 (
						dh.legend like '%used space in tablespace%Database%' or 
						dh.legend like '%total space in tablespace%Database%'
					) 
				Group by dh.MachineName,Legend, CAST(DATEADD(second,Time, CAST('1970-01-01 08:00:00' AS datetime)) AS DATE)
					
		UNION ALL
		select dh.MachineName,dh.Legend, AvgValue =avg(d.AvgValue),MinValue= min(d.MinValue),maxValue= max(d.MaxValue),  [Time]= max(DATEADD(second,Time, CAST('1970-01-01 08:00:00' AS datetime)))
			 from ArcAvgDailyDataHeader dh
				inner join ArcAvgDailyData d on d.DataID = dh.DataID
					and time between @fromunix and @tounix
						-- and  YEAR(DATEADD(second,Time, CAST('1970-01-01 08:00:00' AS datetime))) = @yearfilter
				where 
					 (
						dh.legend like '%used space in tablespace%Database%' or 
						dh.legend like '%total space in tablespace%Database%'
					) 	
				Group by dh.MachineName,Legend
--		UNION ALL
--		select dh.MachineName,dh.Legend, Value = d.AvgValue,d.MinValue, d.MaxValue, d.Time
--			 from ArcAvgMonthlyDataHeader dh
--				inner join ArcAvgMonthlyData d on d.DataID = dh.DataID
--						and  YEAR(DATEADD(second,Time, CAST('1970-01-01 08:00:00' AS datetime))) = @yearfilter
--				where 
--					 (
--						dh.legend like '%used space in tablespace%Database%' or 
--						dh.legend like '%total space in tablespace%Database%'
--					) 
	) as AllData
	) as Report
	where RowRank =1
	order by MachineName, Legend,Time

	/*
	select 'Table' = 'Data', FROMDate= DATEADD(second,min(Time), CAST('1970-01-01 08:00:00' AS datetime))
		,ToDate =  DATEADD(second,max(Time), CAST('1970-01-01 08:00:00' AS datetime))
	 from Data
	 
	select 'Table' = 'ArchiveData', FROMDate= DATEADD(second,min(Time), CAST('1970-01-01 08:00:00' AS datetime))
		,ToDate =  DATEADD(second,max(Time), CAST('1970-01-01 08:00:00' AS datetime))
	 from ArchiveData

	 
	 
	select 'Table' = 'ArcAvgHourlyData', FROMDate= DATEADD(second,min(Time), CAST('1970-01-01 08:00:00' AS datetime))
		,ToDate =  DATEADD(second,max(Time), CAST('1970-01-01 08:00:00' AS datetime))
	 from ArcAvgHourlyData

	select 'Table' = 'ArcAvgDailyData', FROMDate= DATEADD(second,min(Time), CAST('1970-01-01 08:00:00' AS datetime))
		,ToDate =  DATEADD(second,max(Time), CAST('1970-01-01 08:00:00' AS datetime))
	 from ArcAvgDailyData

	 
	select 'Table' = 'ArcAvgMonthlyData', FROMDate= DATEADD(second,min(Time), CAST('1970-01-01 08:00:00' AS datetime))
		,ToDate =  DATEADD(second,max(Time), CAST('1970-01-01 08:00:00' AS datetime))
	 from ArcAvgMonthlyData

	 select 
	 MachineName, dh.Legend,SQLTime,d.DataID,AvgValue,MinVal,MaxVal,SumValue,CountValue,Time
	 --DATEADD(second,Time, CAST('1970-01-01 08:00:00' AS datetime)),SQLTime,
	   ,* from ArcAvgMonthlyDataHeader dh
			inner join ArcAvgMonthlyData d on d.DataID = dh.DataID
				and  YEAR(DATEADD(second,Time, CAST('1970-01-01 08:00:00' AS datetime))) = 2017
		where 
					 (
						dh.legend like '%used space in tablespace%Database%' or 
						dh.legend like '%total space in tablespace%Database%'
					)
					--and dh.DataID =10633
					order by dh.Legend ,d.Time
	 

/*
select * from (

select
	 dh.dataid,
	 machinename
	,DBName = SUBSTRING(legend, 1,CHARINDEX(' : ', Legend))
	--, CHARINDEX(' : ', Legend) as dbIndex
	,TableName = SUBSTRING(legend, CHARINDEX('tablespace ', Legend)+11,CHARINDEX('(Database', Legend)-CHARINDEX('tablespace ', Legend)-12)
	--,CHARINDEX('tablespace ', Legend) as tableSIndex  
	--,CHARINDEX('(Database', Legend) as tableEIndex  
	--, LastVal
	,legend
	,d.Value
	,thisyear = YEAR(DATEADD(second,Time, CAST('1970-01-01 08:00:00' AS datetime)))
	,thismonth= Month(DATEADD(second,Time, CAST('1970-01-01 08:00:00' AS datetime))) 
	,DATEADD(second,Time, CAST('1970-01-01 08:00:00' AS datetime)) as Time
	, ROW_NUMBER() OVER (
				PARTITION BY 
					dh.dataid
					,YEAR(DATEADD(second,Time, CAST('1970-01-01 08:00:00' AS datetime)))
					, Month(DATEADD(second,Time, CAST('1970-01-01 08:00:00' AS datetime))) 
				ORDER BY Time DESC
				) 'RowRank'
	 --,StatAvgVal, StatMaxVal, StatMinVal,KPName,HiddenLegend,*
	  from dataHeader dh
		inner join data d on  d.DataID = dh.DataID
	where 1=1
	and (
		dh.legend like '%used space in tablespace%Database%' or 
		dh.legend like '%total space in tablespace%Database%'
	) 

	) as x
	where RowRank =1
	-- and dataid = 4915
	order by dataid
	
	
select * from (

select dh.dataid,
	 machinename
	,DBName = SUBSTRING(legend, 1,CHARINDEX(' : ', Legend))
	--, CHARINDEX(' : ', Legend) as dbIndex
	,TableName = SUBSTRING(legend, CHARINDEX('tablespace ', Legend)+11,CHARINDEX('(Database', Legend)-CHARINDEX('tablespace ', Legend)-12)
	--,CHARINDEX('tablespace ', Legend) as tableSIndex  
	--,CHARINDEX('(Database', Legend) as tableEIndex  
	--, LastVal
	,legend
	,d.Value
	,thisyear = YEAR(DATEADD(second,Time, CAST('1970-01-01 08:00:00' AS datetime)))
	,thismonth= Month(DATEADD(second,Time, CAST('1970-01-01 08:00:00' AS datetime))) 
	,DATEADD(second,Time, CAST('1970-01-01 08:00:00' AS datetime)) as Time
	, ROW_NUMBER() OVER (
				PARTITION BY 
					dh.dataid
					,YEAR(DATEADD(second,Time, CAST('1970-01-01 08:00:00' AS datetime)))
					, Month(DATEADD(second,Time, CAST('1970-01-01 08:00:00' AS datetime))) 
				ORDER BY Time DESC
				) 'RowRank'
	 --,StatAvgVal, StatMaxVal, StatMinVal,KPName,HiddenLegend,*
	  from ArchiveDataHeader dh
		inner join ArchiveData d on  d.DataID = dh.DataID
	where 1=1
	and (
		dh.legend like '%used space in tablespace%Database%' or 
		dh.legend like '%total space in tablespace%Database%'
	) 

	) as x
	where RowRank =1
	-- and dataid = 4915
	order by dataid;


--[Database]:...tablespace [Table] (Database:[Database]) ^^
--Legend Used Month(MB)
--ISP : used space in tablespace CWMLITE (Database:ISP) ^^MB	16.5625
--Total Size (MB)
--ISP : total space in tablespace CWMLITE (Database:ISP) ^^MB
--USED %
--ISP : % used space in tablespace CWMLITE (Database:ISP) ^^%

--and kpname like '%oracle%'
--and legend like '%database%'
;
*/
*/