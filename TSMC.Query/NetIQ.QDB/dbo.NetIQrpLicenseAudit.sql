IF OBJECT_ID ( 'dbo.NetIQrpLicenseAudit', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[NetIQrpLicenseAudit]
GO


CREATE PROCEDURE [dbo].[NetIQrpLicenseAudit]
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @qty int, @numserver int, 
        @now int, @stime int,@pidx int,
	@viewname varchar(20),@displayname varchar(255),@rc int, @severity int

DECLARE @error int, @rowcount int, @id int
DECLARE @w_id int, @w_viewname varchar(128), @w_qty int
DECLARE @w_id2 int, @w_qty2 int


EXEC @rc = dbo.NetIQrpHelperMntColumn
IF @rc <> 0	
BEGIN
	
	EXEC @rc = dbo.LicenseAudit 1
	
	EXEC master..nq_now @now out
	
	
	SELECT viewname as 'View', 
		displayname as 'Component', 
		CASE WHEN licqty>15000000 THEN 'Unlimited' ELSE CONVERT(varchar(20),licqty) END AS 'Total<br>licenses<br>available*',
		qty as 'Licenses<br>in use*',
		CASE WHEN qty<=licqty THEN 'OK' ELSE 'PLEASE PURCHASE '+ CAST((qty-licqty) AS varchar) + '<br>MORE LICENSE(S)' 
		END AS 'Compliance' 
		FROM dbo.LicenseDeployed (NOLOCK) WHERE ISNULL(viewname, '') <> 'NTLite'
		AND licqty <> -89898989  

	
	SELECT	displayname as 'Component',
		CASE WHEN qty^0xAFB = -1
			THEN 'Unlimited'
			ELSE CAST(qty^0xAFB as varchar)
			END as 'Number of<br>Permanent<br>Licenses'
	FROM	dbo.licensesum (NOLOCK)
	WHERE	expiration^0xAFB = 0xFFFFFFFF 
	AND	viewname IS NOT NULL
	AND	qty^0xAFB <> 0
	AND	id NOT IN (SELECT id FROM dbo.licensesumBundle)
	AND	status & 0x01 = 1
	AND	ISNULL(viewname,'') <> 'NTLite'

	
	SELECT	displayname as 'Component',
		CASE WHEN qty^0xAFB = -1
			THEN 'Unlimited'
			ELSE CAST(qty^0xAFB as varchar)
			END as 'Number of<br>Permanent<br>Bundled<br>Licenses'
	FROM	dbo.licensesum (NOLOCK)
	WHERE	expiration^0xAFB = 0xFFFFFFFF 
	AND	qty^0xAFB <> 0
	AND	id IN (SELECT DISTINCT id FROM dbo.licensesumBundle (NOLOCK))
	AND	ISNULL(viewname,'') <> 'NTLite'
	

	
	SELECT	A.displayname as 'Component',
		
		
		ISNULL(B.qty,0) 'Licenses<br>are in Use', 
		CASE WHEN A.expiration^0xAFB > @now
			THEN 'Expires ' + CAST(DATEADD(second, A.expiration^0xAFB - @now, GETDATE()) AS VARCHAR)
			ELSE 'Expired' END as 'Expiration'
	FROM	dbo.licensesum A (NOLOCK), dbo.LicenseDeployed B (NOLOCK)
	WHERE	A.qty^0xAFB = 0
	AND	A.expiration^0xAFB > 0
	AND	A.id NOT IN (SELECT id FROM dbo.licensesumBundle (NOLOCK))
	AND	A.status & 0x01 = 1
	AND	ISNULL(A.viewname,'') <> 'NTLite'
	AND 	B.licqty = -89898989  
	AND	A.id = B.id

	
	SELECT	displayname as 'Component',
		CASE WHEN expiration^0xAFB > @now
			THEN 'Expires ' + CAST(DATEADD(second, expiration^0xAFB - @now, GETDATE()) AS VARCHAR)
			ELSE 'Expired' END as 'Expiration'
	FROM	dbo.licensesum
	WHERE	expiration^0xAFB > 0
	AND	qty^0xAFB = 0
	AND	id IN (SELECT DISTINCT id FROM dbo.licensesumBundle (NOLOCK))
	AND	ISNULL(viewname,'') <> 'NTLite'
END
ELSE
BEGIN	
	EXEC dbo.rpLicsummary4x
END

SET NOCOUNT OFF


GO


