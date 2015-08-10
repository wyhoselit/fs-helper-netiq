declare @KeepDay int
	,@NumberToDel int
	,@purge int
	, @deleted int;

-- Setting 
Set  @KeepDay = 160
Set @NumberToDel = 10000
--

-- Code
DECLARE @KeepTime int
select @KeepTime =  datediff(second,'1970-1-1 8:0:0',GETDATE()-@KeepDay)


select [From]=DATEADD(second,  min(Time), {d '1970-01-01'}) 
	, [MinFromToday] = datediff(d,GETDATE(),  DATEADD(second, min(time), {d '1970-01-01'}) )
	, [To]= DATEADD(second, max(time), {d '1970-01-01'})
	, [MaxFromToday] = datediff(d,GETDATE(), DATEADD(second, max(time), {d '1970-01-01'}) )
	,Total = count(*)
	   from Data

WHILE 1 = 1
    BEGIN
		select @purge= count(*)   FROM Data
		WHERE [Time] < @KeepTime

		DELETE TOP ( @NumberToDel ) dbo.Data
		FROM Data
			WHERE [Time] < @KeepTime

		select @deleted = @@ROWCOUNT


		
		print 'To Delete: ' + CAST(@purge as nvarchar)
		print 'Deleted: ' +  CAST(@deleted As nVarChar)

		IF @deleted = 0
            BREAK
    END

	print 'Done'

select [From]=DATEADD(second,  min(Time), {d '1970-01-01'}) 
	, [MinFromToday] = datediff(d,GETDATE(),  DATEADD(second, min(time), {d '1970-01-01'}) )
	, [To]= DATEADD(second, max(time), {d '1970-01-01'})
	, [MaxFromToday] = datediff(d,GETDATE(), DATEADD(second, max(time), {d '1970-01-01'}) )
	,Total = count(*)
	   from Data
