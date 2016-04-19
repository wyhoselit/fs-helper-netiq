IF OBJECT_ID ( 'dbo.GetAutoAckConfig', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetAutoAckConfig]
GO


CREATE PROCEDURE [dbo].[GetAutoAckConfig]
  @ackseverity int output,
  @mostsevere int output
WITH ENCRYPTION
AS
DECLARE @rc int, @g_autoack int, @g_minsev int
 EXEC @rc = dbo.GetGlobalPref 22 , @g_autoack output
 EXEC @rc = dbo.GetGlobalPref  5 , @g_minsev output
    
 SELECT @ackseverity = @g_autoack
 SELECT @mostsevere = @g_minsev
 RETURN 0


GO


