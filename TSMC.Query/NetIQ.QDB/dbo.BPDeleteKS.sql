IF OBJECT_ID ( 'dbo.BPDeleteKS', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[BPDeleteKS]
GO


CREATE PROCEDURE dbo.[BPDeleteKS]
(   
    @ksname  NVARCHAR(256) = null,
    @ksgname NVARCHAR(128) = null      
)
WITH ENCRYPTION
AS
BEGIN

SET NOCOUNT ON

DECLARE @RC INT
DECLARE @vksgid  INT
DECLARE @virtualksid INT


BEGIN TRANSACTION


IF @ksgname is not null and @ksname is not null
BEGIN
    SELECT @vksgid = VirtualKSID 
        FROM dbo.VirtualKS 
        WHERE [Name] = @ksgname AND (Status&0x200)=0x200    
    IF @vksgid is null
    BEGIN
        RAISERROR('BPDeleteKS: KS does not exist',10,-1)           
        ROLLBACK TRANSACTION
        RETURN 1
    END 
    SET @ksname = LTRIM(STR(@vksgid))+':'+@ksname        
END    

IF @ksname is not null
BEGIN
   
    SELECT @virtualksid = VirtualKSID 
        FROM dbo.VirtualKS 
        WHERE Name = @ksname 
    
    IF (@virtualksid IS NOT NULL)
    BEGIN
        IF (@ksgname is null)
            AND EXISTS(SELECT * FROM dbo.Job Where Charindex(Convert(varchar(20),@virtualksid),KSName)<>0 and Status&0x08000000=0)
        BEGIN
           RAISERROR('BPDeleteKS: Jobs are still running, ksname=%s',18,-1,@ksname)
           IF @@TRANCOUNT>0
                ROLLBACK TRANSACTION
            RETURN 1
        END

        EXEC @RC = dbo.DeleteKS @virtualksid 
        IF (@@ERROR<>0 OR @RC<>0 OR @RC IS NULL)
        BEGIN
           RAISERROR('BPDeleteKS: DeleteKS failed, ksname=%s',18,-1,@ksname)
           IF @@TRANCOUNT>0
                ROLLBACK TRANSACTION
            RETURN 1
        END
    END

END


COMMIT TRANSACTION

RETURN 0
 
END


GO


