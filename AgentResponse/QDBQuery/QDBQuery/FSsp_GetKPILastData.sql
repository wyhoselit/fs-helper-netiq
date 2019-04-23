USE [QDB]
GO

/****** Object:  StoredProcedure [dbo].[FSsp_GetKPILastData]    Script Date: 2017/9/21 下午 04:07:58 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO





-- =============================================
-- Author:		<Neo.Hung> <Ming_Li>
-- Create date: <2014/09/10>
-- Modified date: <2014/09/17>
-- Description:	<Status Dashboard for AM query - Query QDB to get top N Ping Machine list (0/100)>
-- Version:		<2.1.0>
-- Note:	* add disconnect status filter.
--			* add last time filter.
-- sp input:	<Number of item collect>	: top 10 item
--				<Time Elapsed>				: last 60 mins
-- =============================================
CREATE PROCEDURE [dbo].[FSsp_GetKPILastData]
	(
	@MachineGroup varchar(max),
	@KPName varchar(max),
	@Legend varchar(max),
	@Comparison varchar(10),
	@TimeElaspe	varchar(20)
	)
-- WITH ENCRYPTION -- sp?蹎? -- 
AS
BEGIN
	SET NOCOUNT ON;

	-------------------------------  ?堆??鈭亙眺 dataheader ??sql 
	Declare @SQL varchar(max)
	Declare @where varchar(max)
	Declare @ckState varchar(max)

	-- Set @ckState = ' And (MCMachineObjID not in (select objid from object WHERE (TypeID = 2 OR TypeID = 16)  AND (Status & 0x40 = 0x40) AND (Status & 0x08000000 = 0)))'

	Set @MachineGroup = '%'+@MachineGroup+'%'
	Set @KPName = '%'+@KPName+'%'
	Set @Legend = '%'+@Legend+'%'
	Set @TimeElaspe = (60*@TimeElaspe)
	if @Comparison = 1
		Set @Comparison = '>';
	else if @Comparison = 2
		Set @Comparison = '<';
	else if @Comparison = 3
		Set @Comparison = '=';

	SET @where = ''

	-- QUERY DATAHEADER
	SET @SQL = 'select JobID, MachineName, Legend, KPName as JobName, LastVal, 
				dateadd(s,ModificationTime,''1970-01-01 8:0:0'') as LastUpDate, 
				(DATEDIFF(s, ''19700101 8:0:0'', GETDATE()) - ModificationTime)/60 as LostTimeMin 
				from [QDB].[DBO].[DataHeader] where KPName like '''+@KPName+''' and Legend like '''+@Legend+''' 
				and MachineName like '''+@MachineGroup+''' and (DATEDIFF(s, ''19700101 8:0:0'', GETDATE()) - ModificationTime) '+@Comparison+' '+@TimeElaspe+' 
				Order by LastUpDate Desc'

	-- SET THE KEYWORD

	EXECUTE(@SQL)


END

-----------------------------------------------------------------------------




GO

