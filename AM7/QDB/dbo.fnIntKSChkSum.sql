IF OBJECT_ID ( 'dbo.fnIntKSChkSum', 'FN' ) IS NOT NULL
DROP FUNCTION [dbo].[fnIntKSChkSum]
GO


CREATE FUNCTION [dbo].[fnIntKSChkSum]
(
   @KSID   INT
)
RETURNS INT
WITH ENCRYPTION
AS
BEGIN
   DECLARE @KSScriptXMLPt	INT
   DECLARE @KSDataSourceXMLPt   INT
   DECLARE @KSParameterXMLPt    INT
   DECLARE @KSScheduleXMLPt     INT
   DECLARE @KSActionXMLPt       INT
   DECLARE @KSAdvancedXMLPt     INT
   DECLARE @KSObjListXMLPt      INT
   DECLARE @chkSumBuf           VARCHAR(8000)

   SELECT @KSScriptXMLPt        = KSScriptXMLPt,
          @KSDataSourceXMLPt    = KSDataSourceXMLPt,
          @KSParameterXMLPt     = KSParameterXMLPt,
          @KSScheduleXMLPt      = KSScheduleXMLPt,
          @KSActionXMLPt        = KSActionXMLPt,
          @KSAdvancedXMLPt      = KSAdvancedXMLPt,
          @KSObjListXMLPt       = KSObjListXMLPt
   FROM dbo.KS INNER JOIN dbo.KSScript ON KS.KSID = KSScript.KSID
   WHERE KS.KSID = @KSID

   SET @chkSumBuf = ''
   SET @chkSumBuf = @chkSumBuf + CAST(dbo.fnIntTextPtChkSum(@KSScriptXMLPt)     AS VARCHAR(20))
   SET @chkSumBuf = @chkSumBuf + CAST(dbo.fnIntTextPtChkSum(@KSDataSourceXMLPt) AS VARCHAR(20))
   SET @chkSumBuf = @chkSumBuf + CAST(dbo.fnIntTextPtChkSum(@KSParameterXMLPt)  AS VARCHAR(20))
   SET @chkSumBuf = @chkSumBuf + CAST(dbo.fnIntTextPtChkSum(@KSScheduleXMLPt)   AS VARCHAR(20))
   SET @chkSumBuf = @chkSumBuf + CAST(dbo.fnIntTextPtChkSum(@KSActionXMLPt)     AS VARCHAR(20))
   SET @chkSumBuf = @chkSumBuf + CAST(dbo.fnIntTextPtChkSum(@KSAdvancedXMLPt)   AS VARCHAR(20))
   SET @chkSumBuf = @chkSumBuf + CAST(dbo.fnIntTextPtChkSum(@KSObjListXMLPt)    AS VARCHAR(20))

   RETURN CHECKSUM(@chkSumBuf)
END


GO


