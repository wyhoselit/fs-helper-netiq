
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
-- Modified date: <2019/04/26>
-- Modified date: <2019/05/22>
-- Description:	<Get Last UpdateData>
-- Version:		<2019.04.26001>
/*
EXEC         [dbo].[FSsp_GetKPILastData] 
                @MachineName =  'VM88N' -- 預設：全部 
               ,@KPName =  'PICRD' -- 預設：全部 ,多筆範例: 'PICRD,PICRD2'
               ,@KPNameExclude =  'PICRD' -- 預設：全部 ,多筆範例: 'PICRD,PICRD2'
               ,@Legend =  'm.ibon' -- 預設：全部 
                ,@Comparison = '>' -- 預設 >（大於）   大於= '1' or '>' , 小於 = '2' or '<' ,  等於 = '3' or '=' 
               ,@TimeElaspe    =  60  -- 分鐘  預設：60分鐘 
               ,@jobStatusInclude ='Running'  -- 預設：All ,多筆範例: 'Running,Stopped,Error,Unknown' ( 'All', 'Running', 'Pending', 'Stopped','Closed', 'Error','Unknown') 
			   ,@jobStatusExclude='Closed' -- 預設：不排除, 多筆範例: 'Stopped,Closed' (Running, Pending, Stopped,Closed,Error,Unknown) 
               ,@jobIdExclude= null -- 預設：不排除, 多筆範例: '1,2,3'
*/

-- =============================================

IF OBJECT_ID ( N'dbo.FSsp_ParseText2Table', N'TF' ) IS NOT NULL 

    DROP Function dbo.FSsp_ParseText2Table;

GO

SET QUOTED_IDENTIFIER OFF 

GO

SET ANSI_NULLS OFF 

GO

create   function dbo.FSsp_ParseText2Table 

 (

 @p_SourceText  varchar(8000)

 ,@p_Delimeter varchar(100) = ',' --default to comma delimited.

 )

RETURNS @retTable TABLE 

 (

  Position  int identity(1,1)

 ,Int_Value int 

 ,Num_value Numeric(18,3)

 ,txt_value varchar(2000)

 )

AS

/*

********************************************************************************

Purpose: Parse values from a delimited string

  & return the result as an indexed table

Copyright 1996, 1997, 2000, 2003 Clayton Groom (Clayton_Groom@hotmail.com)

Posted to the public domain Aug, 2004

06-17-03 Rewritten as SQL 2000 function.

 Reworked to allow for delimiters > 1 character in length 

 and to convert Text values to numbers

********************************************************************************

*/

BEGIN

 DECLARE @w_Continue  int

  ,@w_StartPos  int

  ,@w_Length  int

  ,@w_Delimeter_pos int

  ,@w_tmp_int  int

  ,@w_tmp_num  numeric(18,3)

  ,@w_tmp_txt   varchar(2000)

  ,@w_Delimeter_Len tinyint

 if len(@p_SourceText) = 0

 begin

  SET  @w_Continue = 0 -- force early exit

 end 

 else

 begin

 -- parse the original @p_SourceText array into a temp table

  SET  @w_Continue = 1

  SET @w_StartPos = 1

  SET @p_SourceText = RTRIM( LTRIM( @p_SourceText))

  SET @w_Length   = DATALENGTH( RTRIM( LTRIM( @p_SourceText)))

  SET @w_Delimeter_Len = len(@p_Delimeter)

 end

 WHILE @w_Continue = 1

 BEGIN

  SET @w_Delimeter_pos = CHARINDEX( @p_Delimeter

      ,(SUBSTRING( @p_SourceText, @w_StartPos

      ,((@w_Length - @w_StartPos) + @w_Delimeter_Len)))

      )

 

  IF @w_Delimeter_pos > 0  -- delimeter(s) found, get the value

  BEGIN

   SET @w_tmp_txt = LTRIM(RTRIM( SUBSTRING( @p_SourceText, @w_StartPos 

        ,(@w_Delimeter_pos - 1)) ))

   if isnumeric(@w_tmp_txt) = 1

   begin

    set @w_tmp_int = cast( cast(@w_tmp_txt as numeric) as int)

    set @w_tmp_num = cast( @w_tmp_txt as numeric(18,3))

   end

   else

   begin

    set @w_tmp_int =  null

    set @w_tmp_num =  null

   end

   SET @w_StartPos = @w_Delimeter_pos + @w_StartPos + (@w_Delimeter_Len- 1)

  END

  ELSE -- No more delimeters, get last value

  BEGIN

   SET @w_tmp_txt = LTRIM(RTRIM( SUBSTRING( @p_SourceText, @w_StartPos 

      ,((@w_Length - @w_StartPos) + @w_Delimeter_Len)) ))

   if isnumeric(@w_tmp_txt) = 1

   begin

    set @w_tmp_int = cast( cast(@w_tmp_txt as numeric) as int)

    set @w_tmp_num = cast( @w_tmp_txt as numeric(18,3))

   end

   else

   begin

    set @w_tmp_int =  null

    set @w_tmp_num =  null

   end

   SELECT @w_Continue = 0

  END

  INSERT INTO @retTable VALUES( @w_tmp_int, @w_tmp_num, @w_tmp_txt )

 END

RETURN

END

GO


IF NOT EXISTS (SELECT * FROM sysobjects WHERE type = 'P' AND name = 'FSsp_GetKPILastData')
        BEGIN
		      EXECUTE ('CREATE PROCEDURE dbo.FSsp_GetKPILastData AS RETURN 1')
        END
GO

ALTER
 PROCEDURE dbo.FSsp_GetKPILastData
	@MachineName varchar(max) = NULL,
	@KPName varchar(max) = NULL,
	@KPNameExclude varchar(max) = NULL,
	@Legend varchar(max) = NULL,
	@Comparison varchar(10) ='>',
	@TimeElaspe	varchar(20) = 60,
	@jobStatusInclude varchar(255) = NULL,
	@jobStatusExclude varchar(255) = NULL,
	@JobIdExclude varchar(255) = NULL
-- WITH ENCRYPTION -- sp?蹎? -- 
AS
BEGIN
	SET NOCOUNT ON;
	

	if(@KPName = '') set @KPName = '[all]'
	Declare @TempData Table
	(
		[DataId] [int]
		,[JobID] [int] 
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
		select 
			dh.DataID
			, j.JobID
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
						Else 'Unknown'
					End
			
			,LastRunTime = dateadd(s,j.LastRunTime,'1970-01-01 8:0:0') 
			,DataLastTime = dateadd(s, (select top 1 Time From data where dataid = dh.DataID)	,'1970-01-01 8:0:0') 	
		--	,DataAgeMin  = (DATEDIFF(s, '19700101 8:0:0', GETDATE()) - (select top 1 Time From data where dataid = dh.DataID))/60 
			from [DataHeader] dh 
						join Job j on j.JobID = dh.JobID 
						inner join (select txt_value from dbo.FSsp_ParseText2Table( @KPName, ',')
						) ki
						ON (dh.KPName like '%'+ki.txt_value+'%'
												or @KPName is null 
												or @KPName ='[all]'
												)
						

			where
					(
						@MachineName is null
						OR  @MachineName = ''
						OR dh.MachineName like '%' + @MachineName +'%'
					)
					AND
					(
						@Legend is null
						OR  @Legend = ''
						OR dh.Legend like '%' + @Legend +'%'
					)
					and (@JobIdExclude is null or @JobIdExclude ='' or  dh.JobID not in (select Int_Value from dbo.FSsp_ParseText2Table( @JobIdExclude,',')))


	if not (@KPNameExclude is null  or @KPNameExclude = '')
	begin
		delete from @TempData where DataId in (
		select dh.DataId from @TempData dh
		inner join (select txt_value from dbo.FSsp_ParseText2Table( @KPNameExclude, ',')
							) kx
							ON dh.KPName like '%'+kx.txt_value+'%' 
													)
	End

	if @Comparison = '2' or @Comparison = '<'
		Begin
			select 
				JobID,MachineName,Legend,KPName,LastVal,LastUpDate,LostTimeMin,JobStatus
				--,JobStatusId,LastRunTime,DataLastTime	,DataAgeMin  =DATEDIFF(n,DataLastTime,GETDATE())  
			 from @TempData
				where LostTimeMin < @TimeElaspe
							and (@jobStatusInclude is null or @jobStatusInclude ='' or   CHARINDEX('All',@jobStatusInclude) > 0 or  JobStatus in (select txt_value from dbo.FSsp_ParseText2Table( @jobStatusInclude,',')))
							and (@jobStatusExclude is null or @jobStatusExclude ='' or  JobStatus not in (select txt_value from dbo.FSsp_ParseText2Table( @jobStatusExclude,',')))
				order by LostTimeMin desc, JobStatus
		End
	else if @Comparison = '3' or @Comparison = '='
		Begin
			select
				JobID,MachineName,Legend,KPName,LastVal,LastUpDate,LostTimeMin,JobStatus
				--,JobStatusId,LastRunTime,DataLastTime	,DataAgeMin  =DATEDIFF(n,DataLastTime,GETDATE())  
			 	 from @TempData
				 where LostTimeMin = @TimeElaspe
							and (@jobStatusInclude is null or @jobStatusInclude ='' or   CHARINDEX('All',@jobStatusInclude) > 0 or  JobStatus in (select txt_value from dbo.FSsp_ParseText2Table( @jobStatusInclude,',')))
							and (@jobStatusExclude is null or @jobStatusExclude ='' or  JobStatus not in (select txt_value from dbo.FSsp_ParseText2Table( @jobStatusExclude,',')))
				order by LostTimeMin desc, JobStatus
		End
	else --@Comparison = 1 or @comparison = '>'
  		Begin 
			select
			 JobID,MachineName,Legend,KPName,LastVal,LastUpDate,LostTimeMin,JobStatus
				--,JobStatusId,LastRunTime,DataLastTime	,DataAgeMin  =DATEDIFF(n,DataLastTime,GETDATE())  
			  from @TempData
			  where LostTimeMin > @TimeElaspe
							and (@jobStatusInclude is null or @jobStatusInclude ='' or   CHARINDEX('All',@jobStatusInclude) > 0 or  JobStatus in (select txt_value from dbo.FSsp_ParseText2Table( @jobStatusInclude,',')))
							and (@jobStatusExclude is null or @jobStatusExclude ='' or  JobStatus not in (select txt_value from dbo.FSsp_ParseText2Table( @jobStatusExclude,',')))
				order by LostTimeMin desc, JobStatus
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


