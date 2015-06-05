Declare @Archive nvarchar(10)
	,@ArchiveDetail nvarchar(10)
	,@Event nvarchar(10)
	, @EventDetail nvarchar(10)
	,@EventDetailAction  nvarchar(10)
	,@EventHistory  nvarchar(10)
	,@NumberToDel int
	,@KeepDay int

-- Setting 
Set  @KeepDay = 15
Set @NumberToDel = 10000
--

-- Code
DECLARE @KeepTime int
select @KeepTime =  datediff(second,'1970-1-1 8:0:0',GETDATE()-@KeepDay)
print 'Day Before:'+ convert(varchar(6), GETDATE()-@KeepDay ) +'(<' + CAST(@KeepTime As nVarChar) +')'

select @Archive = count(*) from ArchiveEvent
select @ArchiveDetail = count(*) from ArchiveEventDetail

select @Event=COUNT(*) from Event

select @EventDetail=COUNT(*) from EventDetail
select @EventDetailAction=COUNT(*) from EventDetailAction
select @EventHistory= COUNT(*) from EventHistory
Print '======================'
print 'Archive Event #: ' + @Archive
print 'Archive Event Detail #: ' + @ArchiveDetail
print 'Event #: ' + @Event
print 'Total EventDetail #: ' + @EventDetail
print 'Total EventDetailAction #: ' + @EventDetailAction
print 'Total EventHistory #: ' + @EventHistory
Print '======================'
print 'Starting Delete EventDetail'

Declare @currentTmp int
	,@delTotal int
	,@deleted int

	select @deleted = count(*) , @delTotal = count(*) From EventDetail 
			WHERE [FirstOccurTime] < @KeepTime
	alter table EventDetailAction
		nocheck constraint EventDetailAction_Detail_fk

	WHILE @deleted <> 0
	BEGIN
		PRINT 'Current Deleted : '
		DELETE TOP (@NumberToDel) EventDetail 
			WHERE [FirstOccurTime] < @KeepTime
		select @deleted = @@ROWCOUNT

		select @currentTmp = count(*) from EventDetail WHERE  [FirstOccurTime] < @KeepTime
	
		PRINT CAST( 100-(@currentTmp*100/@delTotal) As nVarChar)  + ' % - '+  CAST( @currentTmp As nVarChar) +  '/Total: '+CAST(@delTotal As nVarChar)
		--set @deleted = 0 -- For Test
	END
	alter table EventDetailAction
		check constraint EventDetailAction_Detail_fk

Print '======================'
Print 'Delete Unuse EventDetailAction'

	Delete from EventDetailAction Where EventID not in (
		select EventId from EventDetail
		)
Print '======================'

print 'Starting Delete Event'
	select @deleted = count(*) , @delTotal = count(*) From Event 
			WHERE ModificationTime < @KeepTime

	WHILE @deleted <> 0
	BEGIN

		PRINT 'Current Deleted : '
		DELETE TOP (@NumberToDel) Event
			WHERE ModificationTime < @KeepTime
		select @deleted = @@ROWCOUNT

		select @currentTmp = count(*) from Event WHERE  ModificationTime < @KeepTime
	
		PRINT CAST( 100-(@currentTmp*100/@delTotal) As nVarChar)  + ' % - '+  CAST( @currentTmp As nVarChar) +  '/Total: '+CAST(@delTotal As nVarChar)
		
		--set @deleted = 0 -- For Test
	END
	
Print '======================'


Print 'Delete Unuse EventHistory'
Print '======================'

	select @deleted = count(*) , @delTotal = count(*) from EventHistory Where EventID not in (
		select EventId from Event
		)

	WHILE @deleted <> 0
	BEGIN
		PRINT 'Current Deleted : '
		DELETE TOP (@NumberToDel) from EventHistory Where EventID not in (
						select EventId from Event
						)
		select @deleted = @@ROWCOUNT

		select @currentTmp = count(*) from EventHistory Where EventID not in (
						select EventId from Event
						)
	
		PRINT CAST( 100-(@currentTmp*100/@delTotal) As nVarChar)  + ' % - '+  CAST( @currentTmp As nVarChar) +  '/Total: '+CAST(@delTotal As nVarChar)
		--set @deleted = 0 -- For Test
		END

Print '======================'



print 'Done'
