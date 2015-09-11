SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		<Foreshow,Slowhand>
/*
EXEC [dbo].[FSDB_GetEventsList] @ServerName ='', @Status='Open', @JobName = '', @AgeMinutes =0
EXEC [dbo].[FSDB_GetEventsList] @ServerName ='',  @JobName = 'SQL_%', @Status='Open', @AgeMinutes =0
EXEC [dbo].[FSDB_GetEventsList]  @ServerName ='', @JobName = '', @AgeMinutes =0
EXEC [dbo].[FSDB_GetEventsList]  @ServerName ='', @JobName = 'NT_CpuLoaded', @AgeMinutes =0
EXEC [dbo].[FSDB_GetEventsList]  @ServerName ='', @Status='Closed', @JobName = 'NT_CpuLoaded', @AgeMinutes =0
EXEC [dbo].[FSDB_GetEventsList]  @ServerName ='', @Status='Closed', @JobName = 'NT_CpuLoaded', @AgeMinutes =15
*/		

-- Date:		2015/9/11
-- ============================================

IF NOT EXISTS (SELECT * FROM sysobjects WHERE type = 'P' AND name = 'FSDB_GetEventsList')
	BEGIN
		EXECUTE ('CREATE PROCEDURE dbo.[FSDB_GetEventsList] AS RETURN 1')
	END
GO

ALTER
 PROCEDURE dbo.FSDB_GetEventsList
	@ServerName nvarchar(max) = '',
	@JobName nvarchar(max) = '',
	@Status nvarchar(10) = 'All',
	@AgeMinutes int = 60
--WITH ENCRYPTION 
AS
BEGIN
set nocount on

	select   
		ServerName, 
		JobName = ModKSName, 
		Status,
		ShortEventMessage,
		LongEventMessage,
		LastOccurrenceTime,
		AgeMinute = DATEDIFF(MINUTE, LastOccurrenceTime,GETDATE() )
     from vEvent
    where 
		 (@ServerName is NULL OR
			@ServerName = '' OR
			ServerName = @ServerName)
	AND
		( @JobName is NULL OR @JobName = '' OR
			ModKSName like LTRIM(RTRIM(@JobName)) 
		)
	AND
		( @Status is NULL OR @Status = '' OR @Status ='All' OR
			Status = @Status 
		)
	AND ( @AgeMinutes <= 0 OR @AgeMinutes is NULL OR
	DATEDIFF(MINUTE, LastOccurrenceTime,GETDATE() ) <= @AgeMinutes
	)

END
