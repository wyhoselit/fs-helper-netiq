IF OBJECT_ID ( 'dbo.CreateKSLib_KS', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateKSLib_KS]
GO


CREATE PROCEDURE [dbo].[CreateKSLib_KS]
	@libumbrellaksid int,
	@umbrellaksid int,
	@versid int  
WITH ENCRYPTION
AS
DECLARE @libksid int, @ksid int, @liblangid int, @langid int
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'CreateKSLib_KS', @pidx output, @stime output
SELECT @libksid = KSID, @langid = LangID FROM dbo.KS WHERE VirtualKSID = @libumbrellaksid AND VersID = @versid 
SELECT @ksid = KSID, @liblangid = LangID FROM dbo.KS WHERE VirtualKSID = @umbrellaksid AND VersID = @versid 
IF (@langid <> @liblangid)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateKSLib_KS: langid for LibraryKS %d does not match the langid for KS %d', 18, -1, @liblangid, @langid)
	RETURN -1
END
IF (@libksid IS NULL) OR (@ksid IS NULL)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateKSLib_KS: kslibid %d or ksid %d does not exist', 18, -1, @libksid, @ksid)
	RETURN -1
END
INSERT dbo.KSLib_KS(KSLibID, KSID) VALUES (@libksid, @ksid)
IF (@@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateKSLib_KS: failed to insert to KSLib_KS with kslibid %d or ksid %d ', 18, -1, @libksid, @ksid)
	RETURN -1
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


