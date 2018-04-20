SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		<Foreshow,Slowhand>
-- Date:		2018/4/20
/*
EXEC 	[dbo].[FS_IEC_LegendList]
		,@MachineName = '[ALL]'
*/
-- =============================================
IF NOT EXISTS (SELECT * FROM sysobjects WHERE type = 'P' AND name = 'FS_IEC_LegendList')
	BEGIN
		EXECUTE ('CREATE PROCEDURE dbo.[FS_IEC_LegendList] AS RETURN 1')
	END
GO

ALTER
 PROCEDURE dbo.FS_IEC_LegendList
	@MachineName nvarchar(max) = NULL
	,@DbName nvarchar(max) = NULL
WITH ENCRYPTION 
AS
BEGIN

set nocount on

select 
		 machinename
		,DBName
		,TableName
	 from (
		select 
			 machinename
			,DBName = SUBSTRING(legend, 1,CHARINDEX(' : ', Legend))
			,TableName = SUBSTRING(legend, CHARINDEX('tablespace ', Legend)+11,CHARINDEX('(Database', Legend)-CHARINDEX('tablespace ', Legend)-12)
			 from 
			(
--				select dh.MachineName,dh.Legend
--					 from DataHeader dh
--						where 
--							 (
--								dh.legend like '%used space in tablespace%Database%' 
--							) 
--				UNION ALL
				select dh.MachineName,dh.Legend
					 from ArchiveDataHeader dh
						where 
							 (
								dh.legend like '%used space in tablespace%Database%' 
							) 
						Group by dh.MachineName,Legend
				UNION ALL
				select dh.MachineName,dh.Legend
					 from ArcAvgHourlyDataHeader dh
						where 
							 (
								dh.legend like '%used space in tablespace%Database%' 
							) 
				UNION ALL
				select dh.MachineName,dh.Legend
					 from ArcAvgDailyDataHeader dh
						where 
							 (
								dh.legend like '%used space in tablespace%Database%' 
							) 	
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
	Group by  machinename
		,DBName
		,TableName
	order by MachineName

END
GO

--GRANT EXECUTE ON dbo.FS_IEC_LegendList TO OpsMgrReader
GO

