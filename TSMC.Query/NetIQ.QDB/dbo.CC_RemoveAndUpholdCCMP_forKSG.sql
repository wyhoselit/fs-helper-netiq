IF OBJECT_ID ( 'dbo.CC_RemoveAndUpholdCCMP_forKSG', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_RemoveAndUpholdCCMP_forKSG]
GO





CREATE PROCEDURE [dbo].[CC_RemoveAndUpholdCCMP_forKSG] @ksgname varchar(256)
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @isAdmin int
SET @isAdmin = 0
EXEC @isAdmin = dbo.ifadmin
IF (@isAdmin <> 1)
BEGIN
	RAISERROR('CC_RemoveAndUpholdCCMP_forKSG: You need to be an admin.',18,-1)
	RETURN -1
END

IF NOT EXISTS (SELECT 1 FROM dbo.CC_MonitoringPolicy WHERE KSGName = @ksgname AND IsDeleted = 0)
BEGIN
	RETURN 0
END

DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'CC_RemoveAndUpholdCCMP_forKSG', @pidx output, @stime output

DECLARE @mgguid uniqueidentifier
DECLARE @localmgid int
DECLARE @rc int
DECLARE @grc int
SET @rc = 0
SET @grc = 0

DECLARE ccmpcursor CURSOR FOR 
	SELECT mg.MGGUID, mg.LocalMGID, mp.KSGName
	FROM dbo.CC_ManagementGroup mg, dbo.CC_MonitoringPolicy mp
	WHERE mg.LocalMGID = mp.LocalMGID
	AND mp.KSGName = @ksgname
	AND mp.IsDeleted = 0
OPEN ccmpcursor
FETCH NEXT FROM ccmpcursor INTO @mgguid, @localmgid, @ksgname
WHILE (@@FETCH_STATUS = 0)
BEGIN
	EXEC @rc = dbo.CC_RemoveMonitoringPolicy @mgguid, @ksgname
	IF (@rc <> 0 AND @grc = 0)
	BEGIN
		SET @grc = @rc
	END
	IF (@rc = 0)
	BEGIN
		exec @rc = dbo.CC_UpholdCCMP4one @localmgid, @ksgname, 1
		IF (@rc <> 0 AND @grc = 0)
		BEGIN
			SET @grc = @rc
		END
	END

	FETCH NEXT FROM ccmpcursor INTO @mgguid, @localmgid, @ksgname
END
DEALLOCATE ccmpcursor

IF (@grc = 0)
BEGIN
	exec master..nqp_sp_done @pidx, @stime
	RETURN 0
END

exec master..nqp_sp_error @pidx
RETURN @grc


GO


