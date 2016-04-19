IF OBJECT_ID ( 'dbo.DelQuery', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[DelQuery]
GO


CREATE PROCEDURE [dbo].[DelQuery]
	@viewid int,		
	@parentgrpobjid int,	
	@grpobjid int,		
	@ruleid int,		
	@precedenceid int	
WITH ENCRYPTION
AS


DECLARE @rc int
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'DelQuery', @pidx output, @stime output

DECLARE @nq_debug	int

EXEC @rc = dbo.GetGlobalPref 9999 , @nq_debug output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN 
	IF (@nq_debug=1)
		RAISERROR('failed dbo.GetGlobalPref 9999; @rc %d.', 18, -1, @rc)
	exec master..nqp_sp_error @pidx
	RETURN -1
END

CREATE TABLE #view (ViewID INT NULL)

INSERT #view (ViewID)
 SELECT DISTINCT ViewID 
  FROM dbo.Query 
   WHERE ViewID=CASE WHEN @viewid IS NULL THEN ViewID ELSE @viewid END
   AND ParentGrpObjID=CASE WHEN @parentgrpobjid IS NULL THEN ParentGrpObjID ELSE @parentgrpobjid END
   AND GrpObjID=CASE WHEN @grpobjid IS NULL THEN GrpObjID ELSE @grpobjid END
   AND RuleID=CASE WHEN @ruleid IS NULL THEN RuleID ELSE @ruleid END
   AND PrecedenceID=CASE WHEN @precedenceid IS NULL THEN PrecedenceID ELSE @precedenceid END


BEGIN TRANSACTION DelQuery
SAVE TRANSACTION DelQuery

UPDATE dbo.Views
 SET Status = Status|0x2 
 			 
  FROM dbo.Views A, #view B
  WHERE A.ViewID = B.ViewID
  AND B.ViewID IS NOT NULL 
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION DelQuery
	COMMIT TRANSACTION DelQuery
	exec master..nqp_sp_error @pidx
	RAISERROR('DelQuery: failed to update Views for viewid %d, parentgrpobjid %d, grpobjid %d, ruleid %d',
		18,-1,@viewid,@parentgrpobjid,@grpobjid,@ruleid)
	RETURN -1
END



IF (@grpobjid IS NOT NULL AND @grpobjid <> 0)
BEGIN
	
	
	
	
	IF (@viewid IS NULL OR @viewid = 0)
	BEGIN
		ROLLBACK TRANSACTION DelQuery
		COMMIT TRANSACTION DelQuery
		exec master..nqp_sp_error @pidx
		RAISERROR('DelQuery: viewid cannot be NULL when groupobjid %d is not NULL',
			18,-1, @grpobjid)
		RETURN -1
	END

	EXEC @rc = dbo.DeleteServerGroup @viewid, @grpobjid, 1 
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION DelQuery
		COMMIT TRANSACTION DelQuery
		exec master..nqp_sp_error @pidx
		RAISERROR('DelQuery: Error executing dbo.DeleteServerGroup for viewid %d, groupid %d',
			18,-1, @viewid, @grpobjid)
		RETURN -1
	END

	IF (@nq_debug=1)
	BEGIN
		
		IF EXISTS (SELECT 1 FROM dbo.Object WHERE ObjID = @grpobjid AND Status & 0x08000000 = 0)
		BEGIN
			ROLLBACK TRANSACTION DelQuery
			COMMIT TRANSACTION DelQuery
			exec master..nqp_sp_error @pidx
			RAISERROR('DelQuery: server group object @grpobjid %d was not deleted for viewid %d.',
				18,-1,@grpobjid, @viewid)
			RETURN -1
		END

		IF EXISTS (SELECT 1 FROM dbo.ViewHierarchy
			WHERE ObjID = @grpobjid AND ViewID = @viewid AND Status & 0x08000000 = 0)
		BEGIN
			ROLLBACK TRANSACTION DelQuery
			COMMIT TRANSACTION DelQuery
			exec master..nqp_sp_error @pidx
			RAISERROR('DelQuery: server group object %d still exists in ViewHierarchy for view %d.',
				18,-1,@grpobjid, @viewid)
			RETURN -1
		END
	END
END

DELETE dbo.Query
	WHERE ViewID=CASE WHEN @viewid IS NULL THEN ViewID ELSE @viewid END
	AND ParentGrpObjID=CASE WHEN @parentgrpobjid IS NULL THEN ParentGrpObjID ELSE @parentgrpobjid END
	AND GrpObjID=CASE WHEN @grpobjid IS NULL THEN GrpObjID ELSE @grpobjid END
	AND RuleID=CASE WHEN @ruleid IS NULL THEN RuleID ELSE @ruleid END
	AND PrecedenceID=CASE WHEN @precedenceid IS NULL THEN PrecedenceID ELSE @precedenceid END
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION DelQuery
	COMMIT TRANSACTION DelQuery
	exec master..nqp_sp_error @pidx
	RAISERROR('DelQuery: failed to delete query, viewid %d, parentgrpobjid %d, grpobjid %d, ruleid %d',18,-1,@viewid,@parentgrpobjid,@grpobjid,@ruleid)
	RETURN -1
END


DELETE dbo.Rules
	FROM dbo.Query q
	WHERE q.ViewID=CASE WHEN @viewid IS NULL THEN q.ViewID ELSE @viewid END
	AND q.ParentGrpObjID=CASE WHEN @parentgrpobjid IS NULL THEN q.ParentGrpObjID ELSE @parentgrpobjid END
	AND q.GrpObjID=CASE WHEN @grpobjid IS NULL THEN q.GrpObjID ELSE @grpobjid END
	AND q.RuleID=CASE WHEN @ruleid IS NULL THEN q.RuleID ELSE @ruleid END
	AND q.PrecedenceID=CASE WHEN @precedenceid IS NULL THEN q.PrecedenceID ELSE @precedenceid END
	AND q.RuleID = dbo.Rules.RuleID
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION DelQuery
	COMMIT TRANSACTION DelQuery
	exec master..nqp_sp_error @pidx
	RAISERROR('DelQuery: failed to delete rules, viewid %d, parentgrpobjid %d, grpobjid %d, ruleid %d',18,-1,@viewid,@parentgrpobjid,@grpobjid,@ruleid)
	RETURN -1
END

COMMIT TRANSACTION DelQuery
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


