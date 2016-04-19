IF OBJECT_ID ( 'dbo.BPCopyKS', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[BPCopyKS]
GO


CREATE PROCEDURE dbo.BPCopyKS
  @ksname          NVARCHAR(256),
  @newksname       NVARCHAR(256),
  @ksparameterxml  NTEXT = null,
  @ksschedulexml   NTEXT = null,
  @ksactionxml     NTEXT = null,
  @ksadvancedxml   NTEXT = null,
  @forceRefresh    BIT   = 0
WITH ENCRYPTION  
as
BEGIN

SET NOCOUNT ON

DECLARE @RC int
DECLARE @vksid int
DECLARE @newumbrellaksid int




BEGIN TRANSACTION

  

SELECT @vksid = dbo.fnFetchVKSIDFromName(@ksname)
IF @vksid is null
BEGIN
    RAISERROR('BPCopyKS: source ks was not found', 18, -1)
    IF @@TRANCOUNT>1  
       ROLLBACK TRANSACTION         
	RETURN -1   
END


SELECT  @newumbrellaksid = dbo.fnFetchVKSIDFromName( @newksname)


IF @newumbrellaksid is not null AND @forceRefresh=1
BEGIN
    EXEC @RC = [dbo].[DeleteKSByName] @ksname=@newksname
    IF @RC <> 0
    BEGIN
      RAISERROR('BPCopyKS: Delete KS by name failed',18,-1)
      IF @@TRANCOUNT>0
          ROLLBACK TRANSACTION
      RETURN @RC
    END    
    SET @newumbrellaksid= null
END

DECLARE @newkscomment NVARCHAR(255)
SELECT @newkscomment = Comment FROM dbo.VirtualKS WHERE @vksid = VirtualKSID 

  
if @newumbrellaksid is null
BEGIN 
   EXEC @RC = [dbo].[CopyKS] @vksid, @newksname, @newumbrellaksid OUTPUT , @newkscomment
   IF @RC <> 0
   BEGIN
      RAISERROR('BPCopyKS: Copy KS failed',18,-1)
      IF @@TRANCOUNT>0
          ROLLBACK TRANSACTION
      RETURN @RC
   END 
END 




DECLARE @updateparam bit
DECLARE @updatesched bit
DECLARE @updateaction bit
DECLARE @updateadvance bit
DECLARE @versid INT

SELECT @versid=VersID FROM dbo.KS WHERE VirtualKSID=  @newumbrellaksid  

IF @ksparameterxml is not null or 
   @ksschedulexml is not null  or     
   @ksactionxml is not null or
   @ksadvancedxml is not null  
BEGIN

  SET @updateparam = CASE WHEN @ksparameterxml is not null THEN 1 ELSE 0 END       
  SET @updatesched=  CASE WHEN @ksschedulexml is not null THEN 1 ELSE 0 END
  SET @updateaction= CASE WHEN @ksactionxml is not null THEN 1 ELSE 0 END
  SET @updateadvance=CASE WHEN @ksadvancedxml is not null THEN 1 ELSE 0 END
    
     
     
    EXEC @RC = [dbo].[UpdateKSProperty] 
                        @umbrellaksid=@newumbrellaksid, 
                        @versid=@versid, 
                        @updateds=0, @ksdatasourcexml=null, 
                        @updateparam=@updateparam, @ksparameterxml=@ksparameterxml, 
                        @updatesched=@updatesched, @ksschedulexml=@ksschedulexml, 
                        @updateaction=@updateaction, @ksactionxml=@ksactionxml, 
                        @updateadvance=@updateadvance, @ksadvancedxml=@ksadvancedxml
                
    IF @RC <> 0
    BEGIN                
       RAISERROR('BPCopyKS: Update KS Property had error',18,-1)
       IF @@TRANCOUNT>0
           ROLLBACK TRANSACTION
       RETURN @RC
    END                
END                



COMMIT TRANSACTION

RETURN 0
END 


GO


