
/****** Object:  StoredProcedure [dbo].[FSsp_GetKPILastData]    Script Date: 2017/9/21 下午 04:07:58 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		<Slowhand> <Neo.Hung> <Ming_Li>
-- Create date: <2014/09/10>
-- Modified date: <2014/09/17>
-- Modified date: <2019/04/24>
-- Description:	<Get Last UpdateData>
-- Version:		<2019.04.24001>
/*
EXEC         [dbo].[FSsp_GetKPILastData]
                @MachineName =  'VM88N'
				,@Comparison = '>'
									 -- '1','>', '2','<' , '3'.'='
               ,@TimeElaspe	= 231820
			   ,@jobStatus = 'Running' 
				  -- Note: 'Running', 'Pending', 'Stopped','Closed', 'Error','Unkown'				
			   ,@KPName =  'PICRD' 
                ,@Legend =  'm.ibon'   
               
*/


-- =============================================

IF NOT EXISTS (SELECT * FROM sysobjects WHERE type = 'P' AND name = 'FSsp_GetKPILastData')
        BEGIN
		      EXECUTE ('CREATE PROCEDURE dbo.FSsp_GetKPILastData AS RETURN 1')
        END
GO

ALTER
 PROCEDURE dbo.FSsp_GetKPILastData
	@MachineName varchar(max) = NULL,
	@KPName varchar(max) = NULL,
	@Legend varchar(max) = NULL,
	@Comparison varchar(10) =1,
	@TimeElaspe	varchar(20) = 60,
	@jobStatus varchar(255) = 'Running'
-- WITH ENCRYPTION -- sp?蹎? -- 
AS
BEGIN
	SET NOCOUNT ON;
	
	Declare @TempData Table
	(
		[JobID] [int] 
		,[MachineName] [varchar](128)
		,[Legend] [varchar](128)
		,[KPName] [varchar](256) 
		,[LastVal] [float]
		,LastUpDate Datetime
		,LostTimeMin float
		,JobStatusId int
		,JobStatus [varchar](128)
		,LastRunTime Datetime
		,DataLastTime Datetime
		--,DataAgeMin Datetime
	)
	  insert into @TempData
		select j.JobID
			,MachineName
			,Legend
			, KPName as JobName
			, LastVal
			,LastUpDate = dateadd(s,dh.ModificationTime,'1970-01-01 8:0:0') 
			, LostTimeMin  = (DATEDIFF(s, '19700101 8:0:0', GETDATE()) - dh.ModificationTime)/60 
	
			,JobStatusId = j.Status
			,JobStatus = Case
						When (j.Status & 0x1 > 0)  Then 'Running'
						When  (j.Status & 0x2 > 0 OR j.Status & 0x8 > 0 OR j.Status & 0x20 > 0 OR j.Status & 0x100 > 0)  Then 'Pending'
						When (j.Status & 0x4 > 0 OR j.Status & 0x40 > 0)  Then 'Stopped'
						When (j.Status & 0x10 > 0)  Then 'Closed'
						WHen (j.Status & 0x80 > 0)  then 'Error'
						Else 'Unkown'
					End
			
			,LastRunTime = dateadd(s,j.LastRunTime,'1970-01-01 8:0:0') 
			,DataLastTime = dateadd(s, (select top 1 Time From data where dataid = dh.DataID)	,'1970-01-01 8:0:0') 	
		--	,DataAgeMin  = (DATEDIFF(s, '19700101 8:0:0', GETDATE()) - (select top 1 Time From data where dataid = dh.DataID))/60 
			from [DataHeader] dh 
						join Job j on j.JobID = dh.JobID 
			where
					(
						@MachineName is null
						OR  @MachineName = ''
						OR dh.MachineName like '%' + @MachineName +'%'
					)
					AND
					(
						@KPName is null
						OR  @KPName = ''
						OR dh.KPName like '%' + @KPName +'%'
					)
					AND
					(
						@Legend is null
						OR  @Legend = ''
						OR dh.Legend like '%' + @Legend +'%'
					)

	if @Comparison = '2' or @Comparison = '<'
		Begin
			select 
				JobID,MachineName,Legend,KPName,LastVal,LastUpDate,LostTimeMin,JobStatus
				--,JobStatusId,LastRunTime,DataLastTime	,DataAgeMin  =DATEDIFF(n,DataLastTime,GETDATE())  
			 from @TempData
				where LostTimeMin < @TimeElaspe
							and JobStatus = @jobStatus
		End
	else if @Comparison = '3' or @Comparison = '='
		Begin
			select
				JobID,MachineName,Legend,KPName,LastVal,LastUpDate,LostTimeMin,JobStatus
				--,JobStatusId,LastRunTime,DataLastTime	,DataAgeMin  =DATEDIFF(n,DataLastTime,GETDATE())  
			 	 from @TempData
				 where LostTimeMin = @TimeElaspe
							and JobStatus = @jobStatus
		End
	else --@Comparison = 1 or @comparison = '>'
  		Begin 
			select
			 JobID,MachineName,Legend,KPName,LastVal,LastUpDate,LostTimeMin,JobStatus
				--,JobStatusId,LastRunTime,DataLastTime	,DataAgeMin  =DATEDIFF(n,DataLastTime,GETDATE())  
			  from @TempData
			  where LostTimeMin > @TimeElaspe
							and JobStatus = @jobStatus
		End


/*
and (@ObjectName is NULL OR 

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
				from [DBO].[DataHeader] where KPName like '''+@KPName+''' and Legend like '''+@Legend+''' 
				and MachineName like '''+@MachineGroup+''' and (DATEDIFF(s, ''19700101 8:0:0'', GETDATE()) - ModificationTime) '+@Comparison+' '+@TimeElaspe+' 
				Order by LastUpDate Desc'

	-- SET THE KEYWORD

	EXECUTE(@SQL)

	*/
END

-----------------------------------------------------------------------------




GO


--GRANT EXECUTE ON dbo.FSsp_GetKPILastData TO netiq
--GO


