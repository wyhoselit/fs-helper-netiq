IF OBJECT_ID ( 'dbo.Up_UpdateActionScript', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[Up_UpdateActionScript]
GO


CREATE Procedure [dbo].[Up_UpdateActionScript]
     @actionid int
WITH ENCRYPTION
AS
Declare @rc      int
Declare @langid  int
Declare @versid  int
Declare @actionname  varchar(256)
Declare @scriptxmlpt int
Declare @newactionpt int
Declare @pidx int, @stime int
Declare @actionscriptpt int
Declare @actid int
Declare @jobid int
Declare @actionidx int
DECLARE @minversid int
Exec master..nqp_sp_try 'Up_UpdateActionScript', @pidx output, @stime output

SELECT @jobid = OwnerJobID, @actionidx = ActionIdx FROM dbo.ActionTmpl Where ActionID = @actionid
IF (@@rowcount <> 1 or @@error<>0)
BEGIN
      RAISERROR('Up_UpdateActionProperty : cannot find owner jobid for actionid %d',18,-1, @actionid)
      Exec master..nqp_sp_error @pidx
      RETURN -1
END
SELECT @actid = A.ActionID , @versid = MAX(P.VersID), @minversid = MIN(P.VersID)
	FROM dbo.ActionTmpl A, dbo.ActionBaseScript P
	WHERE A.OwnerJobID = @jobid 
	AND A.ActionIdx = @actionidx 
	AND P.ActionID = A.ActionID
	GROUP BY A.ActionID
IF (@actid <> @actionid And @actid IS NOT NULL)  
BEGIN  
    Exec master..nqp_sp_done @pidx, @stime
    RETURN 0
END


EXEC @rc = dbo.ifadmin
IF (@@error<>0)
BEGIN
    RAISERROR('Up_UpdateActionScript: ifadmin returns error',18,-1)
    Exec master..nqp_sp_error @pidx
    RETURN -1
END
IF (@rc = 0)
BEGIN
    RAISERROR('Up_UpdateActionScript: non-admin user cannot perform job upgrade.',18,-1)
    Exec master..nqp_sp_error @pidx
    RETURN -1
END

IF NOT EXISTS(SELECT * FROM dbo.ActionTmpl WHERE ActionID = @actionid)
BEGIN
      RAISERROR('dbo.Up_UpdateActionScript: Cannot find the action with id %d.', 18, -1, @actionid)
      Exec master..nqp_sp_error @pidx
      RETURN -1
END 

SELECT @actionname = ActionName 
	From dbo.ActionTmpl 
	Where ActionID = @actionid
IF (@@rowcount <> 1 or @@error <> 0)
BEGIN
      RAISERROR('dbo.Up_UpdateActionScript: Cannot find the action with id %d.', 18, -1, @actionid)
      Exec master..nqp_sp_error @pidx
      RETURN -1
END

IF (Charindex(':',@actionname,1) <> 0)
BEGIN	
     IF (Len(@actionname) = 256) 
     BEGIN
          SELECT @actionname = SubString(@actionname,Charindex(':',@actionname,1)+1,len(@actionname)-Charindex(':',@actionname,1))    
          SELECT @actionname = Name From dbo.KS(NOLOCK) Where Name like @actionname + '%'
     END
     ELSE
          SELECT @actionname = SubString(@actionname,Charindex(':',@actionname,1)+1,len(@actionname)-Charindex(':',@actionname,1))
END

BEGIN TRANSACTION Up_UpdateActionScript
SAVE TRANSACTION Up_UpdateActionScript

Select @scriptxmlpt = KSScriptXMLPt,
       @langid = LangID 
       From dbo.KSScript 
       Where Upper(Name) = Upper(@actionname) 
       And VersID = @versid

exec @rc = dbo.CopyTextPt @scriptxmlpt, @newactionpt output

If (@@error <> 0) Or (@rc <> 0) Or (@rc IS NULL)
BEGIN
      RAISERROR('Up_UpdateActionScript: CopyTextPt returns error.',18,-1)
      ROLLBACK TRANSACTION Up_UpdateActionScript
      COMMIT TRANSACTION   Up_UpdateActionScript
      Exec master..nqp_sp_error @pidx
      RETURN -1
END
IF EXISTS(Select * From dbo.ActionBaseScript Where ActionID = @actionid and VersID = @versid)		
BEGIN
        Select @actionscriptpt=ActionScriptXMLPt 
        From dbo.ActionBaseScript 
        Where ActionID = @actionid
        And   VersID   = @versid		
	Update dbo.ActionBaseScript
	       Set VersID = @versid, LangID = @langid,
	           ActionScriptXMLPt = @newactionpt
	       Where ActionID = @actionid and VersID = @versid		
	If (@@error <> 0) 
	BEGIN
	      RAISERROR('Up_UpdateActionScript: Update ActionBaseScript failed. ActionScriptXMLPt %d Actionid %d',18,-1,@newactionpt, @actionid)
	      ROLLBACK TRANSACTION Up_UpdateActionScript
	      COMMIT TRANSACTION   Up_UpdateActionScript
	      Exec master..nqp_sp_error @pidx
	      RETURN -1
	END
        IF NOT EXISTS(Select * From dbo.ActionBaseScript Where ActionScriptXMLPt = @actionscriptpt)
	BEGIN
	       Delete dbo.TextPt Where TextPointerID = @actionscriptpt
	       IF (@@error <> 0)
	       BEGIN
	           ROLLBACK TRANSACTION Up_UpdateActionScript
	           COMMIT   TRANSACTION Up_UpdateActionScript
	           Raiserror('Up_UpdateActionScript: delete text pointer from TextPt failed: %d',18,-1,@actionscriptpt)
	           Exec master..nqp_sp_error @pidx
	           Return -1
	       END 
	END  
END
ELSE
BEGIN
	SET @versid = @minversid
       
      If Exists(Select * From dbo.ActionParentProperty(NOLOCK)Where ActionID = @actionid)
      OR NOT Exists(Select * From dbo.ActionBaseScript Where ActionID = @actionid and VersID = @versid) 
      BEGIN
           Insert dbo.ActionBaseScript 
                  Values(@actionid, @versid, @langid, @newactionpt)
	   IF (@@error <> 0) 
	   BEGIN
	      RAISERROR('Up_UpdateActionScript: Insert ActionBaseScript failed. ActionScriptXMLPt %d Actionid %d',18,-1,@newactionpt, @actionid)
	      ROLLBACK TRANSACTION Up_UpdateActionScript
	      COMMIT TRANSACTION   Up_UpdateActionScript
	      Exec master..nqp_sp_error @pidx
	      RETURN -1
	   END
      END
      Else
      BEGIN
           Update dbo.ActionBaseScript
                  Set VersID = @versid, 
                      LangID = @langid,
                      ActionScriptXMLPt = @newactionpt
                  Where ActionID = @actionid
                  And VersID = @versid
           IF (@@error <> 0) 
	   BEGIN
	      RAISERROR('Up_UpdateActionScript: Update ActionBaseScript failed. ActionScriptXMLPt %d Actionid %d',18,-1,@newactionpt, @actionid)
	      ROLLBACK TRANSACTION Up_UpdateActionScript
	      COMMIT TRANSACTION   Up_UpdateActionScript
	      Exec master..nqp_sp_error @pidx
	      RETURN -1
	   END
     END  
END
COMMIT TRANSACTION   Up_UpdateActionScript
Exec master..nqp_sp_done @pidx, @stime
Return 0



GO


