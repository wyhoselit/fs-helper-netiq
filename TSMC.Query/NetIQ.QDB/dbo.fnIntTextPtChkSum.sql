IF OBJECT_ID ( 'dbo.fnIntTextPtChkSum', 'FN' ) IS NOT NULL
DROP FUNCTION [dbo].[fnIntTextPtChkSum]
GO


CREATE FUNCTION [dbo].[fnIntTextPtChkSum]
(
   @TEXTPOINTERID   INT
)
RETURNS INT
WITH ENCRYPTION
AS
BEGIN
   IF (@TEXTPOINTERID IS NULL OR @TEXTPOINTERID=-1)
      RETURN 0

   DECLARE @chkSumBuf   VARCHAR(8000)
   DECLARE @dataBuf     VARCHAR(8000)
   DECLARE @dataLen     INT
   DECLARE @pos         INT 

   SELECT @dataLen=DATALENGTH(TextField) FROM dbo.TextPt WHERE TextPointerID=@TEXTPOINTERID
   SELECT @pos = 1
   SELECT @chkSumBuf = ''
   WHILE (@pos < @dataLen)
   BEGIN
      SELECT @dataBuf=SUBSTRING(TextField, @pos, 8000) FROM TextPt WHERE TextPointerID=@TEXTPOINTERID
      SELECT @chkSumBuf = @chkSumBuf + CAST(CHECKSUM(@dataBuf) AS VARCHAR(20))
      SELECT @pos = @pos + 8000
   END
   RETURN CHECKSUM(@chkSumBuf) + @dataLen
END


GO


