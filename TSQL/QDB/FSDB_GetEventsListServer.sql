SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		<Foreshow,Slowhand>
/*
EXEC [dbo].[FSDB_GetEventsListServer] @ServerName ='', @Status='Open', @JobName = '', @AgeMinutes =0
EXEC [dbo].[FSDB_GetEventsListServer] @ServerName ='',  @JobName = 'SQL_%', @Status='Open', @AgeMinutes =0
EXEC [dbo].[FSDB_GetEventsListServer]  @ServerName ='', @JobName = '', @AgeMinutes =0
EXEC [dbo].[FSDB_GetEventsListServer]  @ServerName ='', @JobName = 'NT_CpuLoaded', @AgeMinutes =0
EXEC [dbo].[FSDB_GetEventsListServer]  @ServerName ='', @Status='Closed', @JobName = 'NT_CpuLoaded', @AgeMinutes =0
EXEC [dbo].[FSDB_GetEventsListServer]  @ServerName ='', @Status='Closed', @JobName = 'NT_CpuLoaded', @AgeMinutes =15

EXEC [dbo].[FSDB_GetEventsListServer] @ServerName ='PH88N151', @Status='Open', @JobName = '', @AgeMinutes =0
EXEC [dbo].[FSDB_GetEventsListServer] @ServerName ='PH88N151', @Status='Open', @JobName = '', @AgeMinutes =0,@ServerEventlist=20
EXEC [dbo].[FSDB_GetEventsListServer] @ServerName ='PH88N151', @Status='Open', @JobName = '', @AgeMinutes =0,@ServerEventlist=1000

*/		
-- Date:		2015/9/15
-- ============================================

IF NOT EXISTS (SELECT * FROM sysobjects WHERE type = 'P' AND name = 'FSDB_GetEventsListServer')
	BEGIN
		EXECUTE ('CREATE PROCEDURE dbo.[FSDB_GetEventsListServer] AS RETURN 1')
	END
GO

ALTER
 PROCEDURE dbo.FSDB_GetEventsListServer
	@ServerName nvarchar(max) = '',
	@JobName nvarchar(max) = '',
	@Status nvarchar(10) = 'All',
	@AgeMinutes int = 60,
	@ServerEventlist int = 10
--WITH ENCRYPTION 
AS
BEGIN
set nocount on

Declare @TempEvent Table
(
	EventID int,
	ServerName nvarchar(128), 
	JobName nvarchar(128), 
	Status nvarchar(12),
	ShortEventMessage nvarchar(255),
	LongEventMessage text,
	LastOccurrenceTime datetime,
	AgeMinute int
)
set ROWCOUNT 1
insert into @TempEvent
	select   
		--top 1 
		EventID,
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
	Order by AgeMinute 


	if( @ServerEventlist > 0 OR @ServerEventlist is NULL) and Exists (select * from @tempEvent)
	BEGIN
	set ROWCOUNT @ServerEventlist

		insert into @tempEvent
			select -- top (@ServerEventlist)  
				EventID,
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
					And Status = 'Open'
					AND Not EventID = (select eventId from @TempEvent)
			order by ageMinute
	END
	set ROWCOUNT 0

	select ServerName,
		JobName,
		Status,
		SHortEventMessage,
		LongEventMessage,
		LastOccurrenceTime,
		AgeMinute
	 from @TempEvent

END
