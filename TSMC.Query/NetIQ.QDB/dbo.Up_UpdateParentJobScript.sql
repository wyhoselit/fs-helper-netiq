IF OBJECT_ID ( 'dbo.Up_UpdateParentJobScript', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[Up_UpdateParentJobScript]
GO


CREATE Procedure [dbo].[Up_UpdateParentJobScript]
	@jobid int
WITH ENCRYPTION
AS
Declare @langid  int
Declare @rc      int
Declare @versid  int
Declare @ksname  varchar(256)
Declare @pidx int, @stime int
Declare @jobscriptxmlpt int
DECLARE @isSingleVersID int

Exec master..nqp_sp_try 'Up_UpdateParentJobScript', @pidx output, @stime output

EXEC @rc = dbo.ifadmin
IF (@@error<>0)
BEGIN
  	RAISERROR('Up_UpdateParentJobScript: ifadmin returns error',18,-1)
	Exec master..nqp_sp_error @pidx
	RETURN -1
END
IF (@rc=0)
BEGIN
	  RAISERROR('Up_UpdateParentJobScript: non-admin user cannot perform job upgrade.',18,-1)
	  Exec master..nqp_sp_error @pidx
	  RETURN -1
END

IF NOT EXISTS(SELECT * FROM dbo.Job WHERE JobID = @jobid and ParentJobID IS NULL)
BEGIN
      RAISERROR('Up_UpdateParentJobScript: Cannot find the parent jobid %d.',18,-1,@jobid)
      Exec master..nqp_sp_error @pidx
      RETURN -1
END 

SELECT @ksname = KSName , @isSingleVersID = dbo.IsSingleVersID(VersID), @versid = VersID
	From dbo. Job 
	Where JobID = @jobid
IF (@isSingleVersID = 0)  
BEGIN
	SELECT @versid = MAX(VersID)
		FROM dbo.ParentJobProperty 
		WHERE JobID = @jobid
	IF (@@error <> 0)
	BEGIN
	      RAISERROR('Up_UpdateParentJobScript: cannot find parentjob %d to fetch version',18,-1,@jobid)
	      Exec master..nqp_sp_error @pidx
	      RETURN -1
	END

END
IF (Charindex(':',@ksname,1) <> 0)
BEGIN	
        IF (Len(@ksname)=256)
        BEGIN
            SELECT @ksname = SubString(@ksname,Charindex(':',@ksname,1)+1,len(@ksname)-Charindex(':',@ksname,1))    
            SELECT @ksname = Name From dbo.KS(NOLOCK) Where Name like @ksname + '%'
        END
        ELSE
	    SELECT @ksname = SubString(@ksname,Charindex(':',@ksname,1)+1,len(@ksname)-Charindex(':',@ksname,1))
END

SELECT @langid = K.LangID		
       FROM dbo.KS K
       WHERE UPPER(K.Name) = UPPER(@ksname)
       AND K.VersID = @versid		

BEGIN TRANSACTION Up_UpdateParentJobScript
SAVE TRANSACTION Up_UpdateParentJobScript
   

If EXISTS(SELECT * FROM dbo.ParentJobScript WHERE JobID = @jobid and VersID = @versid)		
BEGIN
   Select  @jobscriptxmlpt = JobScriptXMLPt
           From dbo.ParentJobScript
           Where JobID = @jobid and VersID=@versid		
   Delete dbo.ParentJobScript Where JobID = @jobid and VersID=@versid		
   If (@@error<>0)
   BEGIN
           RAISERROR('Up_UpdateParentJobScript: delete ParentJobScript failed , @jobid %d',  
	           18,-1,@jobid)
           ROLLBACK TRANSACTION Up_UpdateParentJobScript
           COMMIT TRANSACTION Up_UpdateParentJobScript
           Exec master..nqp_sp_error @pidx
           RETURN -1
   END
   IF NOT EXISTS(Select * 
                 From dbo.ParentJobScript 
                 Where JobScriptXMLPt = @jobscriptxmlpt)
   BEGIN
         Delete dbo.TextPt Where TextPointerID = @jobscriptxmlpt   
         IF (@@error <> 0)
         BEGIN
             ROLLBACK TRANSACTION Up_UpdateParentJobScript
             COMMIT TRANSACTION Up_UpdateParentJobScript
              RAISERROR('Up_UpdateParentJobScript: delete text pointer failed , @jobid %d',  
	           18,-1,@jobid)
             Exec master..nqp_sp_error @pidx
             return -1
         END
   END
END

exec @rc = dbo.Up_CreateParentJobScript @jobid, @ksname, @versid, @langid

If (@@error<>0 Or @rc <> 0 Or @rc IS NULL)
BEGIN 
	RAISERROR('Up_UpdateParentJobScript: Up_CreateParentJobScript failed , @jobid %d, @versid %d, @langid %d',
	          18,-1,@jobid, @versid,@langid)
	ROLLBACK TRANSACTION Up_UpdateParentJobScript
	COMMIT TRANSACTION Up_UpdateParentJobScript
	Exec master..nqp_sp_error @pidx
	RETURN -1
END

COMMIT TRANSACTION Up_UpdateParentJobScript
Exec master..nqp_sp_done @pidx, @stime
Return 0



GO


