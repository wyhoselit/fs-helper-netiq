SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		<Foreshow,Slowhand>
-- Date:		2018/4/20
/*
select * from sys.syslanguages

EXEC 	[dbo].[FS_IEC_YearlyDiffReport]
		@StartDate = '2017/3/1'
		,@EndDate = '2018/3/31'
		,@MachineName = '[ALL]'
*/
-- =============================================
IF NOT EXISTS (SELECT * FROM sysobjects WHERE type = 'P' AND name = 'FS_IEC_YearlyDiffReport')
	BEGIN
		EXECUTE ('CREATE PROCEDURE dbo.[FS_IEC_YearlyDiffReport] AS RETURN 1')
	END
GO

ALTER
 PROCEDURE dbo.FS_IEC_YearlyDiffReport
	@StartDate datetime,
	@EndDate datetime = NULL,
	@MachineName nvarchar(max) = NULL
WITH ENCRYPTION 
AS
BEGIN

set nocount on
SET LANGUAGE us_english;
	-- comment: sp_password 
	if @EndDate is null set @EndDate = GETDATE()

	Declare @TimeZoneOffset int
	SELECT @TimeZoneOffset = DATEDIFF(MINUTE,GetDate(),GetUTCDate());
	Declare @localZoneOffset int
	SELECT @localZoneOffset = DATEDIFF(MINUTE,GetUTCDate(),GetDate());

	declare @fromunix bigint, @tounix bigint

	set @fromunix =  DATEDIFF(second, '1970/01/01 00:00:00', @StartDate)
	set @tounix = DATEDIFF(second, '1970/01/01 00:00:00', @EndDate)
	
Declare @Report Table
(
	HostName nvarchar(128),
	[Database] nvarchar(128),
	[Table] nvarchar(128),
	thisYear int,
	thisMonth int,
	GroupName nvarchar(50),
	PercentUsed float,
	MBUsed float,
	TotalSizeMB float,
	LastTime datetime
)

--SET LANGUAGE English;


insert into @Report
select 
		 machinename
		,DBName
		,TableName
		,thisYear
		,thisMonth
		,GroupName = CONCAT(thisYear,'-', FORMAT( max(time),'MMM') )
		,[PercentUsed] = ISNULL( avg( case when legend like '%: %% used space%' THEN AvgValue END) ,0)  
		,[MBUsed] = ISNULL( avg(case when legend like '% : used space%MB' THEN AvgValue END)  ,0)  
		,[TotalSizeMB] = ISNULL( avg(case when legend like '%total space%' THEN AvgValue END) ,0)  
		,LastTime = max(Time) 
	 from (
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
-- Data: 2017/12/13~2018/03/13 15:52:28
--ArchiveData: 2017/12/11 ~ 2018/03/13 15:52:28
--				select dh.MachineName,dh.Legend, avgValue = avg(d.Value),MinValue = min(d.Value),MaxValue = max(d.Value), [Time]= max(DATEADD(second,Time, CAST('1970-01-01 08:00:00' AS datetime)))
--					 from DataHeader dh
--						inner join data d on d.DataID = dh.DataID
--								and time between @fromunix and @tounix
								--and YEAR(DATEADD(second,Time, CAST('1970-01-01 08:00:00' AS datetime))) = @yearfilter
--						where 
--							 (
--								dh.legend like '%used space in tablespace%Database%' 
--								or dh.legend like '%total space in tablespace%Database%'
--							) 
--						Group by dh.MachineName,Legend, CAST(DATEADD(second,Time, CAST('1970-01-01 08:00:00' AS datetime)) AS DATE)
--				UNION ALL
				select dh.MachineName,dh.Legend,  avgValue = avg(d.Value),MinValue = min(d.Value),MaxValue = max(d.Value), [Time]= max(DATEADD(second,Time, CAST('1970-01-01 08:00:00' AS datetime)))
					 from ArchiveDataHeader dh
						inner join ArchiveData d on d.DataID = dh.DataID
								and time between @fromunix and @tounix
								--and  YEAR(DATEADD(second,Time, CAST('1970-01-01 08:00:00' AS datetime))) = @yearfilter
						where 
							 (
								dh.legend like '%used space in tablespace%Database%' 
								or dh.legend like '%total space in tablespace%Database%'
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
								dh.legend like '%used space in tablespace%Database%' 
								or dh.legend like '%total space in tablespace%Database%'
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
								dh.legend like '%used space in tablespace%Database%' 
								or dh.legend like '%total space in tablespace%Database%'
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
	Group by  machinename
		,DBName
		,TableName
		,thisYear
		,thisMonth
	order by MachineName, thisyear,thismonth

	Declare @DBSummary Table
(
	HostName nvarchar(128),
	[Database] nvarchar(128),
	[Table] nvarchar(128),
	TotalSizeMB float,
	LastTime datetime
)

insert into @DBSummary
	select  HostName,
				 [Database], 
				 [Table],
				TotalSizeMB,LastTime
				  from (
					select HostName,
								 [Database], 
								 [Table],
								TotalSizeMB,
								LastTime,
								ROW_NUMBER() 
									Over (Partition by Hostname, [Database],[Table] order by lastTime desc ) as rowno
								 from @Report 
				 ) t
				 where t.rowno =1

				-- select * from @DBSummary

--select * from @Report where MachineName = 'MIDDB01' and dbname = 'MW1 ' and TableName = 'SYSAUX' and thisYear = 2017 and thismonth=12

	select 
		*
		,GrowthSizeMB = r.MBUsed - isnull( (select sum(MBUsed) From @Report 
																		where HostName = r.HostName and [Database] = r.[Database] and [Table] = r.[Table]
																			and thisYear = YEAR(Dateadd(month,-1,r.LastTime)) and thisMonth = Month(Dateadd(month,-1,r.LastTime)) )
																			,r.MBUsed)
--		,PreMonth = (select sum(MBUsed) From @Report 
--																		where
--																			 MachineName = r.MachineName 
--																			and DbName = r.DbName 
--																			and TableName = r.TableName
--																			and thisYear = YEAR(Dateadd(month,-1,r.LastTime)) 
--																			and thisMonth = Month(Dateadd(month,-1,r.LastTime))
--																			)
--		,PreYear = YEAR(Dateadd(month,-1,LastTime)) 
--		,PreMonth = Month(Dateadd(month,-1,LastTime))
		,DBTotalSizeMB = (select Sum(TotalSizeMb) from @DBSummary where HostName = r.HostName and [Database] = r.[Database])
	 from @Report r

END
GO

--GRANT EXECUTE ON dbo.FS_IEC_YearlyDiffReport TO OpsMgrReader
GO

