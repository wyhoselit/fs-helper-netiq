IF OBJECT_ID ( 'dbo.Up_UpdateJobProperty', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[Up_UpdateJobProperty]
GO


CREATE Procedure [dbo].[Up_UpdateJobProperty]
     @jobid int,
     @parameterxml text
WITH ENCRYPTION
As
Declare @rc            int
Declare @paramxmlpt    int
Declare @datasxmlpt    int
Declare @schexmlpt     int
Declare @advancexmlpt  int
Declare @actionxmlpt   int
Declare @ksname        varchar(256)
Declare @parentjob     int  
Declare @versid        int
Declare @buildid       varchar(20)
Declare @newpropid     int
Declare @langid        int
Declare @xml           varchar(8000) 
Declare @privateobjectxmlid int
Declare @pidx int, @stime int
Declare @mt            int
Declare @privateobjlistxmlpt int
Declare @parameterxmlPt int 
Declare @propid         int

Exec master..nqp_sp_try 'Up_UpdateJobProperty', @pidx output, @stime output

EXEC @rc = dbo.ifadmin
IF (@@error<>0)
BEGIN
    RAISERROR('Up_UpdateJobProperty: ifadmin returns error',18,-1)
    Exec master..nqp_sp_error @pidx
    RETURN -1
END
IF (@rc=0)
BEGIN
    RAISERROR('Up_UpdateJobProperty: non-admin user cannot perform job upgrade.',18,-1)
    Exec master..nqp_sp_error @pidx
    RETURN -1
END
SELECT @ksname = KSName
	From dbo.Job 
	Where JobID = @jobid
        and Status & 0x48000000=0
IF (@@rowcount <> 1 or @@error <> 0)
BEGIN
      RAISERROR('Up_UpdateJobProperty: cannot find job %d.',18,-1,@jobid)
      Exec master..nqp_sp_error @pidx
      RETURN -1
END

IF (Charindex(':',@ksname,1) <> 0)
BEGIN	
        IF (Len(@ksname) = 256) 
        BEGIN
            SELECT @ksname = SubString(@ksname,Charindex(':',@ksname,1)+1,len(@ksname)-Charindex(':',@ksname,1))    
            SELECT @ksname = Name From dbo.KS(NOLOCK) Where Name like @ksname + '%'
        END
        Else
	    SELECT @ksname = SubString(@ksname,Charindex(':',@ksname,1)+1,len(@ksname)-Charindex(':',@ksname,1))
END

IF (@parameterxml IS NULL)
BEGIN
      RAISERROR('Up_UpdateJobProperty: @parameterxml is empty',18,-1)
      Exec master..nqp_sp_error @pidx
      RETURN -1
END

SELECT @buildid = MAX(K.BuildID), 
       @langid = MAX(K.LangID),
       @versid = MAX(K.VersID)
       FROM dbo.KS K 
       WHERE UPPER(K.Name) = UPPER(@ksname)
 
BEGIN TRANSACTION Up_UpdateJobProperty
SAVE  TRANSACTION Up_UpdateJobProperty

exec @rc = dbo.CreateTextPt @parameterxml,@paramxmlpt output

If (@@error <> 0) Or (@rc <> 0) Or (@rc IS NULL)
BEGIN
      ROLLBACK TRANSACTION Up_UpdateJobProperty
      COMMIT TRANSACTION Up_UpdateJobProperty
      RAISERROR('Up_UpdateJobProperty: CreateTextPt returns error. xml text.',18,-1)
      Exec master..nqp_sp_error @pidx
      RETURN -1
END

IF EXISTS(SELECT * FROM dbo.Job WHERE JobID = @jobid and ParentJobID IS NULL)
BEGIN
  SELECT @parentjob = 1  
  SELECT @datasxmlpt   = DataSourceXMLPt,
         @schexmlpt    = ScheduleXMLPt,
 	 @advancexmlpt = AdvanceXMLPt, 
         @actionxmlpt  = ActionDefXMLPt
  FROM dbo.Props P, 
       dbo.ParentJobProperty PJ
  WHERE PJ.JobID = @jobid 
    and P.PropID = PJ.PropID
    and PJ.VersID = (Select Max(VersID) 
                     From dbo.ParentJobProperty 
                     Where JobID = @jobid) 
END
ELSE
BEGIN
  SELECT @parentjob = 0  
  SELECT @datasxmlpt = DataSourceXMLPt,
         @schexmlpt = ScheduleXMLPt,
	 @advancexmlpt = AdvanceXMLPt,
         @actionxmlpt = ActionDefXMLPt
  FROM dbo.Props P, dbo.Job J 
  WHERE J.JobID = @jobid 
    and P.PropID = J.PropID 
END 

exec @rc=dbo.CreatePrivateObjectXML @ksname, @versid ,@xml output

If (@@error<>0 or @rc <> 0 or @rc IS NULL)
BEGIN
	RAISERROR('Up_UpdateJobProperty: CreatePrivateObjectXML failed. jobid = %d',18,-1,@jobid)
	ROLLBACK TRANSACTION Up_UpdateJobProperty
 	COMMIT TRANSACTION Up_UpdateJobProperty
        Exec master..nqp_sp_error @pidx
	RETURN -1
END

exec @rc=dbo.CreateTextPt @xml, @privateobjectxmlid output
If (@@error <> 0 or @rc <> 0 or @rc IS NULL)
BEGIN
	RAISERROR('Up_UpdateJobProperty: CreateTextPt failed. jobid = %d',18,-1,@jobid)
	ROLLBACK TRANSACTION Up_UpdateJobProperty
 	COMMIT TRANSACTION Up_UpdateJobProperty
        Exec master..nqp_sp_error @pidx
 	RETURN -1
END

exec @newpropid = dbo.CreatePropID @datasxmlpt,@paramxmlpt,@schexmlpt,@advancexmlpt,@actionxmlpt,@privateobjectxmlid

If (@@error <> 0)
BEGIN
      ROLLBACK TRANSACTION Up_UpdateJobProperty
      COMMIT TRANSACTION Up_UpdateJobProperty
      RAISERROR('Up_UpdateJobProperty: CreatePropID returns error. new prop id %d.',18,-1,@newpropid)
      Exec master..nqp_sp_error @pidx
      RETURN -1
END

IF (@parentjob = 0)
BEGIN
        
        Select @propid = PropID 
        From dbo.Job 
        Where JobID = @jobid
        Select @privateobjlistxmlpt = PrivateObjListXMLPt,
               @parameterxmlPt      = ParameterXMLPt
        From dbo.Props 
        Where PropID = @propid
        EXEC master..nq_time @mt output
	Update dbo.Job
 	Set PropID  = @newpropid, 
            VersID  = @versid, 
            BuildID = @buildid, 
            LangID  = @langid,
            ModificationTime = @mt
	WHERE JobID = @jobid
	If (@@error<>0)
	BEGIN
		RAISERROR('Up_UpdateJobProperty: Update Job failed. jobid = %d',18,-1,@jobid)
		ROLLBACK TRANSACTION Up_UpdateJobProperty
	 	COMMIT TRANSACTION Up_UpdateJobProperty
		Exec master..nqp_sp_error @pidx
                RETURN -1
	END
        IF NOT EXISTS(Select * From dbo.Job where PropID = @propid)
        And NOT EXISTS(Select * From dbo.ParentJobProperty where PropID = @propid) 
        BEGIN
            Delete dbo.Props where PropID = @propid
            IF (@@error <> 0)
            BEGIN
                 ROLLBACK TRANSACTION Up_UpdateJobProperty
                 COMMIT   TRANSACTION Up_UpdateJobProperty
                 raiserror('Up_UpdateJobProperty: delete Property id failed: %d',18,-1,@propid)
                 Exec master..nqp_sp_error @pidx
                 return -1
            END
        END
        IF NOT EXISTS(Select * From dbo.Props where ParameterXMLPt = @parameterxmlPt)
        BEGIN
            Delete dbo.TextPt Where TextPointerID = @parameterxmlPt   
            IF (@@error <> 0)
            BEGIN
                ROLLBACK TRANSACTION Up_UpdateJobProperty
                COMMIT   TRANSACTION Up_UpdateJobProperty
                RAISERROR('Up_UpdateJobProperty: delete Text Pointer failed: %d',18,-1,@parameterxmlPt)
                Exec master..nqp_sp_error @pidx
                RETURN -1
            END
        END
        IF NOT EXISTS(Select * From dbo.Props where PrivateObjListXMLPt = @privateobjlistxmlpt and PropID <> @propid)
        BEGIN
           Delete dbo.TextPt Where TextPointerID = @privateobjlistxmlpt     
           IF (@@error <> 0)
           BEGIN
               ROLLBACK TRANSACTION Up_UpdateJobProperty
               COMMIT   TRANSACTION Up_UpdateJobProperty
               RAISERROR('Up_UpdateJobProperty: delete Text Pointer failed: %d',18,-1,@privateobjlistxmlpt)
               Exec master..nqp_sp_error @pidx
               RETURN -1
           END
       END 
END
ELSE
BEGIN
        IF Exists(SELECT * FROM dbo.ParentJobProperty WHERE JobID = @jobid and VersID = @versid)
        BEGIN
               Select @propid = PropID 
               From dbo.ParentJobProperty 
               Where JobID = @jobid and VersID = @versid
               Select @privateobjlistxmlpt = PrivateObjListXMLPt,
                      @parameterxmlPt = ParameterXMLPt
               From dbo.Props 
               Where PropID = @propid
	       Update dbo.ParentJobProperty
		Set PropID = @newpropid, 
                    VersID = @versid,
                    LangID = @langid
		WHERE JobID = @jobid and VersID = @versid
		If (@@error <> 0)
		BEGIN
	      		ROLLBACK TRANSACTION Up_UpdateJobProperty
      			COMMIT TRANSACTION Up_UpdateJobProperty
			RAISERROR('Up_UpdateJobProperty: Update ParentJobProperty returns error. new prop id %d.',18,-1,@newpropid)
      			Exec master..nqp_sp_error @pidx
                        RETURN -1
		END
                IF NOT EXISTS(Select * From dbo.Job where PropID = @propid)
	        And NOT EXISTS(Select * From dbo.ParentJobProperty where PropID = @propid) 
	        BEGIN
	              Delete dbo.Props Where PropID = @propid
	              IF (@@error <> 0)
	              BEGIN
	                   ROLLBACK TRANSACTION Up_UpdateJobProperty
	                   COMMIT TRANSACTION Up_UpdateJobProperty
	                   Raiserror('Up_UpdateJobProperty: delete Property id from props failed: %d',18,-1,@propid)
	                   Exec master..nqp_sp_error @pidx
	                   Return -1
	              END
                END
	        IF NOT EXISTS(Select * From dbo.Props where ParameterXMLPt = @parameterxmlPt)
	        BEGIN
	             Delete dbo.TextPt Where TextPointerID = @parameterxmlPt     
	             IF (@@error <> 0)
	             BEGIN
	                ROLLBACK TRANSACTION Up_UpdateJobProperty
	                COMMIT   TRANSACTION Up_UpdateJobProperty
	                raiserror('Up_UpdateJobProperty: delete text pointer from TextPt failed: %d',18,-1,@parameterxmlPt)
	                Exec master..nqp_sp_error @pidx
	                return -1
	             END
	         END 
	         IF NOT EXISTS(Select * From dbo.Props where PrivateObjListXMLPt = @privateobjlistxmlpt)
	         BEGIN
	             Delete dbo.TextPt Where TextPointerID = @privateobjlistxmlpt
	             IF (@@error <> 0)
	             BEGIN
	                ROLLBACK TRANSACTION Up_UpdateJobProperty
	                COMMIT TRANSACTION Up_UpdateJobProperty
	                Raiserror('Up_UpdateJobProperty: delete text pointer from TextPt failed: %d',18,-1,@privateobjlistxmlpt)
	                Exec master..nqp_sp_error @pidx
	                Return -1
	             END
	         END
	END
	ELSE
	BEGIN
		
		
		INSERT  dbo.ParentJobProperty(JobID,VersID,LangID, PropID)
			VALUES (@jobid, @versid, @langid, @newpropid)
		If (@@error <> 0)
		BEGIN
			ROLLBACK TRANSACTION Up_UpdateJobProperty
			COMMIT TRANSACTION Up_UpdateJobProperty
			RAISERROR('Up_UpdateJobProperty: Insert ParentJobProperty returns error.',18,-1)
   		        Exec master..nqp_sp_error @pidx
                        Return -1
                END
	END
        
        EXEC master..nq_time @mt output
	UPDATE dbo.Job 
	Set VersID = VersID | @versid, 
            BuildID = Case  
		      WHEN BuildID IS NULL Then NULL
		      Else @buildid END, 
            PropID = NULL, 
            LangID = LangID | @langid,
            ModificationTime = @mt 
	WHERE JobID = @jobid
	If (@@error <> 0)
	BEGIN
		ROLLBACK TRANSACTION Up_UpdateJobProperty
		COMMIT TRANSACTION Up_UpdateJobProperty
		RAISERROR('Up_UpdateJobProperty: Update parent Job version and build failed.',18,-1)
	        Exec master..nqp_sp_error @pidx
                Return -1
        END        
END
COMMIT TRANSACTION Up_UpdateJobProperty
Exec master..nqp_sp_done @pidx, @stime
Return 0


GO


