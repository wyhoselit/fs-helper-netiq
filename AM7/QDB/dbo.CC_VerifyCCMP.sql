IF OBJECT_ID ( 'dbo.CC_VerifyCCMP', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_VerifyCCMP]
GO




CREATE PROCEDURE [dbo].[CC_VerifyCCMP]
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'CC_VerifyCCMP', @pidx output, @stime output

DECLARE @mgguidstr varchar(36)
DECLARE @rc  int
DECLARE @grc int
SET @grc 	= 0
SET @rc		= 0
DECLARE @ASSERT int
SET @ASSERT = 1

RETURN 0


GO


