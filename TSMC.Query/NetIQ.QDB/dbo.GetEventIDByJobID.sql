IF OBJECT_ID ( 'dbo.GetEventIDByJobID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetEventIDByJobID]
GO


CREATE Procedure [dbo].[GetEventIDByJobID]
      @jobid         int,
      @lastoccurtime int,
      @agtmsg        text,
      @severity      int = 0,
      @aidx_cnt      int,
      @actidx        varchar(255),
      @neweventid    int output
WITH ENCRYPTION
As



Declare @eventid       int
Declare @parenteventid int
Declare @machobjid     int
Declare @dropKPobjid   int
Declare @objname       varchar(128)
Declare @occurrence    int
Declare @now           int
Declare @rc            int
Declare @realchildeventid int
Declare @typeid        int
Declare @typename      varchar(40)

EXEC master..nq_now @now out
IF Exists(Select * 
          From dbo.Event 
          Where JobID = @jobid 
          and LastOccurTime >= @lastoccurtime 
          and Status & 0x80000000 = 0)      
BEGIN
    Set ROWCOUNT 1
    Select @neweventid = EventID
           From dbo.Event 
           Where JobID = @jobid 
           and LastOccurTime >= @lastoccurtime
           and Status & 0x80000000 = 0
           Order by EventID desc
    Set ROWCOUNT 0
    exec @rc = dbo.IncrementEventCount @neweventid, 1, @now, @realchildeventid output, @agtmsg
    IF (@@error <> 0 Or @rc <> 0 Or @rc IS NULL)
    BEGIN
        raiserror('GetEventIDByJobID:IncrementEventCount failed %d.',18,-1,@neweventid)
	return -1
    END
    Select @neweventid = @realchildeventid
END
Else
BEGIN
    
    Set ROWCOUNT 1
    If (@severity = 0 or @severity IS NULL)
       Select @severity = Severity from dbo.Event Where JobID = @jobid Order by EventID desc
    If (@severity = 0 or @severity IS NULL)
       Select @severity = 5
    Set ROWCOUNT 0
    Select @machobjid = MachineObjID,
           @dropKPobjid = DropKPObjID
           From dbo.Job
           Where JobID = @jobid
    Select @objname = Name, @typeid = TypeID
           From dbo.Object 
           Where ObjID = @dropKPobjid
    Select @typename = Name 
           From dbo.ObjectType
           Where TypeID = @typeid
    Select @severity = 5 

    exec @rc=dbo.CreateEvent @eventid output, @parenteventid output,
				  @jobid, @machobjid, 
				  @now, NULL,@typename,
				  @objname,':', @severity,
				  @agtmsg, NULL , @occurrence output,
				  @agtmsg,NULL,NULL,0,0,@aidx_cnt,@actidx
   IF (@@error <> 0 Or @rc <> 0 Or @rc IS NULL)
   BEGIN
        raiserror('GetEventIDByJobID:CreateEvent failed eventid = %d',18,-1, @eventid)
	return -1
   END
   Select @neweventid = @eventid
END
Return 0


GO


