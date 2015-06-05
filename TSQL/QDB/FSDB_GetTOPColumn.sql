SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		<Foreshow,Slowhand>
/*
EXEC [dbo].[FSDB_GetTOPColumn] 
	@FilterLegend ='CPU',
	@ReplaceLegend = 'PROCESSOR Utilization -,CPU^^%'

EXEC [dbo].[FSDB_GetTOPColumn] 
		@FilterLegend ='CPU', 
		@TOPN=2

EXEC [dbo].[FSDB_GetTOPColumn] 
	@FilterLegend ='LDISKSpace', 
	@OStype ='nt',
	@OrderBy = 3
	-- 1: Machine -1: DESC
	-- 2: Legend -2: DESC
	-- 3: Value   -3: DESC
	,@ReplaceLegend = 'Ldsk: , USED^^%'
EXEC [dbo].[FSDB_GetTOPColumn] 
	@FilterLegend ='MemPhysUsage%'
EXEC [dbo].[FSDB_GetTOPColumn] 
	@FilterLegend ='Server Uptime%',
	@OrderBy = 3
EXEC [dbo].[FSDB_GetTOPColumn] 
	@FilterLegend ='LDiskTransfer',
	@ReplaceLegend = 'Ldsk: ,^^xfers/sec'
EXEC [dbo].[FSDB_GetTOPColumn] 
	@FilterLegend ='PingMachine %',
	@FilterExtQuery = 'AND (Legend not LIKE ''PingMachine Response%'')',
	@TimeElapsed = 6000,
	@Orderby =3,
	@ReplaceLegend = 'PingMachine,(,)'
EXEC [dbo].[FSDB_GetTOPColumn] 
	@FilterLegend ='FS Port Check %',
	@Orderby =3,
	@ReplaceLegend = 'FS Port Check , Health'
EXEC [dbo].[FSDB_GetTOPColumn] 
	@FilterLegend ='ServiceDown - %',
	@Orderby =3,
	@ReplaceLegend = 'ServiceDown - ,^^up-down'
			
EXEC [dbo].[FSDB_GetTOPColumn]  @FilterLegend ='CPU', @TOPN=5
exec [dbo].[FSsp_GetTopCPUList] 5
EXEC [dbo].[FSDB_GetTOPColumn] 
	@FilterLegend ='PingMachine %',
	@Orderby =3,
	@FilterExtQuery = 'AND (Legend not LIKE ''PingMachine Response%'')',
	@ReplaceLegend = 'PingMachine ,(,)'

exec [dbo].[FSsp_GetTopPingList]  10, 60
*/		
-- Date:		2015/4/15
-- =============================================

IF NOT EXISTS (SELECT * FROM sysobjects WHERE type = 'P' AND name = 'FSDB_GetTOPColumn')
	BEGIN
		EXECUTE ('CREATE PROCEDURE dbo.[FSDB_GetTOPColumn] AS RETURN 1')
	END
GO

ALTER
 PROCEDURE dbo.FSDB_GetTOPColumn
	@TOPN int = 10,
	@OrderBy int = -3,
	@FilterLegend nvarchar(max) = 'CPU',
	@OStype varchar(10) ='',
	@TimeElapsed int = 0,
	@ReplaceLegend nvarchar(max) = '',
	@FilterExtQuery nvarchar(max) = ''
--WITH ENCRYPTION 
AS
BEGIN
set nocount on

	Declare @FilterOSType nvarchar(200)
	Declare @FilterLegendLike nvarchar(max)

	-- Alias Define
	SET @FilterLegendLike = 
		CASE @FilterLegend
			when 'CPU' THEN 'AND LEGEND LIKE ''PROCESSOR Utilization - Overall%''' 
			when 'LDiskSpace' THEN 'AND LEGEND LIKE ''Ldsk:%USED%[%]''' 
			when 'LDiskTransfer' THEN 'AND LEGEND LIKE ''Ldsk: %xfers/sec''' 
		ELSE 'AND LEGEND LIKE '''+ @FilterLegend +''''
	END
	
	-- Define OS Filter
	SET @FilterOSType = CASE @OStype
		WHEN 'nt' THEN ' And o.TypeID IN (2) '
		WHEN 'unix' THEN ' And TypeID IN (16) '
		WHEN 'all' THEN ' And  TYPEID in (2,16) '
		ELSE ''
		END

	DECLARE @OrderSQL nvarchar(500)
	SET @OrderSQL = CASE ABS(@OrderBy)
			WHEN 1 THEN 
					' ORDER BY MachineName '
			WHEN 2 THEN 
					' ORDER BY Legend ' 
			WHEN 4 THEN 
					' ORDER BY dh.ModificationTime ' 
			ELSE
					' ORDER BY LastVal ' 
			END 
	SET @OrderSQL = @OrderSQL  + CASE WHEN @OrderBy > 0 THEN ' ASC'
						ELSE ' DESC'
						END
	SET @OrderSQL = @OrderSQL  + ', dh.ModificationTime DESC'
	DECLARE @FilterTimeLimit nvarchar(200)
	SET @FilterTimeLimit = ''

	if(@TimeElapsed > 0) 
		BEGIN
			Set @TimeElapsed = datediff(s,'1970-01-01 8:0:0',GETDATE()) - (60*@TimeElapsed)
			set @FilterTimeLimit =  ' AND (dh.ModificationTime >= ' + CAST(@TimeElapsed AS VARCHAR(10)) + ') '
		END

DECLARE  @SQLColumn     NVARCHAR(MAX), 
         @Loop    INT
 
SET @SQLColumn = '' 
SET @Loop = 1 
 

WHILE @Loop <= @TOPN 
  BEGIN 
	if(@Loop > 1) SET @SQLColumn = @SQLColumn + ', '
    SELECT @SQLColumn = @SQLColumn +'
						[Machine-' + CAST(@Loop AS VARCHAR(10)) + '] = 
						 ISNULL( MAX(CASE WHEN RowId= ' + CAST(@Loop AS VARCHAR(10)) + ' THEN MachineName END) ,'''')  , '
	SELECT @SQLColumn = @SQLColumn +'[Legend-' + CAST(@Loop AS VARCHAR(10)) + '] = 
						ISNULL( MAX(CASE WHEN RowId= ' + CAST(@Loop AS VARCHAR(10)) + ' THEN dbo.[FSDB_Replace_ALL](Legend,''' + @ReplaceLegend +''','','') END)  ,'''') , '
	SELECT @SQLColumn = @SQLColumn +'[Value-' + CAST(@Loop AS VARCHAR(10)) + '] = 
						ISNULL(CAST(  SUM(CASE WHEN RowId= ' + CAST(@Loop AS VARCHAR(10)) + ' THEN LastVal END) AS VARCHAR(100)) ,'''') , '
    SELECT @SQLColumn = @SQLColumn +'[UpdateAtMins-' + CAST(@Loop AS VARCHAR(10)) + '] = 
						ISNULL(CAST(  SUM(CASE WHEN RowId= ' + CAST(@Loop AS VARCHAR(10)) + ' THEN (datediff(s,''1970-01-01 8:0:0'', GetDate() ) - ModificationTime)/60 END) AS VARCHAR(100)) ,'''')  '
    SET @Loop = @Loop + 1 
  END 

  print @SQLColumn
	DECLARE @TSQL nvarchar(max)

	SET @TSQL = N'
	SELECT 
		:@SQLColumn:
	FROM
	(SELECT [ObjectName] = o.Name,dh.MachineName ,dh.Legend, dh.LastVal ,dh.ModificationTime
	, [RowId] = row_number() over ( :OrderSQL: ) 
		FROM DATAHEADER dh
		JOIN object o on 
			o.objid = dh.MCMachineObjID  
			AND NOT (
				TypeID in (2,16) AND
				 (o.Status & 0x40 = 0x40) AND (o.Status & 0x08000000 = 0)
				 )
		 JOIN [Job] j on
			j.JobID = dh.JobID AND j.Status&0xFF =1
			:FILTEROSTYPE:
		WHERE 1=1
		 :FilterLegendLike:
		 :FilterTimeLimit:
		 :FilterExtQuery:
		 ) dt
		';


	SET @TSQL = REPLACE(@TSQL, ':FILTEROSTYPE:', @FilterOSType)
	SET @TSQL = REPLACE(@TSQL, ':FilterLegendLike:', @FilterLegendLike)
	SET @TSQL = REPLACE(@TSQL, ':FilterExtQuery:', @FilterExtQuery)
	SET @TSQL = REPLACE(@TSQL, ':FilterTimeLimit:', @FilterTimeLimit)
	SET @TSQL = REPLACE(@TSQL, ':ORDERSQL:', @OrderSQL)
	SET @TSQL = REPLACE(@TSQL, ':@SQLColumn:', @SQLColumn)
--print @TSQL
		EXEC (@TSQL)
END
