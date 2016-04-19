IF OBJECT_ID ( 'dbo.BPFetchKSPropertyXML', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[BPFetchKSPropertyXML]
GO






CREATE PROCEDURE dbo.[BPFetchKSPropertyXML]
(
   @ksname   NVARCHAR(256)     
)
WITH ENCRYPTION
AS
BEGIN

SET NOCOUNT ON

DECLARE @stime int, @pidx int
DECLARE @ksid int


DECLARE  @kscontent TABLE
(
    Tag     int,
    Parent  int,
    [KSPROPERTY!1!ksname]             NVARCHAR(256)   NULL,
    [KSPROPERTY!1!buildid]          NVARCHAR(128)   NULL,

    [KSPROPERTY!1!checksum]         INT             NULL,
    [Schedule!10!!xmltext]          NTEXT NULL,
    [Parameter!20!!xmltext]         NTEXT NULL,
    [ActionDef!30!!xmltext]         NTEXT NULL,
    [AdvanceConfig!40!!xmltext]     NTEXT NULL
)


BEGIN TRANSACTION


SELECT @ksid = KSID FROM dbo.[KS] WITH (NOLOCK)
WHERE UPPER(@ksname) = UPPER([Name])

if @ksid is null
BEGIN       
    
    
    
    INSERT INTO @kscontent(Tag,Parent,[KSPROPERTY!1!ksname])
        VALUES(1,null,@ksname) 
END 
ELSE
BEGIN


    
    INSERT INTO @kscontent(Tag,Parent,
                            [KSPROPERTY!1!ksname],
                            [KSPROPERTY!1!buildid],
                            [KSPROPERTY!1!checksum] )
        SELECT 1,null, [Name], BuildID, ReservedInteger1  FROM dbo.[KS] (NOLOCK)
        WHERE @ksid = KSID

    
    INSERT INTO @kscontent(Tag,Parent,[Schedule!10!!xmltext])
        SELECT 10,1, TextField FROM dbo.TextPt t (NOLOCK) 
        JOIN  dbo.[KS]  k (NOLOCK) ON k.KSScheduleXMLPt = t.TextPointerID  
        WHERE @ksid = KSID
       
    
    INSERT INTO @kscontent(Tag,Parent,[Parameter!20!!xmltext] )
        SELECT 20,1, TextField FROM dbo.TextPt t (NOLOCK) 
        JOIN  dbo.[KS] k (NOLOCK) ON k.KSParameterXMLPt = t.TextPointerID  
        WHERE @ksid = KSID
    

    
    INSERT INTO @kscontent(Tag,Parent,[ActionDef!30!!xmltext])
        SELECT 30,1, TextField FROM dbo.TextPt t (NOLOCK) 
        JOIN  dbo.[KS] k (NOLOCK) ON k.KSActionXMLPt = t.TextPointerID  
        WHERE @ksid = KSID
    
    
    INSERT INTO @kscontent(Tag,Parent,[AdvanceConfig!40!!xmltext])
       SELECT 40,1, TextField FROM dbo.TextPt t   (NOLOCK)
       JOIN  dbo.[KS] k (NOLOCK) ON k.KSAdvancedXMLPt = t.TextPointerID  
       WHERE @ksid = KSID
END
   
COMMIT TRANSACTION   
       
SELECT * from @kscontent
FOR XML EXPLICIT 

          

RETURN 0 
 
END


GO


