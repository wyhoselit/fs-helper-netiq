IF OBJECT_ID ( 'dbo.GetQuery', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetQuery]
GO


CREATE PROCEDURE [dbo].[GetQuery]
	@viewid int
WITH ENCRYPTION
AS
IF NOT EXISTS (SELECT ViewID FROM dbo.Views WHERE ViewID=@viewid AND Name LIKE '{%}')
BEGIN
	RAISERROR('GetQuery: invalid or not a dynamic custom viewid %d',18,-1,@viewid)
	RETURN -1
END


SELECT ParentGrpObjID,GrpObjID,RuleID,PrecedenceID, dbo.fnLookupUserNameFromSID(CreateUserID),CreateTime 
	FROM dbo.Query
	WHERE ViewID=@viewid
	ORDER BY PrecedenceID
RETURN 0


GO


