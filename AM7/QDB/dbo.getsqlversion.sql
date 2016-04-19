IF OBJECT_ID ( 'dbo.getsqlversion', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[getsqlversion]
GO


CREATE PROCEDURE [dbo].[getsqlversion]
    @sqlversion int output
WITH ENCRYPTION
AS
DECLARE @version int
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'getsqlversion', @pidx output, @stime output
SELECT @version = @@microsoftversion
IF (@version = 406271) 
	SELECT @sqlversion = 65
ELSE IF  (@version >=  117441135)  
	SELECT @sqlversion = 70
ELSE
	SELECT @sqlversion = 0	
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


