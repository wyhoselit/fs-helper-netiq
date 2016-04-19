IF OBJECT_ID ( 'dbo.CC_UpholdCCMP4one', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_UpholdCCMP4one]
GO












CREATE PROCEDURE [dbo].[CC_UpholdCCMP4one] @localmgid int, @ksgname varchar(256), @isdeleted int, @numberofretry int = NULL
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @isAdmin int
SET @isAdmin = 0
EXEC @isAdmin = dbo.ifadmin
IF (@isAdmin <> 1)
BEGIN
	RAISERROR('CC_UpholdCCMP4one: You need to be an admin.',18,-1)
	RETURN -1
END

DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'CC_UpholdCCMP4one', @pidx output, @stime output

DECLARE @mgguidstr varchar(36)
DECLARE @rc  int
DECLARE @grc int
DECLARE @ggrc int
SET @rc		= 0
SET @grc 	= 0
SET @ggrc	= 0

DECLARE @ASSERT int
DECLARE @myrowcount int
DECLARE @myerror int
DECLARE @ksbagid int

DECLARE @mpid int
DECLARE @mpid2 int
DECLARE @ccmpid int
DECLARE @objid int
DECLARE @memberid int
DECLARE @count1 int
DECLARE @count2 int
DECLARE @numberofretry_m int
SET @count1 = 0
SET @count2 = 0
SET @ASSERT = 1





DECLARE dmpcursor CURSOR FOR SELECT mp.ObjID, mp.VirtualKSID FROM dbo.CC_MGMember mem0, dbo.CC_MPCCMPMapping map, dbo.MonitoringPolicy mp
	WHERE mem0.LocalMGID = @localmgid
	AND mem0.MemberID = map.MemberID
	AND map.MonitoringPolicyID = mp.MonitoringPolicyID
	AND NOT EXISTS (SELECT 1 FROM dbo.CC_MGMember mem 
		WHERE map.MemberID = mem.MemberID)
	AND NOT EXISTS (SELECT 1 FROM dbo.CC_MPCCMPMapping map2
		WHERE map2.MonitoringPolicyID = map.MonitoringPolicyID
		AND map2.MemberID <> map.MemberID)
OPEN dmpcursor
FETCH NEXT FROM dmpcursor INTO @objid, @ksbagid
WHILE (@@FETCH_STATUS = 0)
BEGIN
	RAISERROR('CC_UpholdCCMP4one: Unexpected dbo.DeleteMonitoringPolicy @objid(%d), @ksbagid(%d).',
		10,-1, @objid, @ksbagid) 
	IF (@ASSERT = 1)
	BEGIN
		SET @ggrc = -1
		GOTO ERROROUT
	END

	EXEC @rc = dbo.DeleteMonitoringPolicy @objid, @ksbagid
	IF (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
	BEGIN
		RAISERROR('CC_UpholdCCMP4one: For removed MG member, failed to dbo.DeleteMonitoringPolicy @objid(%d), @ksbagid(%d).',
			10,-1, @objid, @ksbagid) 
		SET @grc = -1
		
	END 
	FETCH NEXT FROM dmpcursor INTO @objid, @ksbagid
END
DEALLOCATE dmpcursor






IF (@localmgid is NULL)
BEGIN
	RAISERROR('CC_UpholdCCMP4one: @localmgid should not be NULL.',
		10,-1) 
	SET @ggrc = -1
	GOTO ERROROUT
END
IF (@ksgname is NULL)
BEGIN
	RAISERROR('CC_UpholdCCMP4one: @ksgname should not be NULL.',
		10,-1) 
	SET @ggrc = -1
	GOTO ERROROUT
END
IF (@isdeleted is NULL OR (@isdeleted <> 0 AND @isdeleted <> 1))
BEGIN
	RAISERROR('CC_UpholdCCMP4one: @isdeleted (%d) should be 0 or 1.',
		10,-1, @isdeleted) 
	SET @ggrc = -1
	GOTO ERROROUT
END

SELECT @ksbagid = VirtualKSID FROM dbo.VirtualKS WHERE Name = @ksgname
IF (@@ERROR <> 0 OR @@ROWCOUNT <> 1 OR @ksbagid IS NULL)
BEGIN
	RAISERROR('CC_UpholdCCMP4one: Failed to uniquely SELECT @ksbagid = VirtualKSID FROM dbo.VirtualKS WHERE Name = @ksgname(%s).',
		10,-1, @ksgname) 
	SET @ggrc = -1
	GOTO ERROROUT
END
	

CREATE TABLE #ObjToUphold (ObjID int UNIQUE, MemberID int NOT NULL)
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_UpholdCCMP4one: Failed to CREATE TABLE #ObjToUphold (ObjID int UNIQUE) for @localmgid(%d).',
		10,-1, @localmgid) 
	SET @ggrc = -1
	GOTO ERROROUT
END
INSERT INTO #ObjToUphold
	SELECT RootObjID, mb.MemberID FROM dbo.Views v, dbo.CC_MGMember mb 
	WHERE mb.LocalMGID = @localmgid
	AND mb.Type = 0
	AND mb.VSGID = v.ViewID
	AND v.Status & 0x08000000 = 0 
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_UpholdCCMP4one: Failed to INSERT INTO #ObjToUphold 1 for @localmgid(%d).',
		10,-1, @localmgid) 
	SET @ggrc = -1
	
END
INSERT INTO #ObjToUphold
	SELECT VSGID, MemberID FROM dbo.CC_MGMember 
	WHERE LocalMGID = @localmgid
	AND Type = 1
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_UpholdCCMP4one: Failed to INSERT INTO #ObjToUphold 2 for @localmgid(%d).',
		10,-1, @localmgid) 
	SET @ggrc = -1
	
END
IF (SELECT COUNT(*) FROM #ObjToUphold) <> (SELECT COUNT(*) FROM dbo.CC_MGMember WHERE LocalMGID = @localmgid)
BEGIN
	
	RAISERROR('CC_UpholdCCMP4one: SELECT COUNT(*) FROM #ObjToUphold) <> (SELECT COUNT(*) FROM dbo.CC_MGMember WHERE LocalMGID = @localmgid(%d).',
		10 ,-1, @localmgid)
	SET @ggrc = -1
	GOTO ERROROUT
END

DECLARE objcursor CURSOR FOR SELECT ObjID, MemberID FROM #ObjToUphold
OPEN objcursor
FETCH NEXT FROM objcursor INTO @objid, @memberid
WHILE (@@FETCH_STATUS = 0)
BEGIN
	BEGIN TRANSACTION	
	IF (@isdeleted = 0)
	BEGIN
		SET @mpid = NULL
		SELECT @mpid = MonitoringPolicyID, @numberofretry_m = NumberOfRetry FROM dbo.MonitoringPolicy mp
				WHERE mp.ObjID = @objid
				AND mp.VirtualKSID = @ksbagid
		IF (@@ERROR <> 0)
		BEGIN
			RAISERROR('CC_UpholdCCMP4one: Failed to SELECT @mpid = MonitoringPolicyID FROM dbo.MonitoringPolicy mp 1 with @objid(%d), @ksbagid(%d, %s).',
				10,-1, @objid, @ksbagid, @ksgname) 
			SET @grc = -1
			
			GOTO MYCONTINUE
		END 
		IF (@mpid IS NOT NULL) 
		BEGIN
			IF (@numberofretry IS NOT NULL AND @numberofretry_m <> @numberofretry) 
			BEGIN
				Update dbo.MonitoringPolicy
					SET NumberOfRetry = @numberofretry
					WHERE ObjID = @objid
					AND VirtualKSID = @ksbagid
				IF (@@ERROR <> 0)
				BEGIN
					RAISERROR('CC_UpholdCCMP4one: Failed to IUpdate dbo.MonitoringPolicy with @memberid(%d), @ksbagid, @numberofretry(%d, %s, %d).',
						10,-1, @memberid, @ksbagid, @ksgname, @numberofretry) 
					SET @grc = -1
					
					GOTO MYCONTINUE
				END
				UPDATE dbo.JobErrorCount
					SET HasBeenPolled = 0
					WHERE HasBeenPolled <> 0
				IF (@@ERROR <>0)
				BEGIN
					RAISERROR('CC_UpholdCCMP4one: Error updating JobErrorCount.HasBeenPolled to 0', 10, -1)
					SET @grc = -1
					
					GOTO MYCONTINUE
				END
			END

			
			SELECT @mpid2=map.MonitoringPolicyID, @ccmpid=ccmp.CCMPID
				FROM dbo.CC_MPCCMPMapping map, dbo.CC_MonitoringPolicy ccmp
				WHERE map.MemberID = @memberid
				AND map.CCMPID = ccmp.CCMPID
				AND ccmp.KSGName = @ksgname
				AND ccmp.IsDeleted = @isdeleted
			SELECT @myrowcount = @@ROWCOUNT, @myerror = @@ERROR
			IF (@myerror <> 0)
			BEGIN
				RAISERROR('CC_UpholdCCMP4one: Failed to SELECT @mpid2=map.MonitoringPolicyID with @memberid(%d), @ksbagid(%d, %s).',
					10,-1, @memberid, @ksbagid, @ksgname) 
				SET @grc = -1
				
				GOTO MYCONTINUE
			END
			IF (@myrowcount = 0) 
			BEGIN
				INSERT INTO dbo.CC_MPCCMPMapping
					SELECT CCMPID, @memberid, @mpid, NULL, NULL
					FROM dbo.CC_MonitoringPolicy
					WHERE LocalMGID = @localmgid
					AND KSGName = @ksgname
					AND IsDeleted = @isdeleted 
				SELECT @myrowcount = @@ROWCOUNT, @myerror = @@ERROR
				IF (@myerror <> 0)
				BEGIN
					RAISERROR('CC_UpholdCCMP4one: Failed to INSERT INTO dbo.CC_MPCCMPMapping with @memberid(%d), @ksbagid(%d, %s).',
						10,-1, @memberid, @ksbagid, @ksgname) 
					SET @grc = -1
					
					GOTO MYCONTINUE
				END
				IF (@myrowcount <> 1)
				BEGIN
					RAISERROR('CC_UpholdCCMP4one: Rowcount (%d) expected to be 1 from INSERT INTO dbo.CC_MPCCMPMapping with @memberid(%d), @ksbagid(%d, %s).',
						10,-1, @myrowcount, @memberid, @ksbagid, @ksgname) 
					SET @grc = -1
					
					GOTO MYCONTINUE
				END
				GOTO MYCONTINUE
			END
			ELSE IF (@myrowcount <> 1)
			BEGIN
				RAISERROR('CC_UpholdCCMP4one: Rowcount(%d) expected 1 from SELECT @mpid2=map.MonitoringPolicyID with @memberid(%d), @ksbagid(%d, %s).',
					10,-1, @myrowcount, @memberid, @ksbagid, @ksgname) 
				SET @grc = -1
				
				GOTO MYCONTINUE
			END
			

			IF (@mpid <> @mpid2) 
			BEGIN		
				RAISERROR('CC_UpholdCCMP4one: Unexpected modification of mapped MPID(%d, rather than %d) for @memberid(%d), @ccmpid(%d), @ksbagid(%d, %s).',
					10,-1, @mpid, @mpid2, @memberid, @ccmpid, @ksbagid, @ksgname) 

				UPDATE dbo.CC_MPCCMPMapping
					SET MonitoringPolicyID = @mpid
					WHERE CCMPID = @ccmpid
					AND MemberID = @memberid
				SELECT @myrowcount = @@ROWCOUNT, @myerror = @@ERROR
				IF (@myerror <> 0)
				BEGIN
					RAISERROR('CC_UpholdCCMP4one: Failed to UPDATE dbo.CC_MPCCMPMapping with @memberid(%d), @ccmpid(%d), @ksbagid(%d, %s).',
						10,-1, @memberid, @ccmpid, @ksbagid, @ksgname) 
					SET @grc = -1
					
					GOTO MYCONTINUE
				END
				IF (@myrowcount <> 1)
				BEGIN
					RAISERROR('CC_UpholdCCMP4one: Rowcount (%d) expected to be 1 from UPDATE dbo.CC_MPCCMPMapping with @memberid(%d), @ccmpid(%d), @ksbagid(%d, %s).',
						10,-1, @myrowcount, @memberid, @ccmpid, @ksbagid, @ksgname) 
					SET @grc = -1
					
					GOTO MYCONTINUE
				END
				IF (@ASSERT = 1)
				BEGIN
					SET @grc = -1
					
					GOTO MYCONTINUE
				END
				GOTO MYCONTINUE
			END
		END
		ELSE 
		BEGIN
			EXEC @rc = dbo.CreateMonitoringPolicy @objid, @ksbagid, @numberofretry
			IF (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
			BEGIN
				RAISERROR('CC_UpholdCCMP4one: Failed to dbo.CC_CreateMonitoringPolicy @objid(%d), @ksbagid(%d, %s).',
					10,-1, @objid, @ksbagid, @ksgname) 
				SET @grc = -1
				
				GOTO MYCONTINUE
			END
			
			INSERT INTO dbo.CC_MPCCMPMapping
				SELECT DISTINCT CCMPID, @memberid, MonitoringPolicyID, NULL, NULL
				FROM dbo.CC_MonitoringPolicy ccmp, dbo.MonitoringPolicy mp
				WHERE ccmp.KSGName = @ksgname
				AND ccmp.LocalMGID = @localmgid
				AND ccmp.IsDeleted = @isdeleted	
				AND mp.ObjID = @objid
				AND mp.VirtualKSID = @ksbagid
			SELECT @myrowcount = @@ROWCOUNT, @myerror = @@ERROR
			IF (@myerror <> 0)
			BEGIN
				RAISERROR('CC_UpholdCCMP4one: Failed to INSERT INTO dbo.CC_MPCCMPMapping for @objid(%d), @ksbagid(%d, %s).',
					10,-1, @objid, @ksbagid, @ksgname) 
				SET @grc = -1
				
				GOTO MYCONTINUE
			END
			IF (@myrowcount <> 1)
			BEGIN
				RAISERROR('CC_UpholdCCMP4one: Rowcount(%d) expected 1 from INSERT INTO dbo.CC_MPCCMPMapping for @objid(%d), @ksbagid(%d, %s).',
					10,-1, @myrowcount, @objid, @ksbagid, @ksgname) 
				SET @grc = -1
				
				GOTO MYCONTINUE
			END
		END
	END
	ELSE 
	BEGIN
		
		
		DELETE dbo.CC_MPCCMPMapping
			FROM dbo.CC_MonitoringPolicy ccmp
			WHERE dbo.CC_MPCCMPMapping.MemberID = @memberid
			AND dbo.CC_MPCCMPMapping.CCMPID = ccmp.CCMPID
			AND ccmp.KSGName = @ksgname
			AND ccmp.IsDeleted = @isdeleted	
		SELECT @myrowcount = @@ROWCOUNT, @myerror = @@ERROR
		IF (@myerror <> 0)
		BEGIN
			RAISERROR('CC_UpholdCCMP4one: Failed to DELETE dbo.CC_MPCCMPMapping map for @memberid(%d), @ksbagid(%d, %s).',
				10,-1, @memberid, @ksbagid, @ksgname) 
			SET @grc = -1
			
			GOTO MYCONTINUE
		END
		IF (@myrowcount <> 1)
		BEGIN
			RAISERROR('CC_UpholdCCMP4one: Rowcount(%d) expected 1 from DELETE dbo.CC_MPCCMPMapping map for @memberid(%d), @ksbagid(%d, %s).',
				10,-1, @myrowcount, @memberid, @ksbagid, @ksgname) 
			
			
			GOTO MYCONTINUE
		END
	END
MYCONTINUE:
	IF (@grc <> 0)
	BEGIN
		ROLLBACK TRANSACTION
		SET @grc = 0
		SET @ggrc = -1
	END
	ELSE
	BEGIN
		COMMIT TRANSACTION
	END
	FETCH NEXT FROM objcursor INTO @objid, @memberid
END
DEALLOCATE objcursor




OKOUT:
ERROROUT:
IF (@ggrc <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RETURN @ggrc
END

exec @rc = dbo.CC_VerifyCCMP4one @localmgid, @ksgname, @isdeleted, 'CC_UpholdCCMP4One'
exec master..nqp_sp_done @pidx, @stime
RETURN @rc


GO


