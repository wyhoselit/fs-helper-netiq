SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		<Foreshow,Slowhand>
-- Date:		2018/4/20
/*
EXEC 	[dbo].[FS_IEC_YearlyMainReport]
		@StartDate = '2017/3/1'
		,@EndDate = '2018/3/31'
		,@MachineName = '[ALL]'
*/
-- =============================================
IF NOT EXISTS (SELECT * FROM sysobjects WHERE type = 'P' AND name = 'FS_IEC_YearlyMainReport')
	BEGIN
		EXECUTE ('CREATE PROCEDURE dbo.[FS_IEC_YearlyMainReport] AS RETURN 1')
	END
GO

ALTER
 PROCEDURE dbo.FS_IEC_YearlyMainReport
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
	MachineName nvarchar(128),
	DbName nvarchar(128),
	TableName nvarchar(128),
	thisYear int,
	thisMonth int,
	GroupName nvarchar(10),
	PercentUsed float,
	MBUsed float,
	TotalSizeMB float,
	LastTime datetime
)
insert into @Report
select 
		 machinename
		,DBName
		,TableName
		,thisYear
		,thisMonth
		--,GroupName = CONCAT(thisYear,'-', LEFT(DATENAME(month, max(time)),3) )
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
--								--and YEAR(DATEADD(second,Time, CAST('1970-01-01 08:00:00' AS datetime))) = @yearfilter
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
	MachineName nvarchar(128),
	DbName nvarchar(128),
	TableName nvarchar(128),
	TotalSizeMB float,
	LastTime datetime
)

insert into @DBSummary
	select  MachineName,
				 DbName, 
				 Tablename,
				TotalSizeMB,LastTime
				  from (
					select MachineName,
								 DbName, 
								 Tablename,
								TotalSizeMB,
								LastTime,
								ROW_NUMBER() 
									Over (Partition by MachineName, DbName,Tablename order by lastTime desc ) as rowno
								 from @Report 
				 ) t
				 where t.rowno =1

				-- select * from @DBSummary
	select 
		*
		,DBTotalSizeMB = (select Sum(TotalSizeMb) from @DBSummary where MachineName = r.MachineName and DbName = r.DbName)
	 from @Report r

END
GO

--GRANT EXECUTE ON dbo.FS_IEC_YearlyMainReport TO OpsMgrReader
GO

