IF OBJECT_ID ( 'dbo.Up_FetchJobKPP', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[Up_FetchJobKPP]
GO


CREATE Procedure [dbo].[Up_FetchJobKPP]
  	@jobid int,
	@ksname varchar(256) output,
    @paramxmlpt_orig int output,
	@paramlen_orig int output,
	@paramxmlpt_new  int output,
	@paramlen_new int output
WITH ENCRYPTION
As
Declare @rc int
Declare @pidx int, @stime int
Declare @version int
DECLARE @rowcount int
DECLARE @error int
Exec master..nqp_sp_try 'Up_FetchJobKPP', @pidx output, @stime output

EXEC @rc = dbo.ifadmin
IF (@@error<>0)
BEGIN
   RAISERROR('Up_FetchJobKPP: ifadmin returns error',18,-1)
   Exec master..nqp_sp_error @pidx
   RETURN -1
END
IF (@rc=0)
BEGIN
   RAISERROR('Up_FetchJobKPP: non-admin user cannot perform job upgrade.',18,-1)
   Exec master..nqp_sp_error @pidx
   RETURN -1
END


SELECT @ksname = KSName 
       FROM dbo.Job 
       WHERE JobID = @jobid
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

SELECT @version = MAX(VersID) 
	FROM dbo.KS (NOLOCK)
	WHERE Name = @ksname


IF EXISTS(SELECT * FROM dbo.Job WHERE JobID = @jobid and ParentJobID IS NULL)
BEGIN
	SELECT @paramxmlpt_orig = P.ParameterXMLPt
	FROM  dbo.ParentJobProperty PJ,dbo.Props P 
   	WHERE PJ.JobID  = @jobid And
	      PJ.PropID = P.PropID And
	      PJ.VersID = @version
	SELECT @rowcount = @@ROWCOUNT, @error = @@ERROR
        IF (@error<>0)
        BEGIN
	     RAISERROR ('Up_FetchJobKPP: Select ParameterXMLPt failed %d.',18,-1,  @paramxmlpt_orig)
	     Exec master..nqp_sp_error @pidx
             Return -1
        END   
	IF (@rowcount = 0)  
	BEGIN
		SELECT @paramxmlpt_orig = P.ParameterXMLPt
		FROM  dbo.ParentJobProperty PJ,dbo.Props P 
	   	WHERE PJ.JobID  = @jobid And
		      PJ.PropID = P.PropID
		IF (@@ERROR<>0)
		BEGIN
		     RAISERROR ('Up_FetchJobKPP: Select ParameterXMLPt failed second time %d.',18,-1,  @paramxmlpt_orig)
		     Exec master..nqp_sp_error @pidx
	             Return -1
		END
	END
END
Else
BEGIN
  	SELECT @paramxmlpt_orig = P.ParameterXMLPt
	FROM dbo.Job J, dbo.Props P
	WHERE J.JobID = @jobid And
	      J.PropID = P.PropID
        IF (@@error<>0 Or @@rowcount <> 1)
        BEGIN
	     RAISERROR ('Up_FetchJobKPP: Select ParameterXMLPt failed %d.',18,-1,  @paramxmlpt_orig)
	     Exec master..nqp_sp_error @pidx
             Return -1
        END
END


SELECT @paramxmlpt_new  = KSParameterXMLPt
	FROM dbo.KS 
	WHERE UPPER(Name) = UPPER(@ksname)
	AND VersID = @version

IF (@@error<>0 Or @@rowcount <> 1)
BEGIN
     RAISERROR ('Up_FetchJobKPP: Select KSParameterXMLPt failed %d.',18,-1,  @paramxmlpt_new)
     Exec master..nqp_sp_error @pidx
     Return -1
END
If ((@paramxmlpt_orig IS NULL) Or (@paramxmlpt_new IS NULL))
BEGIN
	RAISERROR ('Up_FetchJobKPP: Either paramxml pointer is null: orig=%d, new=%d',18,-1,  @paramxmlpt_orig, @paramxmlpt_new)
        Exec master..nqp_sp_error @pidx
	Return -1
END

SELECT @paramlen_orig = ISNULL(DATALENGTH(TextField),0) FROM dbo.TextPt WHERE TextPointerID = @paramxmlpt_orig
SELECT @paramlen_new  = ISNULL(DATALENGTH(TextField),0) FROM dbo.TextPt WHERE TextPointerID = @paramxmlpt_new

Exec master..nqp_sp_done @pidx, @stime
Return 0


GO


