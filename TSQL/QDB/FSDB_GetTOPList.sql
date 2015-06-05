SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		<Foreshow,Slowhand>
/*
EXEC [dbo].[FSDB_GetTOPList] @FilterLegend ='CPU'
EXEC [dbo].[FSDB_GetTOPList] @FilterLegend ='LDISKSpace', @OStype ='nt'	
EXEC [dbo].[FSDB_GetTOPList] @FilterLegend ='PROCESSOR Utilization - %'
*/		

-- Date:		2015/4/15
-- =============================================

IF NOT EXISTS (SELECT * FROM sysobjects WHERE type = 'P' AND name = 'FSDB_GetTOPList')
	BEGIN
		EXECUTE ('CREATE PROCEDURE dbo.[FSDB_GetTOPList] AS RETURN 1')
	END
GO

ALTER
 PROCEDURE dbo.FSDB_GetTOPList
	@TOPN int = 10,
	@OrderBy int = -4,
	@FilterLegend nvarchar(max) = 'CPU',
	@OStype varchar(10) =''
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
		ELSE 'AND LEGEND LIKE '''+ @FilterLegend +''''
	END

print '@FilterLegendLike: ' 
print @FilterLegendLike

	-- Define OS Filter
	SET @FilterOSType = CASE @OStype
		WHEN 'nt' THEN ' And o.TypeID IN (2) '
		WHEN 'unix' THEN ' And TypeID IN (16) '
		WHEN 'all' THEN ' And  TYPEID in (2,16) '
		ELSE ''
		END
print @FilterOSType

	DECLARE @OrderSQL nvarchar(500)
	SET @OrderSQL = CASE ABS(@OrderBy)
			WHEN 1 THEN  ' ORDER BY Name ' +
					CASE WHEN @OrderBy > 0 THEN ' ASC '
						ELSE ' DESC '
						END
			WHEN 2 THEN 
					' ORDER BY MachineName ' +
				CASE WHEN @OrderBy > 0 THEN ' ASC '
						ELSE ' DESC '
						END
			WHEN 3 THEN 
					' ORDER BY Legend ' +
				CASE WHEN @OrderBy > 0 THEN ' ASC '
						ELSE ' DESC '
						END
			WHEN 4 THEN 
					' ORDER BY LastVal ' +
				CASE WHEN @OrderBy > 0 THEN ' ASC'
						ELSE ' DESC'
						END
			END 
	
	print @OrderSQL



	DECLARE @TSQL nvarchar(max)

	SET @TSQL = N'
	SELECT 
		*
	FROM
	(SELECT [ObjectName] = o.Name,dh.MachineName ,dh.Legend, dh.LastVal 
	, row_number() over ( :OrderSQL: ) as Row
		FROM DATAHEADER dh
		JOIN object o on 
			o.objid = dh.MCMachineObjID  
			AND ((o.Status & 0x40 = 0x40) AND (o.Status & 0x08000000 = 0))
			:FILTEROSTYPE:
		WHERE 1=1
		 :FilterLegendLike:
		 ) dt
		 
		';


	SET @TSQL = REPLACE(@TSQL, ':FILTEROSTYPE:', @FilterOSType)
	SET @TSQL = REPLACE(@TSQL, ':FilterLegendLike:', @FilterLegendLike)
	SET @TSQL = REPLACE(@TSQL, ':ORDERSQL:', @OrderSQL)

print @TSQL

		EXEC (@TSQL)
END
