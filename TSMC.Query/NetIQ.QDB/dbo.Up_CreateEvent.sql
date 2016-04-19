IF OBJECT_ID ( 'dbo.Up_CreateEvent', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[Up_CreateEvent]
GO


CREATE Procedure [dbo].[Up_CreateEvent]
     @jobid int,
     @eventmsg varchar(255),
     @agtmsg   text,
     @severity int = 25
WITH ENCRYPTION
As
Declare @eventid int
Declare @parenteventid int
Declare @machobjid int
Declare @now int
Declare @occurrence int
Declare @rc int

EXEC master..nq_time @now output
Select @machobjid = ObjID 
       From dbo.Object 
       Where TypeID = 2 and
       Status & 0x00000002 = 0x00000002
IF (@machobjid = 0 Or @machobjid IS NULL)
    Select @machobjid = 34

IF (@jobid IS NOT NULL And @jobid <> 0)
BEGIN  

	EXEC @rc = dbo.CreateEvent @eventid output, @parenteventid output,
		  			  @jobid, @machobjid, 
					  @now, NULL,NULL,
					  NULL,':', @severity,
					  @eventmsg, NULL , @occurrence output,
					  @agtmsg,NULL,NULL
END
ELSE
BEGIN
        
        EXEC @rc = dbo.CreateEvent @eventid output, @parenteventid output,
		  			  NULL, @machobjid, 
					  @now, NULL,NULL,
					  NULL,':', @severity,
					  @eventmsg, NULL , @occurrence output,
					  @agtmsg,NULL,NULL
END
IF (@@error <> 0 Or @rc <> 0 Or @rc IS NULL)
BEGIN
    Raiserror('Up_CreateEvent: CreateEvent failed for jobid %d',18,-1,@jobid) 
    Return -1
END

Return 0



GO


