IF OBJECT_ID ( 'dbo.UpdateKS', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateKS]
GO


CREATE PROCEDURE [dbo].[UpdateKS]
	@umbrellaksid int, 
	@status int,
	@platform int,
	@comment varchar(255)
WITH ENCRYPTION
AS
DECLARE @mt int
EXEC master..nq_time @mt output


IF EXISTS(SELECT * FROM VirtualKS 
	WHERE ParentVKSID IS NULL 
	AND (Status & 0x00000200) <> 0  
	AND VirtualKSID = @umbrellaksid)
BEGIN
	SELECT @platform = 0 
	DECLARE @ksplatform int
	DECLARE ksgmember CURSOR FOR
		SELECT Platform from dbo.VirtualKS 
		WHERE ParentVKSID = @umbrellaksid
	OPEN ksgmember
	Fetch Next From ksgmember INTO @ksplatform	
	WHILE (@@FETCH_STATUS = 0)
	BEGIN
		SELECT @platform = @platform | @ksplatform
		Fetch Next From ksgmember INTO @ksplatform	
	END
	DEALLOCATE ksgmember
END

IF (@platform = 0 OR @platform IS NULL)
	SELECT @platform = 0xFFFFFFFF

BEGIN TRANSACTION UpdateKS
SAVE TRANSACTION UpdateKS

UPDATE 	dbo.VirtualKS
	SET	Comment = @comment, ModificationTime = @mt, Status = @status,
	Platform = @platform
	WHERE 	VirtualKSID = @umbrellaksid
IF (@@ROWCOUNT<>1 OR @@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION UpdateKS
	COMMIT TRANSACTION UpdateKS
	RAISERROR('UpdateKS: invalid ksid, or failed to update VirtualKS, ksid %d',18,-1,@umbrellaksid)
	RETURN -1
END

UPDATE 	dbo.KS
	SET	Comment = @comment, ModificationTime = @mt, Status = @status,
	Platform = @platform
	WHERE 	VirtualKSID = @umbrellaksid
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION UpdateKS
	COMMIT TRANSACTION UpdateKS
	RAISERROR('UpdateKS: failed to update KS, ksid %d',18,-1,@umbrellaksid)
	RETURN -1
END
COMMIT TRANSACTION UpdateKS
RETURN 0


GO


