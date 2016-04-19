IF OBJECT_ID ( 'dbo.GetEventStatusBatch', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetEventStatusBatch]
GO


CREATE Procedure [dbo].[GetEventStatusBatch]
	@cnt int,
	@eventid1  int, @status1  int output,
	@eventid2  int = NULL, @status2  int = NULL output,
	@eventid3  int = NULL, @status3  int = NULL output,
	@eventid4  int = NULL, @status4  int = NULL output,
	@eventid5  int = NULL, @status5  int = NULL output,
	@eventid6  int = NULL, @status6  int = NULL output,
	@eventid7  int = NULL, @status7  int = NULL output,
	@eventid8  int = NULL, @status8  int = NULL output,
	@eventid9  int = NULL, @status9  int = NULL output,
	@eventid10 int = NULL, @status10 int = NULL output,
	@eventid11 int = NULL, @status11 int = NULL output,
	@eventid12 int = NULL, @status12 int = NULL output,
	@eventid13 int = NULL, @status13 int = NULL output,
	@eventid14 int = NULL, @status14 int = NULL output,
	@eventid15 int = NULL, @status15 int = NULL output,
	@eventid16 int = NULL, @status16 int = NULL output,
	@eventid17 int = NULL, @status17 int = NULL output,
	@eventid18 int = NULL, @status18 int = NULL output,
	@eventid19 int = NULL, @status19 int = NULL output,
	@eventid20 int = NULL, @status20 int = NULL output
WITH ENCRYPTION
As
SELECT @status1 = E.Status FROM dbo.Event E(NOLOCK)
       WHERE (E.EventID= @eventid1) 
IF (@cnt > 1)
	SELECT @status2 = E.Status FROM dbo.Event E(NOLOCK)
       		WHERE (E.EventID= @eventid2) 
IF (@cnt > 2)
	SELECT @status3 = E.Status FROM dbo.Event E(NOLOCK)
	       WHERE (E.EventID= @eventid3) 
IF (@cnt > 3)
	SELECT @status4 = E.Status FROM dbo.Event E(NOLOCK)
	       WHERE (E.EventID= @eventid4) 
IF (@cnt > 4)
	SELECT @status5 = E.Status FROM dbo.Event E(NOLOCK)
	       WHERE (E.EventID= @eventid5) 
IF (@cnt > 5)
	SELECT @status6 = E.Status FROM dbo.Event E(NOLOCK)
	       WHERE (E.EventID= @eventid6) 
IF (@cnt > 6)
	SELECT @status7 = E.Status FROM dbo.Event E(NOLOCK)
	       WHERE (E.EventID= @eventid7) 
IF (@cnt > 7)
	SELECT @status8 = E.Status FROM dbo.Event E(NOLOCK)
	       WHERE (E.EventID= @eventid8) 
IF (@cnt > 8)
	SELECT @status9 = E.Status FROM dbo.Event E(NOLOCK)
	       WHERE (E.EventID= @eventid9) 
IF (@cnt > 9)
	SELECT @status10 = E.Status FROM dbo.Event E(NOLOCK)
	       WHERE (E.EventID= @eventid10) 
IF (@cnt > 10)
	SELECT @status11 = E.Status FROM dbo.Event E(NOLOCK)
	       WHERE (E.EventID= @eventid11) 
IF (@cnt > 11)
	SELECT @status12 = E.Status FROM dbo.Event E(NOLOCK)
	       WHERE (E.EventID= @eventid12) 
IF (@cnt > 12)
	SELECT @status13 = E.Status FROM dbo.Event E(NOLOCK)
	       WHERE (E.EventID= @eventid13) 
IF (@cnt > 13)
	SELECT @status14 = E.Status FROM dbo.Event E(NOLOCK)
	       WHERE (E.EventID= @eventid14) 
IF (@cnt > 14)
	SELECT @status15 = E.Status FROM dbo.Event E(NOLOCK)
	       WHERE (E.EventID= @eventid15) 
IF (@cnt > 15)
	SELECT @status16 = E.Status FROM dbo.Event E(NOLOCK)
	       WHERE (E.EventID= @eventid16) 
IF (@cnt > 16)
	SELECT @status17 = E.Status FROM dbo.Event E(NOLOCK)
	       WHERE (E.EventID= @eventid17) 
IF (@cnt > 17)
	SELECT @status18 = E.Status FROM dbo.Event E(NOLOCK)
	       WHERE (E.EventID= @eventid18) 
IF (@cnt > 18)
	SELECT @status19 = E.Status FROM dbo.Event E(NOLOCK)
	       WHERE (E.EventID= @eventid19) 
IF (@cnt > 19)
	SELECT @status20 = E.Status FROM dbo.Event E(NOLOCK)
	       WHERE (E.EventID= @eventid20) 
return 0


GO


