IF OBJECT_ID ( 'dbo.CleanOldEventAndData', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CleanOldEventAndData]
GO


CREATE Procedure [dbo].[CleanOldEventAndData]  
	(@Type int, @DataID int = 0, @EventID int = 0)
WITH ENCRYPTION
As
Begin
	 
	if (@Type = 0 or @Type = 1)	
	Begin
		If (@DataID = 0 )	
		Begin
			Declare @DataTab Table  (DataID int, JobID int)
			INSERT INTO @DataTab 
			Select DataID, JobID from dbo.DataHeader 
				WHERE 
				JobID not in (Select JobID From dbo.Job Where Status & 0x08000000 = 0) 

			DELETE dbo.DataRejected Where JobID in (SELECT JobID From @DataTab)
			DELETE dbo.DataLogon Where DataID in (SELECT DataID From @DataTab)
			DELETE dbo.Data Where DataID in (SELECT DataID From @DataTab)
			DELETE dbo.DataHeader Where DataID in (SELECT DataID From @DataTab)			
		End
		Else
		Begin
			Delete dbo.DataRejected Where JobID = @DataID
			Delete dbo.DataLogon Where DataID = @DataID
			Delete dbo.Data Where DataID = @DataID
			DELETE dbo.DataHeader Where DataID =@DataID
		End
	End
	
	if (@Type = 0 or @Type = 2)	
	Begin
		if (@EventID = 0) 
		Begin
			Declare @EventTab Table (EventID int)
			INSERT INTO @EventTab 
			Select EventID from dbo.Event 
				WHERE 
				JobID not in (Select JobID From dbo.Job Where Status & 0x08000000 = 0) 

			DELETE dbo.EventDetailAction Where EventID in (SELECT EventID From @EventTab)
			DELETE dbo.EventDetail Where EventID in (SELECT EventID From @EventTab)
			DELETE dbo.Event Where EventID in (SELECT EventID From @EventTab)			
		End
		Else
		Begin
			Delete dbo.EventDetailAction Where EventID = @EventID
			Delete dbo.EventDetail Where EventID  =@EventID
			Delete dbo.Event Where EventID = @EventID
		End
	End
End



GO


