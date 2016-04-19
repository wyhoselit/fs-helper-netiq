IF OBJECT_ID ( 'dbo.Up_FetchKPPByKSID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[Up_FetchKPPByKSID]
GO


CREATE Procedure [dbo].[Up_FetchKPPByKSID]
        @ksid           int,
        @paramxmlpt_orig int output,
	@paramlen_orig int output,
	@paramxmlpt_new  int output,
	@paramlen_new int output
WITH ENCRYPTION
As

Declare @rc int
Declare @originksname varchar(256)
Declare @pidx int, @stime int
DECLARE @versid int

Exec master..nqp_sp_try 'Up_FetchKPPByKSID', @pidx output, @stime output

EXEC @rc = dbo.ifadmin
IF (@@error<>0)
BEGIN
   RAISERROR('Up_FetchKPPByKSID: ifadmin returns error',18,-1)
   Exec master..nqp_sp_error @pidx
   RETURN -1
END
IF (@rc=0)
BEGIN
   RAISERROR('Up_FetchKPPByKSID: non-admin user cannot perform job upgrade.',18,-1)
   Exec master..nqp_sp_error @pidx
   RETURN -1
END

SELECT @paramxmlpt_orig = KSParameterXMLPt
       FROM dbo.KS 
       Where KSID = @ksid

IF (@@rowcount <> 1 OR @paramxmlpt_orig IS NULL)
BEGIN
    Raiserror('Up_FetchKPPByKSID: select original KSParameterXMLPt from KS failed. ksid %d ',18,-1,@ksid)
    Exec master..nqp_sp_error @pidx
    Return -1
END


SELECT @originksname = Name , @versid = VersID
       From dbo.KS 
       Where KSID = @ksid

SELECT @originksname = [Proper KS Name] FROM dbo.vwVirtualKSReconciled where Name = @originksname

SELECT @paramxmlpt_new = KSParameterXMLPt
        FROM dbo.KS 
        Where Name = @originksname 
        and VersID = @versid 

IF (@paramxmlpt_new IS NULL)
BEGIN
    Raiserror('Up_FetchKPPByKSID: select new KSParameterXMLPt from KS failed. %s',18,-1,@originksname)
    Exec master..nqp_sp_error @pidx
    Return -1
END

SELECT @paramlen_orig = ISNULL(DATALENGTH(TextField),0) FROM dbo.TextPt WHERE TextPointerID = @paramxmlpt_orig
SELECT @paramlen_new  = ISNULL(DATALENGTH(TextField),0) FROM dbo.TextPt WHERE TextPointerID = @paramxmlpt_new

Exec master..nqp_sp_done @pidx, @stime
Return 0


GO


