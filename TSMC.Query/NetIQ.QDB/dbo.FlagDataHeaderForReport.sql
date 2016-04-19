IF OBJECT_ID ( 'dbo.FlagDataHeaderForReport', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FlagDataHeaderForReport]
GO


CREATE PROCEDURE [dbo].[FlagDataHeaderForReport]
	@dataid int, 
	@status int  
WITH ENCRYPTION
AS
IF @status <> 1 
	SET @status = NULL
IF (@dataid IS NULL) OR (@dataid = 0) 
BEGIN
	UPDATE dbo.ArchiveDataHeader
	 SET QDW_Flag = @status
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('FlagDataHeaderForReport: failed to update ArchiveDataHeader.QDW_Flag',18,-1)
		RETURN -1
	END
	UPDATE dbo.DataHeader
	 SET QDW_Flag = @status
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('FlagDataHeaderForReport: failed to update DataHeader.QDW_Flag',18,-1)
		RETURN -1
	END
	RETURN 0
END
UPDATE dbo.ArchiveDataHeader
 SET QDW_Flag= @status
  WHERE DataID = @dataid
IF (@@ERROR <> 0) 
BEGIN
	RAISERROR('FlagDataHeaderForReport: failed to update ArchiveDataHeader.QDW_Flag for DataID = %d',18,-1, @dataid)
	RETURN -1
END
UPDATE dbo.DataHeader
 SET QDW_Flag= @status
  WHERE DataID = @dataid
IF (@@ERROR <> 0) 
BEGIN
	RAISERROR('FlagDataHeaderForReport: failed to update DataHeader.QDW_Flagfor DataID = %d',18,-1, @dataid)
	RETURN -1
END
RETURN 0


GO


