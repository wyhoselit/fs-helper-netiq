IF OBJECT_ID ( 'dbo.GrantAllToAdminRole', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GrantAllToAdminRole]
GO


CREATE PROCEDURE [dbo].[GrantAllToAdminRole]
WITH ENCRYPTION
AS
DECLARE @ifadmin int, @count2 int, @maxcount2 int, @username varchar(128)




GRANT EXEC ON dbo.FetchEventDetailSet TO public
GRANT EXEC ON dbo.FetchEventDetailActionSet TO public


GRANT EXEC ON dbo.CC_FetchJobPropCnt TO public
GRANT EXEC ON dbo.uiFetchJobEx TO public
GRANT EXEC ON dbo.MetaD_GetDisplayAsMProperty TO public
GRANT EXEC ON dbo.MetaD_GetJobCommentMProperty TO public
GRANT EXEC ON dbo.FetchTextPtText TO public
GRANT EXEC ON dbo.FetchActionStruct TO public
GRANT EXEC ON dbo.FetchUmbrellaKSStructByName TO public


GRANT EXEC ON dbo.FetchKSPropertyEx TO public



CREATE TABLE #AdminRight (
	RightID int NULL,
	GroupID int NULL
)





INSERT #AdminRight (RightID, GroupID) VALUES (6006,6000)
INSERT #AdminRight (RightID, GroupID) VALUES (7009,7000)
INSERT #AdminRight (RightID, GroupID) VALUES (7010,7000)
INSERT #AdminRight (RightID, GroupID) VALUES (7011,7000)
INSERT #AdminRight (RightID, GroupID) VALUES (7012,7000)
INSERT #AdminRight (RightID, GroupID) VALUES (7013,7000)



DECLARE @adminroleid int 
SELECT @adminroleid = RoleID FROM dbo.SRole WHERE RoleName = 'Administrator'
IF (@@ROWCOUNT <> 1) 
BEGIN
	RETURN 0
END
DECLARE @rightid int, @groupid int, @tempRoleID int
DECLARE admin_cursor CURSOR FOR SELECT RightID, GroupID FROM #AdminRight
DECLARE @rolename varchar(255)
OPEN admin_cursor
FETCH NEXT FROM admin_cursor INTO @rightid, @groupid
WHILE (@@FETCH_STATUS = 0)
BEGIN
	IF NOT EXISTS (SELECT * FROM dbo.SRoleRight WHERE RoleID = @adminroleid AND RightID = @rightid AND GroupID = @groupid AND ViewID = -1)
		INSERT dbo.SRoleRight (RoleID, RightID, ViewID, Value, GroupID)
		 VALUES (@adminroleid, @rightid, -1, 1, @groupid)
	DECLARE tempRight_cursor CURSOR FOR SELECT RoleID FROM dbo.SRole WHERE RoleID <> @adminroleid
	OPEN tempRight_cursor
	FETCH NEXT FROM tempRight_cursor INTO @tempRoleID 
	WHILE (@@FETCH_STATUS = 0)
	BEGIN
                
                SELECT @rolename = RoleName FROM dbo.SRole WHERE RoleID = @tempRoleID
		IF NOT EXISTS (SELECT * FROM dbo.SRoleRight WHERE RoleID = @tempRoleID AND RightID = @rightid AND GroupID = @groupid AND ViewID = -1)
		BEGIN
			IF (@rolename = 'Read-Only User')
				INSERT dbo.SRoleRight (RoleID, RightID, ViewID, Value, GroupID)
			 	VALUES (@tempRoleID, @rightid, -1, 0, @groupid)
			ELSE
				INSERT dbo.SRoleRight (RoleID, RightID, ViewID, Value, GroupID)
		 		VALUES (@tempRoleID, @rightid, -1, 1, @groupid)
			IF (@@ERROR <> 0)
			BEGIN
				RAISERROR('GrantAllToAdminRole: Fail to insert right into SRoleRight roleid= %d rightid = %d', 18, -1, @tempRoleID, @rightid)
			END
		END		
		FETCH NEXT FROM tempRight_cursor INTO @tempRoleID 
	END
	DEALLOCATE tempRight_cursor

	FETCH NEXT FROM admin_cursor INTO @rightid, @groupid
END
DEALLOCATE admin_cursor



IF NOT EXISTS (SELECT LoginName FROM dbo.SUser WHERE RoleID = @adminroleid)
	RETURN 0  

CREATE TABLE #temp2 (name varchar(128))
INSERT INTO #temp2 SELECT name FROM sysobjects WHERE type = 'P' OR  type = 'FN'
CREATE TABLE #temp1 (name varchar(128))
INSERT INTO #temp1 SELECT name FROM sysobjects WHERE type = 'U' or type ='V'  OR type = 'IF' OR type = 'TF'

DECLARE @spname varchar(128), @tablename varchar(128)

DECLARE adminUsers_cursor CURSOR FOR SELECT DISTINCT UserName FROM dbo.SUser WHERE RoleID = @adminroleid AND UserName IN (SELECT name FROM sysusers)
OPEN adminUsers_cursor
FETCH NEXT FROM adminUsers_cursor INTO @username 
WHILE (@@FETCH_STATUS = 0)
BEGIN
	DECLARE tempSP_cursor CURSOR FOR SELECT name FROM #temp2
	OPEN tempSP_cursor
	FETCH NEXT FROM tempSP_cursor INTO @spname
	WHILE (@@FETCH_STATUS = 0)
	BEGIN
		EXEC ('GRANT EXECUTE ON ' +@spname+ ' TO [' +@username+ '] WITH GRANT OPTION')  
		FETCH NEXT FROM tempSP_cursor INTO @spname
	END	
	DEALLOCATE tempSP_cursor	

	DECLARE tempTable_cursor CURSOR FOR SELECT name FROM #temp1
	OPEN tempTable_cursor
	FETCH NEXT FROM tempTable_cursor INTO @tablename
	WHILE (@@FETCH_STATUS = 0)
	BEGIN
		EXEC ('GRANT ALL ON ' +@tablename+ ' TO [' +@username+ '] WITH GRANT OPTION')  
		FETCH NEXT FROM tempTable_cursor INTO @tablename
	END	
	DEALLOCATE tempTable_cursor	

	FETCH NEXT FROM adminUsers_cursor INTO @username 

END
DEALLOCATE adminUsers_cursor
RETURN 0


GO


