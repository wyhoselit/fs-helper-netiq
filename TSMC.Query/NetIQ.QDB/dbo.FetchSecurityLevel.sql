IF OBJECT_ID ( 'dbo.FetchSecurityLevel', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchSecurityLevel]
GO


CREATE PROCEDURE [dbo].[FetchSecurityLevel] @isUnix int, @level int OUTPUT
WITH ENCRYPTION 
AS
DECLARE @pidx int, @stime int
DECLARE @error int, @rowcount int
DECLARE @dummy int, @SectionName varchar(255)
exec master..nqp_sp_try 'FetchSecurityLevel', @pidx output, @stime output

IF (@isUnix = 0)
	SET @SectionName = 'WINDOWSSECCOM'
ELSE
	SET @SectionName = 'UNIXSECCOM'

SELECT @level = CAST(Value AS INT ) 
	FROM dbo.Preference
	WHERE SectionName = @SectionName
	AND KeyName = 'LSR'
SELECT @error=@@ERROR, @rowcount = @@ROWCOUNT
IF (@rowcount<>1)
BEGIN


	EXEC dbo.UpdateSecurityLevel @isUnix, 0, @dummy output 
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR ( 'FetchSecurityLevel: make default entry.', 18, -1) 
		exec master..nqp_sp_error @pidx
		RETURN -1
	END
	SET @level = 0
END
IF (@error<>0)
BEGIN
	RAISERROR ( 'FetchSecurityLevel: failed to fetch pref entry', 18, -1) 
	exec master..nqp_sp_error @pidx
	RETURN -1
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


