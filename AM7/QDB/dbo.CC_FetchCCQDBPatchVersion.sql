IF OBJECT_ID ( 'dbo.CC_FetchCCQDBPatchVersion', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_FetchCCQDBPatchVersion]
GO




CREATE PROCEDURE [dbo].[CC_FetchCCQDBPatchVersion]
	@repver nvarchar(256) output,
	@ccpatchver nvarchar(256) output
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'CC_FetchCCQDBPatchVersion', @pidx output, @stime output
SELECT @repver = Version
	FROM dbo.Version v1
	WHERE v1.Component = 'Repository'
IF (@@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_FetchCCQDBPatchVersion: failed to SELECT @repver = Version....',18,-1)
	RETURN -1
END
SELECT @ccpatchver = Version
	FROM dbo.Version
	WHERE Component = 'CCQDBUpgrader'
IF (@@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_FetchCCQDBPatchVersion: failed to SELECT @ccpatchver = Version....',18,-1)
	RETURN -1
END

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


