IF OBJECT_ID ( 'dbo.CheckLicToAddMachine', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CheckLicToAddMachine]
GO


CREATE PROCEDURE [dbo].[CheckLicToAddMachine] ( @machines int output, @LicQty int output)
WITH ENCRYPTION
AS

Declare @expires int, @now int
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'CheckLicToAddMachine', @pidx output, @stime output
EXEC master..nq_now @now output

SELECT @LicQty= 0
Select @machines = count(*) From dbo.Object (NOLOCK) WHERE TypeID = 2 
	AND Status & 0x08000000 <> 0x08000000


if Exists (SELECT * FROM dbo.licensesum (NOLOCK) WHERE id = 163 AND qty^0xAFB =0)
Begin
  if Exists (SELECT * FROM dbo.licensesum (NOLOCK) WHERE id = 155 
	AND (expiration^0xAFB  = 0xFFFFFFFF OR expiration^0xAFB  > @now ))
  BEGIN	
	SELECT @LicQty = sum(qty^0xAFB)-5 FROM dbo.licensesum (NOLOCK)
	  WHERE id = 155 
		AND (expiration^0xAFB  = 0xFFFFFFFF 
		OR expiration^0xAFB  > @now )
	if @LicQty > 30 
		Set @LicQty =30
  END
  else  
	SELECT @LicQty = -1
End
ELSE	
	SELECT @LicQty = -1
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


