IF OBJECT_ID ( 'dbo.Up_UpdateActionProperty', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[Up_UpdateActionProperty]
GO


CREATE Procedure [dbo].[Up_UpdateActionProperty]
    @actionid int,
    @parameterxml text
WITH ENCRYPTION
As
Declare @rc            int
Declare @paramxmlpt    int
Declare @actionname    varchar(256)
Declare @versid        int
Declare @newpropid     int
Declare @pidx int, @stime int
Declare @mt   int
Declare @propid int
Declare @parameterxmlPt int
Declare @jobid int
Declare @actionidx int
Declare @actid int
Declare @reservedinteger1 int
Declare @reservedinteger2 int


Exec master..nqp_sp_try 'Up_UpdateActionProperty', @pidx output, @stime output


SELECT @jobid = OwnerJobID, @actionidx = ActionIdx FROM dbo.ActionTmpl Where ActionID = @actionid
IF (@@rowcount <> 1 or @@error<>0)
BEGIN
      RAISERROR('Up_UpdateActionProperty : cannot find owner jobid for actionid %d',18,-1, @actionid)
      Exec master..nqp_sp_error @pidx
      RETURN -1
END
SELECT @actid = A.ActionID, @versid = MAX(P.VersID)
	FROM dbo.ActionTmpl A, dbo.Props B, dbo.ActionParentProperty P
	WHERE A.OwnerJobID = @jobid 
	AND A.ActionIdx = @actionidx 
	AND P.PropID = B.PropID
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
   RAISERROR('Up_UpdateActionProperty: ifadmin returns error',18,-1)
   Exec master..nqp_sp_error @pidx
   RETURN -1
END
IF (@rc=0)
BEGIN
   RAISERROR('Up_UpdateActionProperty: non-admin user cannot perform job upgrade.',18,-1)
   Exec master..nqp_sp_error @pidx
   RETURN -1
END

SELECT @actionname = ActionName 
	From dbo.ActionTmpl  
	Where ActionID = @actionid
IF (@@rowcount <> 1 or @@error<>0)
BEGIN
      RAISERROR('Up_UpdateActionProperty : cannot find actionid %d',18,-1, @actionid)
      Exec master..nqp_sp_error @pidx
      RETURN -1
END

IF (@parameterxml IS NULL)
BEGIN
      RAISERROR('Up_UpdateActionProperty : @parameterxml is empty.',18,-1)
      Exec master..nqp_sp_error @pidx
      RETURN -1
END

IF (Charindex(':',@actionname,1) <> 0)
BEGIN	
     IF (Len(@actionname)=256)
     BEGIN
        SELECT @actionname = SubString(@actionname,Charindex(':',@actionname,1)+1,len(@actionname)-Charindex(':',@actionname,1))    
        SELECT @actionname = Name From dbo.KS(NOLOCK) Where Name like @actionname + '%'
     END
     ELSE
        SELECT @actionname = SubString(@actionname,Charindex(':',@actionname,1)+1,len(@actionname)-Charindex(':',@actionname,1))
END

BEGIN TRANSACTION Up_UpdateActionProperty
SAVE  TRANSACTION Up_UpdateActionProperty

exec @rc = dbo.CreateTextPt @parameterxml,@paramxmlpt output

If (@@error <> 0) Or (@rc <> 0) Or (@rc IS NULL)
BEGIN
      ROLLBACK TRANSACTION Up_UpdateActionProperty
      COMMIT TRANSACTION Up_UpdateActionProperty
      RAISERROR('Up_UpdateActionProperty : CreateTextPt returns error',18,-1)
      Exec master..nqp_sp_error @pidx
      RETURN -1
END

exec @newpropid = dbo.CreatePropID -1,@paramxmlpt,-1,-1,-1,-1

If (@@error <> 0)
BEGIN
      ROLLBACK TRANSACTION Up_UpdateActionProperty
      COMMIT TRANSACTION Up_UpdateActionProperty
      RAISERROR('Up_UpdateActionProperty : CreatePropID returns error. new prop id %d.',18,-1,@newpropid)
      Exec master..nqp_sp_error @pidx
      RETURN -1
END

IF EXISTS(SELECT 1 From dbo.ActionTmpl Where ActionID=@actionid And ParentActionID IS NULL)
BEGIN
	SELECT @reservedinteger1 = ReservedInteger1,  
       		@reservedinteger2 = ReservedInteger2 
	From dbo.ActionParentProperty A, dbo.Props B 
	Where A.ActionID = @actionid And A.PropID = B.PropID
END
ELSE
BEGIN
	SELECT @reservedinteger1 = ReservedInteger1,  
       		@reservedinteger2 = ReservedInteger2 
	From dbo.ActionTmpl A, dbo.Props B 
	Where A.ActionID = @actionid And A.PropID = B.PropID
END
IF (@@error<>0)
BEGIN
    RAISERROR('Up_UpdateActionProperty: SELECT reserved integers failed actionid = %d',18,-1,@actionid)
    ROLLBACK TRANSACTION Up_UpdateActionProperty
    COMMIT TRANSACTION   Up_UpdateActionProperty
    Exec master..nqp_sp_error @pidx
    RETURN -1
END
IF(@reservedinteger1 IS NOT NULL AND @reservedinteger2 IS NOT NULL)
BEGIN
	Update dbo.Props Set 	ReservedInteger1 = @reservedinteger1,
				ReservedInteger2 = @reservedinteger2
 			Where PropID = @newpropid
  	IF (@@error<>0)
	BEGIN
	    RAISERROR('Up_UpdateActionProperty: Update Props Reserved integers failed. actionid = %d',18,-1,@actionid)
	    ROLLBACK TRANSACTION Up_UpdateActionProperty
	    COMMIT TRANSACTION   Up_UpdateActionProperty
	    Exec master..nqp_sp_error @pidx
            RETURN -1
	END
END
IF EXISTS(Select * From dbo.ActionParentProperty Where ActionID = @actionid)
BEGIN
  IF EXISTS(Select * 
            From dbo.ActionParentProperty 
            Where ActionID = @actionid 
            And VersID = @versid)	
  BEGIN
          Select @propid = PropID 
          From dbo.ActionParentProperty
          Where ActionID = @actionid 
          And VersID = @versid
          Select @parameterxmlPt = ParameterXMLPt
          From dbo.Props 
          Where PropID = @propid
          Update dbo.ActionParentProperty 
	         Set VersID = @versid,
                     PropID = @newpropid
	         Where ActionID = @actionid
                 And VersID = @versid
	  IF (@@error<>0)
	  BEGIN
	    RAISERROR('Up_UpdateActionProperty: Update ActionParentProperty failed. actionid = %d',18,-1,@actionid)
	    ROLLBACK TRANSACTION Up_UpdateActionProperty
	    COMMIT TRANSACTION   Up_UpdateActionProperty
	    Exec master..nqp_sp_error @pidx
            RETURN -1
	  END
          IF NOT EXISTS(Select * From dbo.ActionTmpl Where PropID = @propid)
             And NOT EXISTS(Select * From dbo.ActionParentProperty Where PropID = @propid) 
          BEGIN
             Delete dbo.Props Where PropID = @propid
             IF (@@error <> 0)
             BEGIN
	            ROLLBACK TRANSACTION Up_UpdateActionProperty
	            COMMIT TRANSACTION Up_UpdateActionProperty
	            raiserror('Up_UpdateActionProperty: delete Property id from props failed: %d',18,-1,@propid)
	            Exec master..nqp_sp_error @pidx
	            return -1
             END
          END
          IF NOT EXISTS(Select * From dbo.Props where ParameterXMLPt = @parameterxmlPt)
          BEGIN
              Delete dbo.TextPt Where TextPointerID = @parameterxmlPt     
              IF (@@error <> 0)
              BEGIN
                  ROLLBACK TRANSACTION Up_UpdateActionProperty
                  COMMIT   TRANSACTION Up_UpdateActionProperty
                  raiserror('Up_UpdateActionProperty: delete text pointer from TextPt failed: %d',18,-1,@parameterxmlPt)
                  Exec master..nqp_sp_error @pidx
                  return -1
              END
          END 
  END
  Else
  BEGIN
         Insert dbo.ActionParentProperty
                Values(@actionid, @versid, @newpropid)
	 IF (@@error<>0)
	 BEGIN
	   RAISERROR('Up_UpdateActionProperty: Insert ActionParentProperty failed. actionid = %d',18,-1,@actionid)
	   ROLLBACK TRANSACTION Up_UpdateActionProperty
	   COMMIT TRANSACTION   Up_UpdateActionProperty
	   Exec master..nqp_sp_error @pidx
           RETURN -1
	 END
  ENd 
END 
ELSE
BEGIN
  
 Select @propid = PropID 
 From dbo.ActionTmpl 
 Where ActionID = @actionid
 Select @parameterxmlPt = ParameterXMLPt
 From dbo.Props 
 Where PropID = @propid

 EXEC master..nq_time @mt output
 Update dbo.ActionTmpl
    Set PropID = @newpropid, ParentActionID = NULL, 
        ModificationTime = @mt
    Where ActionID = @actionid
 IF (@@error<>0)
 BEGIN
    RAISERROR('Up_UpdateActionProperty: Update ActionTmpl failed. actionid = %d',18,-1,@actionid)
    ROLLBACK TRANSACTION Up_UpdateActionProperty
    COMMIT TRANSACTION   Up_UpdateActionProperty
    Exec master..nqp_sp_error @pidx
    RETURN -1
 END
 IF NOT EXISTS(Select * From dbo.ActionTmpl Where PropID = @propid)
    And NOT EXISTS(Select * From dbo.ActionParentProperty Where PropID = @propid) 
 BEGIN
    Delete dbo.Props Where PropID = @propid
    IF (@@error <> 0)
    BEGIN
       ROLLBACK TRANSACTION Up_UpdateActionProperty
       COMMIT TRANSACTION Up_UpdateActionProperty
       Raiserror('Up_UpdateActionProperty: delete Property id from props failed: %d',18,-1,@propid)
       Exec master..nqp_sp_error @pidx
       Return -1
    END
 END
 IF NOT EXISTS(Select * From dbo.Props where ParameterXMLPt = @parameterxmlPt)
 BEGIN 
    Delete dbo.TextPt Where TextPointerID = @parameterxmlPt     
    IF (@@error <> 0)
    BEGIN
      ROLLBACK TRANSACTION Up_UpdateActionProperty
      COMMIT   TRANSACTION Up_UpdateActionProperty
      Raiserror('Up_UpdateActionProperty: delete text pointer from TextPt failed: %d',18,-1,@parameterxmlPt)
      Exec master..nqp_sp_error @pidx
      Return -1
    END
 END 
END
COMMIT TRANSACTION Up_UpdateActionProperty
Exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


