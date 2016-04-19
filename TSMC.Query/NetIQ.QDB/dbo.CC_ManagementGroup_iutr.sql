IF OBJECT_ID ( 'dbo.CC_ManagementGroup_iutr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[CC_ManagementGroup_iutr]
GO


CREATE TRIGGER [dbo].[CC_ManagementGroup_iutr] ON dbo.CC_ManagementGroup 
WITH ENCRYPTION
FOR INSERT, UPDATE 
AS
DECLARE @mt int
EXEC master..nq_time @mt output
UPDATE dbo.CC_ManagementGroup
	SET ModificationTime = @mt
	FROM dbo.CC_ManagementGroup MG, inserted
	WHERE MG.MGGUID = inserted.MGGUID
IF (@@ERROR <> 0)
        BEGIN
	      RAISERROR('CC_ManagementGroup_iutr: Failed to update ModificationTime.',18,-1)
	      ROLLBACK TRANSACTION
        END


GO


