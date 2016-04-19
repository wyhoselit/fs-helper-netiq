IF OBJECT_ID ( 'dbo.GetRuleCnt', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetRuleCnt]
GO


CREATE PROCEDURE [dbo].[GetRuleCnt]
	@rulecount int OUTPUT,
	@ruleid int,
	@name varchar(128)
WITH ENCRYPTION
AS





IF (@ruleid > 0)
BEGIN
	SELECT @rulecount = COUNT(*)
		FROM dbo.Rules
		WHERE RuleID=@ruleid
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('GetRuleCnt: failed to SELECT RuleID...<1>',
			18,-1)
		RETURN -1
	END
END
ELSE IF (@name IS NULL)
BEGIN
	SELECT @rulecount = COUNT(*)
		FROM dbo.Rules
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('GetRuleCnt: failed to SELECT RuleID...<2>',
			18,-1)
		RETURN -1
	END
END
ELSE
BEGIN
	SELECT @rulecount = COUNT(*)
		FROM dbo.Rules
		WHERE Name=@name
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('GetRuleCnt: failed to SELECT RuleID...<3>',
			18,-1)
		RETURN -1
	END
END
RETURN 0


GO


