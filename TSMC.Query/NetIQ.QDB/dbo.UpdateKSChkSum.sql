IF OBJECT_ID ( 'dbo.UpdateKSChkSum', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateKSChkSum]
GO


CREATE PROCEDURE [dbo].[UpdateKSChkSum]
   @KSID            INT,
   @CHECKSUM        INT           OUTPUT
WITH ENCRYPTION
AS
BEGIN TRANSACTION UpdateKSChkSum
SAVE TRANSACTION UpdateKSChkSum

SELECT @CHECKSUM = dbo.fnIntKSChkSum (@KSID)
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('UpdateKSChkSum: error while executing fnIntKSChkSum (Value = %d) for KS (ID = %d)to the KS table', 18,-1, @CHECKSUM, @KSID)
	ROLLBACK TRANSACTION UpdateKSChkSum
	COMMIT TRANSACTION UpdateKSChkSum
	RETURN -1
END
UPDATE dbo.KS 
	SET ReservedInteger1 = @CHECKSUM 
	WHERE KSID=@KSID
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('UpdateKSChkSum: Failed to update the checksum (Value = %d) for KS (ID = %d)to the KS table', 18,-1, @CHECKSUM, @KSID)
	ROLLBACK TRANSACTION UpdateKSChkSum
	COMMIT TRANSACTION UpdateKSChkSum
	RETURN -1
END
COMMIT TRANSACTION UpdateKSChkSum
RETURN 0


GO


