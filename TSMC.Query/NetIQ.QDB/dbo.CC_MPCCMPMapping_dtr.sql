IF OBJECT_ID ( 'dbo.CC_MPCCMPMapping_dtr', 'TR' ) IS NOT NULL
DROP TRIGGER [dbo].[CC_MPCCMPMapping_dtr]
GO


CREATE TRIGGER [dbo].[CC_MPCCMPMapping_dtr] ON dbo.CC_MPCCMPMapping 
WITH ENCRYPTION
FOR DELETE 
AS

DECLARE @rc int
DECLARE @objid int
DECLARE @ksbagid int
DECLARE @ksgname VARCHAR(256)
DECLARE @memberid int
DECLARE @count1 int

IF (@@ROWCOUNT=0) RETURN
DECLARE @ASSERT int
SET @ASSERT = 1
SET NOCOUNT ON


DECLARE memcursor CURSOR FOR SELECT  ObjID, vks.VirtualKSID, vks.Name, MemberID
	FROM deleted d, dbo.MonitoringPolicy mp, dbo.VirtualKS vks
	WHERE d.MonitoringPolicyID = mp.MonitoringPolicyID
	AND vks.VirtualKSID = mp.VirtualKSID
OPEN memcursor
FETCH NEXT FROM memcursor INTO @objid, @ksbagid, @ksgname, @memberid
WHILE (@@FETCH_STATUS = 0)
BEGIN
	SELECT @count1 = COUNT(*)
		FROM dbo.MonitoringPolicy mp, dbo.CC_MPCCMPMapping map
		WHERE mp.ObjID = @objid
		AND mp.VirtualKSID = @ksbagid
		AND mp.MonitoringPolicyID = map.MonitoringPolicyID 
		AND map.MemberID <> @memberid
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('CC_MPCCMPMapping_dtr: Failed to SELECT @count1 = COUNT(*) for @objid(%d), @ksbagid(%d, %s).',
			10,-1, @objid, @ksbagid, @ksgname) 
		ROLLBACK TRANSACTION
		RETURN
	END
	IF (@count1 = 0) 
	BEGIN
		
		
		

		IF NOT EXISTS (SELECT 1 FROM dbo.CC_OCMPToDelete WHERE ObjID = @objid AND VirtualKSID = @ksbagid)
		BEGIN
			INSERT INTO dbo.CC_OCMPToDelete VALUES (@objid, @ksbagid)
			IF (@@ERROR <> 0)
			BEGIN
				RAISERROR('CC_MPCCMPMapping_dtr: Failed to INSERT INTO dbo.CC_OCMPToDelete VALUES (@objid, @ksbagid), @objid(%d), @ksbagid(%d, %s).',
					10,-1, @objid, @ksbagid, @ksgname) 
				ROLLBACK TRANSACTION
				RETURN
			END 
		END
	END
	ELSE IF (@count1 > 0)
	BEGIN
		IF (@ASSERT = 1)
		BEGIN
			RAISERROR('CC_MPCCMPMapping_dtr: The MP on @objid(%d), @ksbagid(%d, %s) is not to be deleted since @d other MG also requests it.',
				10,-1, @objid, @ksbagid, @ksgname, @count1) 
		END
	END
	FETCH NEXT FROM memcursor INTO @objid, @ksbagid, @ksgname, @memberid
END
DEALLOCATE memcursor

RETURN



GO


