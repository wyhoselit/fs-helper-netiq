IF OBJECT_ID ( 'dbo.BPCreateKSBag', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[BPCreateKSBag]
GO


CREATE PROCEDURE dbo.[BPCreateKSBag]
(
    @ksgname NVARCHAR(128),
    @comment varchar(255)
)
WITH ENCRYPTION
AS
BEGIN
SET NOCOUNT ON

DECLARE @RC int
DECLARE @virtualksid int

BEGIN TRANSACTION


SELECT @virtualksid = VirtualKSID FROM dbo.VirtualKS WHERE Name = @ksgname AND Status & 0x200 = 0x200
IF @virtualksid is null
BEGIN
    
    EXEC @RC =  [dbo].[CreateKSBag] @name=@ksgname,@iconid=NULL,@platform=null,@status=0x200,@comment=@comment,@virtualksid=@virtualksid OUTPUT
    IF @RC <> 0
    BEGIN
        RAISERROR('BPCreateKSBag: Could not create the KSG',18,-1)
        ROLLBACK TRANSACTION
        RETURN -1
    END
END


COMMIT TRANSACTION

END


GO


