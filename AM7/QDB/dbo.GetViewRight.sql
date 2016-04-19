IF OBJECT_ID ( 'dbo.GetViewRight', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetViewRight]
GO


CREATE PROCEDURE [dbo].[GetViewRight]
	@viewid int,
	@viewcat int,
	@roleid int
WITH ENCRYPTION
AS
IF NOT EXISTS (SELECT * FROM dbo.SRoleView WHERE ViewID=@viewid) AND (@viewcat <> 0)
BEGIN
  RAISERROR('GetViewRight: invalid viewid %d',18,-1,@viewid)
  RETURN -1
END

IF (@roleid <> -1) 
BEGIN
	IF (@viewcat = 0) 
	BEGIN
		SELECT 	A.RightID, Max(A.Value) Value, MAX(A.GroupID)
		  FROM 	dbo.SRoleRight A
		 WHERE 	A.RoleID = @roleid
		   AND  A.ViewID = -1
		 GROUP	BY A.RightID
	END
	ELSE
	BEGIN
		SELECT 	A.RightID, Max(A.Value) Value, MAX(A.GroupID)
		  FROM 	dbo.SRoleRight A 
		 WHERE 	A.RoleID = @roleid
		   AND  A.ViewID = @viewid
		 GROUP	BY A.RightID
	END
END
ELSE
BEGIN
	
	
	

	DECLARE @username VARCHAR(128), @rc int

	CREATE TABLE #r (roleid int, viewcat int null)
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('GetViewRight: failed to create #r',18,-1)
		RETURN -1
	END

	SELECT  @username = USER_NAME()
	EXEC @rc = dbo.nqListUserRole
	IF (@rc <> 0)
	BEGIN
		RAISERROR('GetViewRight: nqListUserRole err, user %s',18,-1, @username)
		RETURN -1
	END

	INSERT #r (roleid, viewcat)
		SELECT DISTINCT A.RoleID, B.ViewCategory
		FROM dbo.SUserRole A, dbo.SRoleView B
		WHERE A.UserName = @username
		AND B.ViewID = @viewid
		AND A.RoleID = B.RoleID
 
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('GetViewRight: failed to insert #r, user %s',18,-1, @username)
		RETURN -1
	END

	SELECT A.RightID, Max(A.Value) Value, MAX(A.GroupID)
		FROM dbo.SRoleRight A, #r C
		WHERE A.RoleID = C.roleid
		AND A.ViewID = CASE C.viewcat WHEN 0 THEN -1 ELSE @viewid END
		GROUP BY A.RightID

END

RETURN 0


GO


