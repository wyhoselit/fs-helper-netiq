IF OBJECT_ID ( 'dbo.CC_ViewServerObject_dtr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[CC_ViewServerObject_dtr]
GO





CREATE TRIGGER [dbo].[CC_ViewServerObject_dtr] ON dbo.ViewServerObject 
WITH ENCRYPTION
FOR DELETE 
AS
DECLARE @viewid int
DECLARE @srvobjid int
DECLARE @status int
DECLARE @ASSERT int
SET @ASSERT = 0	
IF (@ASSERT = 1)
BEGIN
        IF EXISTS (SELECT 1 FROM deleted WHERE Status & 0x08000000 = 0) 
        BEGIN
	        SELECT @viewid = ViewID, @srvobjid = SrvObjID, @status = Status
		        FROM deleted WHERE Status & 0x08000000 = 0
	        RAISERROR('CC_ViewServerObject_dtr: some non-mark-deleted row ViewID(%d), SrvObjID(%d), Status(%d) are deleted. Are you calling dbo.god?',
		        10,-1, @viewid, @srvobjid, @status)
        END
END
RETURN


GO


