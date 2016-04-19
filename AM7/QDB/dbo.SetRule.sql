IF OBJECT_ID ( 'dbo.SetRule', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[SetRule]
GO


CREATE PROCEDURE [dbo].[SetRule]
    @ruleid int output,            
    @createusername varchar(128) output,
    @createtime int output,
    @name varchar(128) output,    
    @overwrite int,
    @xmlrule ntext,
    @sql ntext,
    @ruleguid uniqueidentifier = NULL,
    @sqltextpointerid int = NULL
WITH ENCRYPTION
AS



DECLARE @now int
DECLARE @myerror int, @myrowcount int
DECLARE @mgguidstr    nvarchar(36)
DECLARE @viewid int
SET @viewid = 0
EXEC master..nq_now @now output

BEGIN TRANSACTION SetRule
SAVE TRANSACTION SetRule


SELECT @createtime = @now, @createusername = dbo.fnLookupUserNameFromSID(SUSER_SID())
IF @ruleguid IS NOT NULL
BEGIN
    SELECT @ruleid = RuleID, @name = Name FROM dbo.Rules WHERE RuleGUID = @ruleguid
    SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
    IF @myerror <> 0
    BEGIN
        ROLLBACK TRANSACTION SetRule
        COMMIT TRANSACTION SetRule
        RAISERROR('SetRule: failed SELECT @ruleid = RuleID ..., ruleid %d',18,-1,@ruleid)
        RETURN -1
    END
    IF @myrowcount = 0
    BEGIN
        SET @ruleid = NULL
        SET @mgguidstr = cast(@ruleguid AS nvarchar(36))
        SET @name = @name + @mgguidstr
    END
END


IF (@ruleid > 0)
BEGIN
    IF EXISTS (SELECT RuleID FROM dbo.Rules WHERE RuleID=@ruleid)
    BEGIN
        IF (@overwrite = 0)
        BEGIN
            ROLLBACK TRANSACTION SetRule
            COMMIT TRANSACTION SetRule
            RAISERROR('SetRule: rule exists, not to overwrite requested, ruleid %d',18,-1,@ruleid)
            RETURN -1
        END
        IF (@name IS NULL)
            SELECT @name = Name FROM dbo.Rules WHERE RuleID=@ruleid
        UPDATE dbo.Rules
            SET CreateTime = @now,
            CreateUserID = SUSER_SID(),
            Name = @name,
            XMLRule = @xmlrule,
            SQL = @sql,
            RuleGUID = @ruleguid,
            SQLTextPointerID = @sqltextpointerid
            WHERE RuleID=@ruleid
        IF (@@ERROR<>0)
        BEGIN
            ROLLBACK TRANSACTION SetRule
            COMMIT TRANSACTION SetRule
            RAISERROR('SetRule: failed to update rules, ruleid %d',18,-1,@ruleid)
            RETURN -1
        END
    END
    ELSE
    BEGIN
        INSERT dbo.Rules (CreateTime, CreateUserID, Name, XMLRule, SQL, RuleGUID, SQLTextPointerID)
            VALUES (@now, SUSER_SID(), @name, @xmlrule, @sql, @ruleguid, @sqltextpointerid)
        IF (@@ERROR<>0)
        BEGIN
            ROLLBACK TRANSACTION SetRule
            COMMIT TRANSACTION SetRule
            RAISERROR('SetRule: failed to insert rules, name %s',18,-1,@name)
            RETURN -1
        END
        SELECT @ruleid = @@IDENTITY
    END
END
ELSE
BEGIN
    SELECT @ruleid = RuleID FROM dbo.Rules WHERE Name=@name
    SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
    IF (@myerror <> 0)
    BEGIN
        ROLLBACK TRANSACTION SetRule
        COMMIT TRANSACTION SetRule
        RAISERROR('SetRule: failed in SELECT @ruleid = RuleID FROM dbo.Rules WHERE Name=@name, @name = %s.',
            18, -1, @name)
        RETURN -1
    END

    IF (@myrowcount = 1)
    BEGIN
        IF (@overwrite = 0)
        BEGIN
            ROLLBACK TRANSACTION SetRule
            COMMIT TRANSACTION SetRule
            RAISERROR('SetRule: rule exists, not to overwrite requested, ruleid %d',18,-1,@ruleid)
            RETURN -1
        END
        UPDATE dbo.Rules
            SET CreateTime = @now,
            CreateUserID = SUSER_SID(),
            XMLRule = @xmlrule,
            SQL = @sql,
            RuleGUID = @ruleguid,
            SQLTextPointerID = @sqltextpointerid
            WHERE RuleID=@ruleid
        IF (@@ERROR<>0)
        BEGIN
            ROLLBACK TRANSACTION SetRule
            COMMIT TRANSACTION SetRule
            RAISERROR('SetRule: failed to update rules, ruleid %d, name %s',18,-1,@ruleid,@name)
            RETURN -1
        END
    END
    ELSE
    BEGIN
        INSERT dbo.Rules (CreateTime, CreateUserID, Name, XMLRule, SQL, RuleGUID, SQLTextPointerID)
            VALUES (@now, SUSER_SID(), @name, @xmlrule, @sql, @ruleguid, @sqltextpointerid)
        IF (@@ERROR<>0)
        BEGIN
            ROLLBACK TRANSACTION SetRule
            COMMIT TRANSACTION SetRule
            RAISERROR('SetRule: failed to insert rules, name %s',18,-1,@name)
            RETURN -1
        END
        SELECT @ruleid = @@IDENTITY
    END
END



IF EXISTS (SELECT 1 FROM dbo.Query 
    WHERE RuleID = @ruleid)
BEGIN
    IF (@@ERROR<>0)
    BEGIN
        ROLLBACK TRANSACTION SetRule
        COMMIT TRANSACTION SetRule
        RAISERROR('SetRule: failed to SELECT 1 FROM dbo.Query ... ruleid %d', 18,-1,@ruleid)
        RETURN -1
    END

    SELECT @viewid = ViewID FROM dbo.Query WHERE RuleID = @ruleid
    IF (@@ERROR<>0 OR @viewid IS NULL OR @viewid < 1)
    BEGIN
        ROLLBACK TRANSACTION SetRule
        COMMIT TRANSACTION SetRule
        RAISERROR('SetRule: failed to SELECT @viewid = ViewID FROM dbo.Query ... ruleid %d', 18,-1,@ruleid)
        RETURN -1
    END

    UPDATE dbo.Views
        SET Status = Status|0x2 
                    
        FROM dbo.Views
        WHERE ViewID = @viewid
    IF (@@ERROR<>0)
    BEGIN
        ROLLBACK TRANSACTION SetRule
        COMMIT TRANSACTION SetRule
        RAISERROR('SetRule: failed to update Views for viewid %d, ruleid %d', 18,-1,@viewid,@ruleid)
        RETURN -1
    END
END

COMMIT TRANSACTION SetRule
RETURN 0


GO


