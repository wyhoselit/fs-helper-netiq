IF OBJECT_ID ( 'dbo.Up_FetchActionKPP', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[Up_FetchActionKPP]
GO


CREATE Procedure [dbo].[Up_FetchActionKPP]
  	@actionid int,
	@actionname varchar(256) output,
        @paramxmlpt_orig int output,
	@paramlen_orig int output,
	@paramxmlpt_new  int output,
	@paramlen_new int output
WITH ENCRYPTION
As

Declare @pidx int, @stime int
Declare @rc int
Declare @parentaction int
DECLARE @versid int
Exec master..nqp_sp_try 'Up_FetchActionKPP', @pidx output, @stime output

EXEC @rc = dbo.ifadmin
IF (@@error<>0)
BEGIN
    RAISERROR('Up_FetchActionKPP: ifadmin returns error',18,-1)
    Exec master..nqp_sp_error @pidx
    RETURN -1
END
IF (@rc=0)
BEGIN
    RAISERROR('Up_FetchActionKPP: non-admin user cannot perform job upgrade.',18,-1)
    Exec master..nqp_sp_error @pidx
    RETURN -1
END




IF EXISTS(SELECT * From dbo.ActionParentProperty Where ActionID = @actionid)
   Select @parentaction = 1
Else
   Select @parentaction = 0

IF (@parentaction = 1)
BEGIN
   SELECT @actionname = ActionName From dbo.ActionTmpl Where ActionID = @actionid
   SELECT @paramxmlpt_orig = P.ParameterXMLPt, @versid = MAX(A.VersID)
   FROM dbo.ActionParentProperty A, dbo.Props P
   WHERE A.ActionID = @actionid And
         A.PropID = P.PropID
   GROUP BY P.ParameterXMLPt
END
ELSE
BEGIN
   SELECT @actionname = A.ActionName, @versid = J.VersID, @paramxmlpt_orig = P.ParameterXMLPt
       FROM  dbo.ActionTmpl A, dbo.Props P , dbo.Job J
       WHERE A.ActionID = @actionid And
	     A.PropID =  P.PropID 
	AND A.OwnerJobID = J.JobID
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


SELECT @paramxmlpt_new  = KSParameterXMLPt
	FROM dbo.KS 
	WHERE UPPER(Name) = UPPER(@actionname)
	AND VersID = @versid

If ((@paramxmlpt_orig IS NULL) Or (@paramxmlpt_new IS NULL))
BEGIN
	RAISERROR ('Up_FetchActionKPP: Either paramxml pointer is null: orig=%d, new=%d',18,-1,  @paramxmlpt_orig, @paramxmlpt_new)
	Exec master..nqp_sp_error @pidx
        Return -1
END

SELECT @paramlen_orig = ISNULL(DATALENGTH(TextField),0) FROM dbo.TextPt WHERE TextPointerID = @paramxmlpt_orig
SELECT @paramlen_new  = ISNULL(DATALENGTH(TextField),0) FROM dbo.TextPt WHERE TextPointerID = @paramxmlpt_new

Exec master..nqp_sp_done @pidx, @stime

Return 0


GO


