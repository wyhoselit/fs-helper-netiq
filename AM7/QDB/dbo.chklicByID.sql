IF OBJECT_ID ( 'dbo.chklicByID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[chklicByID]
GO


CREATE PROCEDURE [dbo].[chklicByID]
   @id int,
   @expiration int output
WITH ENCRYPTION
AS
DECLARE @qty int, @now int
EXEC master..nq_now @now output
SELECT @qty=qty^0xAFB,@expiration=expiration^0xAFB
 FROM dbo.licensesum (NOLOCK)
  WHERE id = @id
IF (@@ROWCOUNT <> 1 OR @@ERROR <> 0)
BEGIN
    RAISERROR('chklicByID: invalid component id %d',18,-1,@id) 
    RETURN -1
END
IF (@expiration < @now AND @expiration <> 0xFFFFFFFF AND @qty = 0)
BEGIN
    RAISERROR('chklicByID: componentid %d license has expired or no license',18,-1, @id) 
    RETURN -1
END
RETURN 0


GO


