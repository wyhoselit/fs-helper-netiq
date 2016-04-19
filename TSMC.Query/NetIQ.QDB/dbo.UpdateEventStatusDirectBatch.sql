IF OBJECT_ID ( 'dbo.UpdateEventStatusDirectBatch', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateEventStatusDirectBatch]
GO


CREATE PROCEDURE [dbo].[UpdateEventStatusDirectBatch]
	@cnt int,
	@eventid1  int, @status1  int, @actualstatus1 int output,@successorfail1  int output,
	@eventid2  int = NULL, @status2  int = NULL, @actualstatus2 int = NULL output,@successorfail2  int = NULL output,
	@eventid3  int = NULL, @status3  int = NULL, @actualstatus3 int = NULL output,@successorfail3  int = NULL output,
	@eventid4  int = NULL, @status4  int = NULL, @actualstatus4 int = NULL output,@successorfail4  int = NULL output,
	@eventid5  int = NULL, @status5  int = NULL, @actualstatus5 int = NULL output,@successorfail5  int = NULL output,
	@eventid6  int = NULL, @status6  int = NULL, @actualstatus6 int = NULL output,@successorfail6  int = NULL output,
	@eventid7  int = NULL, @status7  int = NULL, @actualstatus7 int = NULL output,@successorfail7  int = NULL output,
	@eventid8  int = NULL, @status8  int = NULL, @actualstatus8 int = NULL output,@successorfail8  int = NULL output,
	@eventid9  int = NULL, @status9  int = NULL, @actualstatus9 int = NULL output,@successorfail9  int = NULL output,
	@eventid10 int = NULL, @status10 int = NULL, @actualstatus10 int = NULL output,@successorfail10  int = NULL output,
	@eventid11 int = NULL, @status11 int = NULL, @actualstatus11 int = NULL output,@successorfail11  int = NULL output,
	@eventid12 int = NULL, @status12 int = NULL, @actualstatus12 int = NULL output,@successorfail12  int = NULL output,
	@eventid13 int = NULL, @status13 int = NULL, @actualstatus13 int = NULL output,@successorfail13  int = NULL output,
	@eventid14 int = NULL, @status14 int = NULL, @actualstatus14 int = NULL output,@successorfail14  int = NULL output,
	@eventid15 int = NULL, @status15 int = NULL, @actualstatus15 int = NULL output,@successorfail15  int = NULL output,
	@eventid16 int = NULL, @status16 int = NULL, @actualstatus16 int = NULL output,@successorfail16  int = NULL output,
	@eventid17 int = NULL, @status17 int = NULL, @actualstatus17 int = NULL output,@successorfail17  int = NULL output,
	@eventid18 int = NULL, @status18 int = NULL, @actualstatus18 int = NULL output,@successorfail18  int = NULL output,
	@eventid19 int = NULL, @status19 int = NULL, @actualstatus19 int = NULL output,@successorfail19  int = NULL output,
	@eventid20 int = NULL, @status20 int = NULL, @actualstatus20 int = NULL output,@successorfail20  int = NULL output,
	@accountName nvarchar(256) = ''
WITH ENCRYPTION
AS
DECLARE @pidx int, @stime int
IF (@cnt>20 OR @cnt<1) RETURN -1
exec master..nqp_sp_try 'UpdateEventStatusDirectBatch', @pidx output, @stime output

EXEC @successorfail1 = dbo.UpdateEventStatusDirect @eventid1,@status1,@actualstatus1 output, @accountName
IF (@cnt > 1)
	EXEC @successorfail2 = dbo.UpdateEventStatusDirect @eventid2,@status2,@actualstatus2 output, @accountName 
IF (@cnt > 2)
	EXEC @successorfail3 = dbo.UpdateEventStatusDirect @eventid3,@status3,@actualstatus3 output, @accountName
IF (@cnt > 3)
	EXEC @successorfail4 = dbo.UpdateEventStatusDirect @eventid4,@status4,@actualstatus4 output, @accountName
IF (@cnt > 4)
	EXEC @successorfail5 = dbo.UpdateEventStatusDirect @eventid5,@status5,@actualstatus5 output, @accountName
IF (@cnt > 5)
	EXEC @successorfail6 = dbo.UpdateEventStatusDirect @eventid6,@status6,@actualstatus6 output, @accountName
IF (@cnt > 6)
	EXEC @successorfail7 = dbo.UpdateEventStatusDirect @eventid7,@status7,@actualstatus7 output, @accountName
IF (@cnt > 7)
	EXEC @successorfail8 = dbo.UpdateEventStatusDirect @eventid8,@status8,@actualstatus8 output, @accountName
IF (@cnt > 8)
	EXEC @successorfail9 = dbo.UpdateEventStatusDirect @eventid9,@status9,@actualstatus9 output, @accountName
IF (@cnt > 9)
	EXEC @successorfail10 = dbo.UpdateEventStatusDirect @eventid10,@status10,@actualstatus10 output, @accountName
IF (@cnt > 10)
	EXEC @successorfail11 = dbo.UpdateEventStatusDirect @eventid11,@status11,@actualstatus11 output, @accountName
IF (@cnt > 11) 
	EXEC @successorfail12 = dbo.UpdateEventStatusDirect @eventid12,@status12,@actualstatus12 output, @accountName
IF (@cnt > 12)
	EXEC @successorfail13 = dbo.UpdateEventStatusDirect @eventid13,@status13,@actualstatus13 output, @accountName
IF (@cnt > 13)
	EXEC @successorfail14 = dbo.UpdateEventStatusDirect @eventid14,@status14,@actualstatus14 output, @accountName
IF (@cnt > 14)
	EXEC @successorfail15 = dbo.UpdateEventStatusDirect @eventid15,@status15,@actualstatus15 output, @accountName
IF (@cnt > 15)
	EXEC @successorfail16 = dbo.UpdateEventStatusDirect @eventid16,@status16,@actualstatus16 output, @accountName
IF (@cnt > 16)
	EXEC @successorfail17 = dbo.UpdateEventStatusDirect @eventid17,@status17,@actualstatus17 output, @accountName
IF (@cnt > 17) 
	EXEC @successorfail18 = dbo.UpdateEventStatusDirect @eventid18,@status18,@actualstatus18 output, @accountName
IF (@cnt > 18)
	EXEC @successorfail19 = dbo.UpdateEventStatusDirect @eventid19,@status19,@actualstatus19 output, @accountName
IF (@cnt > 19)
	EXEC @successorfail20 = dbo.UpdateEventStatusDirect @eventid20,@status20,@actualstatus20 output, @accountName
exec master..nqp_sp_done @pidx, @stime
RETURN 0 


GO


