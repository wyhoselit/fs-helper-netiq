IF OBJECT_ID ( 'dbo.CC_VerifyCCMP4one', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_VerifyCCMP4one]
GO




CREATE PROCEDURE [dbo].[CC_VerifyCCMP4one] @localmgid int, @ksgname varchar(256), @isdeleted int, @caller varchar(40), @numberofretry int = NULL
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'CC_VerifyCCMP4one', @pidx output, @stime output
DECLARE @myrowcount int
DECLARE @myerror int
DECLARE @count int
DECLARE @dummy int
DECLARE @numberofretry_m int
DECLARE @rc int
SET @rc = 0

SELECT @count = COUNT(*) FROM dbo.CC_MGMember WHERE LocalMGID = @localmgid
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_VerifyCCMP4one: Failed in SELECT @count = COUNT(*) FROM dbo.CC_MGMember WHERE for @localmgid(%d).',
		10,-1, @localmgid) 
	SET @rc = -1
	GOTO ERROROUT
END
IF (@count = 0)
BEGIN
	
	
	
	GOTO OKOUT
END

if (@isdeleted = 0)
BEGIN
	
	SELECT @numberofretry_m = mp.NumberOfRetry
		FROM dbo.CC_MonitoringPolicy ccmp, dbo.CC_MPCCMPMapping map, dbo.MonitoringPolicy mp, dbo.VirtualKS vks
		WHERE ccmp.LocalMGID = @localmgid
		AND ccmp.KSGName = @ksgname
		AND ccmp.IsDeleted = @isdeleted
		AND ccmp.CCMPID = map.CCMPID
		AND mp.MonitoringPolicyID = map.MonitoringPolicyID
		AND vks.Name = @ksgname
		AND vks.VirtualKSID = mp.VirtualKSID 
	SELECT @myrowcount = @@ROWCOUNT, @myerror = @@ERROR
	IF (@myerror <> 0 OR @myrowcount = 0)
	BEGIN
		RAISERROR('CC_VerifyCCMP4one: Failed to find CCMP for @localmgid(%d), @ksgname(%s), @isdeleted(%d), @myerror(%d), @myrowcount(%d).',
			10,-1, @localmgid, @ksgname, @isdeleted, @myerror, @myrowcount) 
		SET @rc = -1
		GOTO ERROROUT
	END

	IF (@numberofretry IS NOT NULL AND @numberofretry <> @numberofretry_m)
	BEGIN
		RAISERROR('CC_VerifyCCMP4one: @numberofretry(%d) <> @numberofretry_m(%d) for @localmgid(%d), @ksgname(%s), @isdeleted(%d), @myerror(%d), @myrowcount(%d).',
			10,-1, @numberofretry, @numberofretry_m, @localmgid, @ksgname, @isdeleted, @myerror, @myrowcount) 
		SET @rc = -1
		GOTO ERROROUT
	END

	SELECT @count = COUNT(*) FROM dbo.CC_MonitoringPolicy ccmp, dbo.CC_MGMember mb WHERE ccmp.LocalMGID = mb.LocalMGID AND ccmp.LocalMGID = @localmgid AND ccmp.KSGName = @ksgname
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('CC_VerifyCCMP4one: Failed to SELECT @count = COUNT(*) FROM dbo.CC_MonitoringPolicy for @localmgid(%d), @ksgname(%s), @isdeleted(%d).',
			10,-1, @localmgid, @ksgname, @isdeleted) 
		SET @rc = -1
		GOTO ERROROUT
	END
	IF (@count <> @myrowcount)
	BEGIN
		RAISERROR('CC_VerifyCCMP4one: %d MP created but %d is expected for @localmgid(%d), @ksgname(%s), @isdeleted(%d).',
			10,-1, @myrowcount, @count, @localmgid, @ksgname, @isdeleted) 
		SET @rc = -1
		GOTO ERROROUT
	END
	GOTO OKOUT
END


SELECT @dummy =1
	FROM dbo.CC_MonitoringPolicy ccmp, dbo.CC_MPCCMPMapping map, dbo.MonitoringPolicy mp
	WHERE ccmp.LocalMGID = @localmgid
	AND ccmp.KSGName = @ksgname
	AND ccmp.IsDeleted = @isdeleted
	AND ccmp.CCMPID = map.CCMPID
	AND mp.MonitoringPolicyID = map.MonitoringPolicyID
SELECT @myrowcount = @@ROWCOUNT, @myerror = @@ERROR
IF (@myerror <> 0 OR @myrowcount <> 0)
BEGIN
	RAISERROR('CC_VerifyCCMP4one: (1) Failed to DROP CCMP for @localmgid(%d), @ksgname(%s), @isdeleted(%d), @myerror(%d), @myrowcount(%d).',
		10,-1, @localmgid, @ksgname, @isdeleted, @myerror, @myrowcount) 
	SET @rc = -1
	
END


SELECT @dummy =1
	FROM dbo.CC_MonitoringPolicy ccmp, dbo.CC_MPCCMPMapping map
	WHERE ccmp.LocalMGID = @localmgid
	AND ccmp.KSGName = @ksgname
	AND ccmp.IsDeleted = @isdeleted
	AND ccmp.CCMPID = map.CCMPID
SELECT @myrowcount = @@ROWCOUNT, @myerror = @@ERROR
IF (@myerror <> 0 OR @myrowcount <> 0)
BEGIN
	RAISERROR('CC_VerifyCCMP4one: (2) Failed to DROP CCMP for @localmgid(%d), @ksgname(%s), @isdeleted(%d), @myerror(%d), @myrowcount(%d).',
		10,-1, @localmgid, @ksgname, @isdeleted, @myerror, @myrowcount) 
	SET @rc = -1
	
END


IF (@caller <> 'CC_UpholdCCMP4One') 
BEGIN
	SELECT @dummy =1
		FROM dbo.CC_MonitoringPolicy
		WHERE LocalMGID = @localmgid
		AND KSGName = @ksgname
		AND IsDeleted = @isdeleted 
	SELECT @myrowcount = @@ROWCOUNT, @myerror = @@ERROR
	IF (@myerror <> 0 OR @myrowcount <> 0)
	BEGIN
		RAISERROR('CC_VerifyCCMP4one: (3) Failed to DROP CCMP for @localmgid(%d), @ksgname(%s), @isdeleted(%d), @myerror(%d), @myrowcount(%d).',
			10,-1, @localmgid, @ksgname, @isdeleted, @myerror, @myrowcount) 
		SET @rc = -1
		
	END
END

IF (@rc <> 0)
BEGIN
	GOTO ERROROUT
END


OKOUT:
exec master..nqp_sp_done @pidx, @stime
RETURN 0

ERROROUT:
exec master..nqp_sp_error @pidx
RETURN @rc


GO


