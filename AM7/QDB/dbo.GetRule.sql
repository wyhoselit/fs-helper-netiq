IF OBJECT_ID ( 'dbo.GetRule', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetRule]
GO


CREATE PROCEDURE [dbo].[GetRule]
	@ruleid int,
	@name varchar(128)
WITH ENCRYPTION
AS





IF (@ruleid > 0)
BEGIN
	SELECT RuleID, dbo.fnLookupUserNameFromSID(CreateUserID), CreateTime, Name, XMLRule
		FROM dbo.Rules
		WHERE RuleID=@ruleid
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('GetRule: failed to SELECT RuleID...<1>',
			18,-1)
		RETURN -1
	END
END
ELSE IF (@name IS NULL)
BEGIN
	SELECT RuleID, dbo.fnLookupUserNameFromSID(CreateUserID), CreateTime, Name, XMLRule
		FROM dbo.Rules
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('GetRule: failed to SELECT RuleID...<2>',
			18,-1)
		RETURN -1
	END
END
ELSE
BEGIN
	SELECT RuleID, dbo.fnLookupUserNameFromSID(CreateUserID), CreateTime, Name, XMLRule
		FROM dbo.Rules
		WHERE Name=@name
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('GetRule: failed to SELECT RuleID...<3>',
			18,-1)
		RETURN -1
	END
END
RETURN 0


GO


