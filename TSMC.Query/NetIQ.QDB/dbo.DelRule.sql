IF OBJECT_ID ( 'dbo.DelRule', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[DelRule]
GO


CREATE PROCEDURE [dbo].[DelRule]
	@ruleid int,
	@name varchar(128)
WITH ENCRYPTION
AS




IF (@ruleid = 0 OR @ruleid IS NULL)
BEGIN
	SELECT @ruleid = RuleID FROM dbo.Rules WHERE Name=@name
	IF (@@ROWCOUNT<>1)
	BEGIN
		RAISERROR('DelRule: invalid rule name %s',18,-1,@name)
		RETURN -1
	END
END

IF EXISTS(SELECT 1 FROM dbo.Query WHERE RuleID=@ruleid)
BEGIN
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('DelRule: failed to SELECT 1 FROM dbo.Query WHERE RuleID=@ruleid, ruleid %d',18,-1,@ruleid)
		RETURN -1
	END
	RAISERROR('DelRule: Cannot delete ruleid %d being used by Dynamic view',18,-1,@ruleid)
	RETURN -1
END
IF (@@ERROR<>0)
BEGIN
	RAISERROR('DelRule: failed to SELECT 1 FROM dbo.Query WHERE RuleID=@ruleid, ruleid %d',18,-1,@ruleid)
	RETURN -1
END

DELETE dbo.Rules WHERE RuleID=@ruleid
IF (@@ROWCOUNT<>1 OR @@ERROR<>0)
BEGIN
	RAISERROR('DelRule: invalid or failed to delete fules, ruleid %d',18,-1,@ruleid)
	RETURN -1
END
RETURN 0


GO


