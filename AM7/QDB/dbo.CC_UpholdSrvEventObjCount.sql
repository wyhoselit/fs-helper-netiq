IF OBJECT_ID ( 'dbo.CC_UpholdSrvEventObjCount', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_UpholdSrvEventObjCount]
GO


CREATE PROCEDURE [dbo].[CC_UpholdSrvEventObjCount]
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @isAdmin int
SET @isAdmin = 0
EXEC @isAdmin = dbo.ifadmin
IF (@isAdmin <> 1)
BEGIN
	RAISERROR('CC_UpholdSrvEventObjCount: You need to be an admin.',18,-1)
	RETURN -1
END

DECLARE @myrowcount2 int
DECLARE @myerror2 int
INSERT INTO dbo.CC_SrvEventJobCount ([RootMachineObjID], [SrvObjID], [C1EventCount],
	[C2EventCount], [C3EventCount], [C4EventCount], [JobCount])
	SELECT DISTINCT s.RootMachineObjID, s.SrvObjID, 0,0,0,0,0
	FROM dbo.CC_MGServer s
	WHERE NOT EXISTS (SELECT 1 FROM dbo.CC_SrvEventJobCount c
		WHERE s.RootMachineObjID = c.RootMachineObjID
		AND   s.SrvObjID         = c.SrvObjID)
SELECT @myrowcount2 = @@ROWCOUNT, @myerror2 = @@ERROR
IF (@myerror2 <> 0)
BEGIN
	RAISERROR('CC_UpholdSrvEventObjCount: failed to INSERT INTO CC_SrvEventJobCount.',
	        18,-1)
	RETURN -1
END
DELETE FROM dbo.CC_SrvEventJobCount
	WHERE NOT EXISTS (SELECT 1 FROM dbo.CC_MGServer s
		WHERE dbo.CC_SrvEventJobCount.RootMachineObjID = s.RootMachineObjID
		AND   dbo.CC_SrvEventJobCount.SrvObjID         = s.SrvObjID)
SELECT @myrowcount2 = @@ROWCOUNT, @myerror2 = @@ERROR
IF (@myerror2 <> 0)
BEGIN
	RAISERROR('CC_UpholdSrvEventObjCount: failed to DELETE FROM CC_SrvEventJobCount.',
	        18,-1)
	RETURN -1
END
RETURN 0


GO


