IF OBJECT_ID ( 'dbo.BPCreateKSBagMember', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[BPCreateKSBagMember]
GO


CREATE PROCEDURE dbo.[BPCreateKSBagMember]
  @ksgname         NVARCHAR(256) = null,
  @ksname          NVARCHAR(256) = null,
  @newksname       NVARCHAR(256) = null,  
  @newcomment      NVARCHAR(255) = NULL,
  @ksparameterxml  NTEXT = null,
  @ksschedulexml   NTEXT = null,
  @ksactionxml     NTEXT = null,
  @ksadvancedxml   NTEXT = null,
  @forceRefresh    BIT   = 0
  
WITH ENCRYPTION
AS
BEGIN

SET NOCOUNT ON

DECLARE @RC                     int
DECLARE @vksgid                 int    
DECLARE @srcvksid               int    
DECLARE @vksid                  int    
DECLARE @newumbrellaksid        int
DECLARE @newksnameHYBRID        NVARCHAR(256)  


BEGIN TRANSACTION
  

SELECT @vksgid = VirtualKSID FROM dbo.VirtualKS WHERE Name = @ksgname AND IsKSBAG=1
IF @vksgid is null
BEGIN
    RAISERROR('BPCreateKSBagMember: ksg (%s) was not found', 18, -1, @ksgname)
    ROLLBACK TRANSACTION         
	RETURN -1   
END 


SELECT @srcvksid = dbo.fnFetchVKSIDFromName(@ksname)
IF @srcvksid is null
BEGIN
    RAISERROR('BPCreateKSBagMember: source ks (%s) was not found', 18, -1, @ksname)
    IF @@TRANCOUNT>0
        ROLLBACK TRANSACTION         
	RETURN -1   
END


SET  @newksnameHYBRID = LTRIM(STR(@vksgid))+':'+@newksname
SELECT @vksid = dbo.fnFetchVKSIDFromName(@newksnameHYBRID)


IF @vksid is not null AND @forceRefresh=1
BEGIN
    EXEC @RC = .[dbo].[DeleteKSByName] @ksname=@newksnameHYBRID
    IF @RC <> 0
    BEGIN
      RAISERROR('BPCreateKSBagMember: Delete KS by name failed',18,-1)
      IF @@TRANCOUNT>0
          ROLLBACK TRANSACTION
      RETURN @RC
    END    
    SET @vksid= null
END


IF @vksid is null
BEGIN
    
    EXEC @RC=dbo.CreateKSBagMember @vksgid,@srcvksid,@newksnameHYBRID,@vksid OUTPUT
    IF @RC <> 0
    BEGIN
        RAISERROR('BPCreateKSBagMember: Could create bag member', 18,-1)
        IF @@TRANCOUNT>0
            ROLLBACK TRANSACTION
        RETURN @RC    
    END  
END


if @newcomment  is not null
    UPDATE dbo.VirtualKS
        SET Comment = @newcomment
        WHERE @vksid = VirtualKSID


DECLARE @updateparam BIT
DECLARE @updatesched BIT
DECLARE @updateaction BIT
DECLARE @updateadvance BIT
DECLARE @versid INT



SELECT      @versid =  VersID FROM dbo.KS WHERE @vksid=  VirtualKSID  

IF @ksparameterxml is not null or 
   @ksschedulexml is not null  or     
   @ksactionxml is not null or
   @ksadvancedxml is not null  
BEGIN
SET @updateparam = CASE WHEN @ksparameterxml is not null THEN 1 ELSE 0 END       
SET @updatesched=CASE WHEN @ksschedulexml is not null THEN 1 ELSE 0 END
SET @updateaction=CASE WHEN @ksactionxml is not null THEN 1 ELSE 0 END
SET @updateadvance=CASE WHEN @ksadvancedxml is not null THEN 1 ELSE 0 END

     
     
    EXEC @RC = [dbo].[UpdateKSProperty]  @umbrellaksid=@vksid, 
        @versid=@versid, 
        @updateds=0,@ksdatasourcexml=null, 
        @updateparam=@updateparam, @ksparameterxml=@ksparameterxml,
        @updatesched=@updatesched, @ksschedulexml=@ksschedulexml, 
        @updateaction=@updateaction, @ksactionxml=@ksactionxml,
        @updateadvance=@updateadvance, @ksadvancedxml=@ksadvancedxml

    IF @RC <> 0
    BEGIN                
       RAISERROR('BPCreateKSBagMember: Update KS Property had error',18,-1)
       IF @@TRANCOUNT>0
           ROLLBACK TRANSACTION
       RETURN @RC
    END                
END 
COMMIT TRANSACTION
RETURN 0
END 


GO


