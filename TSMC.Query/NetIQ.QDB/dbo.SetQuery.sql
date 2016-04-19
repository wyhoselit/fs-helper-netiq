IF OBJECT_ID ( 'dbo.SetQuery', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[SetQuery]
GO








CREATE PROCEDURE [dbo].[SetQuery]
	@viewid int,
	@parentgrpobjid int,	
	@grpobjid int output,	
	@ruleid int,
	@precedenceid int,
	@groupname varchar(128)
WITH ENCRYPTION
AS




DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'SetQuery', @pidx output, @stime output
DECLARE @now int
DECLARE @ogroupname varchar(128)
DECLARE @rc  int
DECLARE @viewrootobjid int
DECLARE @nq_debug	int

SELECT @viewrootobjid = ObjID FROM dbo.ViewHierarchy WHERE ParentObjID IS NULL AND ViewID = @viewid
EXEC master..nq_now @now output

EXEC @rc = dbo.GetGlobalPref 9999 , @nq_debug output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN 
	IF (@nq_debug=1)
		RAISERROR('failed dbo.GetGlobalPref 9999; @rc %d.', 18, -1, @rc)
	exec master..nqp_sp_error @pidx
	RETURN -1
END

IF NOT EXISTS (SELECT ViewID FROM dbo.Views WHERE ViewID=@viewid AND (Name LIKE '{%}' OR Name LIKE '<%>'))
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('SetQuery: invalid or not a dynamic custom viewid %d',18,-1,@viewid)
	RETURN -1
END

IF (@ruleid IS NULL)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('SetQuery: ruleid cannot be NULL',18,-1)
	RETURN -1
END


IF NOT EXISTS (SELECT 1 FROM dbo.Rules WHERE RuleID=@ruleid)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('SetQuery: ruleid %d must exist before creating query',18,-1,@ruleid)
	RETURN -1
END


IF ( @parentgrpobjid<>0) 
	AND (NOT EXISTS (SELECT ViewID FROM dbo.Query WHERE ViewID=@viewid AND ParentGrpObjID=0 AND GrpObjID=0))
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('SetQuery: must set viewquery before setting groupquery, viewid %d, parentgrpobjid %d, grpobjid %d, ruleid %d',18,-1,@viewid,@parentgrpobjid,@grpobjid,@ruleid)
	RETURN -1
END

BEGIN TRANSACTION SetQuery
SAVE TRANSACTION SetQuery

UPDATE dbo.Views
 SET Status = Status|0x2 
 			 
  FROM dbo.Views
  WHERE ViewID = @viewid
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION SetQuery
	COMMIT TRANSACTION SetQuery
	exec master..nqp_sp_error @pidx
	RAISERROR('SetQuery: failed to update Views for viewid %d, parentgrpobjid %d, grpobjid %d, ruleid %d',
		18,-1,@viewid,@parentgrpobjid,@grpobjid,@ruleid)
	RETURN -1
END




IF EXISTS (SELECT ViewID FROM dbo.Query
	WHERE ViewID=@viewid AND ParentGrpObjID=@parentgrpobjid AND GrpObjID=@grpobjid
	AND RuleID=@ruleid AND @parentgrpobjid = 0)
BEGIN
	
	
	ROLLBACK TRANSACTION SetQuery
	COMMIT TRANSACTION SetQuery
	exec master..nqp_sp_error @pidx
	RAISERROR('SetQuery: should not update a view query with the same ruleid %d, viewid %d',
		18,-1,@ruleid,@viewid)
	RETURN -1
END

ELSE IF EXISTS (SELECT ViewID FROM dbo.Query
	WHERE ViewID=@viewid AND ParentGrpObjID=@parentgrpobjid AND GrpObjID=@grpobjid AND @grpobjid <> 0)
	
BEGIN
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION SetQuery
		COMMIT TRANSACTION SetQuery
		exec master..nqp_sp_error @pidx
		RAISERROR('SetQuery: failed IF EXISTS (SELECT ViewID FROM dbo.Query WHERE ViewID=... 2',18,-1)
		RETURN -1
	END

	
	IF (@nq_debug=1)
	BEGIN
		
		IF NOT EXISTS (SELECT 1 FROM dbo.Object WHERE ObjID = @grpobjid AND Status & 0x08000000 = 0)
		BEGIN
			ROLLBACK TRANSACTION SetQuery
			COMMIT TRANSACTION SetQuery
			exec master..nqp_sp_error @pidx
			RAISERROR('SetQuery: server group object @grpobjid %d is expected to exist for viewid %d.',
				18,-1,@grpobjid, @viewid)
			RETURN -1
		END

		IF NOT EXISTS (SELECT 1 FROM dbo.ViewHierarchy
			WHERE ObjID = @grpobjid AND ViewID = @viewid AND Status & 0x08000000 = 0)
		BEGIN
			ROLLBACK TRANSACTION SetQuery
			COMMIT TRANSACTION SetQuery
			exec master..nqp_sp_error @pidx
			RAISERROR('SetQuery: missing server group object %d in ViewHierarchy for view %d.',
				18,-1,@grpobjid, @viewid)
			RETURN -1
		END

		SELECT @ogroupname=Name FROM dbo.Object WHERE ObjID = @grpobjid AND Status & 0x08000000 = 0
		IF (@groupname <> @ogroupname)
		BEGIN
			ROLLBACK TRANSACTION SetQuery
			COMMIT TRANSACTION SetQuery
			exec master..nqp_sp_error @pidx
			RAISERROR('SetQuery: passed-in @groupname %s <> existing groupname %s',
				18,-1,@groupname, @ogroupname)
			RETURN -1
		END

		
		IF (@parentgrpobjid <> @viewrootobjid)
		BEGIN
			ROLLBACK TRANSACTION SetQuery
			COMMIT TRANSACTION SetQuery
			exec master..nqp_sp_error @pidx
			RAISERROR('SetQuery: passed-in @parentgrpobjid %d <> @viewrootobjid',
				18,-1,@parentgrpobjid, @viewrootobjid)
			RETURN -1
		END

	END

	UPDATE dbo.Query
		SET CreateTime=@now,
		CreateUserID=SUSER_SID(),
		PrecedenceID=@precedenceid,
		RuleID=@ruleid
		WHERE ViewID=@viewid
		AND ParentGrpObjID=@parentgrpobjid
		AND GrpObjID=@grpobjid
		
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION SetQuery
		COMMIT TRANSACTION SetQuery
		exec master..nqp_sp_error @pidx
		RAISERROR('SetQuery: failed to update query 2, viewid %d, parentgrpobjid %d, grpobjid %d, ruleid %d',
			18,-1,@viewid,@parentgrpobjid,@grpobjid,@ruleid)
		RETURN -1
	END
END
ELSE 
BEGIN
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION SetQuery
		COMMIT TRANSACTION SetQuery
		exec master..nqp_sp_error @pidx
		RAISERROR('SetQuery: failed IF EXISTS (SELECT ViewID FROM dbo.Query WHERE ViewID=...',18,-1)
		RETURN -1
	END

	
	IF (@groupname IS NULL OR @groupname = '')
	BEGIN
		INSERT dbo.Query (ViewID,CreateUserID,CreateTime,ParentGrpObjID,GrpObjID,RuleID,PrecedenceID)
			VALUES (@viewid,SUSER_SID(),@now,@parentgrpobjid,@grpobjid,@ruleid,@precedenceid)
		IF (@@ERROR<>0)
		BEGIN
			ROLLBACK TRANSACTION SetQuery
			COMMIT TRANSACTION SetQuery
			exec master..nqp_sp_error @pidx
			RAISERROR('SetQuery: failed to insert query, viewid %d, parentgrpobjid %d, grpobjid %d, ruleid %d, precedenceid %d',18,-1,@viewid,@parentgrpobjid,@grpobjid,@ruleid,@precedenceid)
			RETURN -1
		END
		
		IF (@nq_debug=1)
		BEGIN
			IF (@parentgrpobjid <> 0)
			BEGIN
				ROLLBACK TRANSACTION SetQuery
				COMMIT TRANSACTION SetQuery
				exec master..nqp_sp_error @pidx
				RAISERROR('SetQuery: @parentgrpobjid %d (of view query ruleid %d) <> 0',
					18,-1,@parentgrpobjid, @ruleid)
				RETURN -1
			END
		END
	END

	
	ELSE
	IF EXISTS (SELECT 1 FROM dbo.Object o, dbo.ViewHierarchy h
		WHERE o.Name = @groupname AND o.ObjID = h.ObjID
		AND o.TypeID = 1
		AND h.ViewID = @viewid
		AND o.Status & 0x08000000 = 0
		AND h.Status & 0x08000000 = 0)
	BEGIN
		
		ROLLBACK TRANSACTION SetQuery
		COMMIT TRANSACTION SetQuery
		exec master..nqp_sp_error @pidx
		RAISERROR('SetQuery: group %s should not have existed. viewid %d, grpobjid %d.',
			18,-1,@groupname,@viewid,@grpobjid)
		RETURN -1
	END
	ELSE 
	BEGIN
		EXEC @rc=dbo.CreateServerGroup @viewid,@grpobjid output,@groupname,@viewrootobjid,
			NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL
		IF (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION SetQuery
			COMMIT TRANSACTION SetQuery
			exec master..nqp_sp_error @pidx
			RAISERROR('SetQuery: failed to create server group for viewid %d, parentgrpobjid %d, grpobjid %d %s, ruleid %d, precedenceid %d',
				18,-1,@viewid,@parentgrpobjid,@grpobjid,@groupname,@ruleid,@precedenceid)
			RETURN -1
		END
		
		INSERT dbo.Query (ViewID,CreateUserID,CreateTime,ParentGrpObjID,GrpObjID,RuleID,PrecedenceID)
			VALUES (@viewid,SUSER_SID(),@now,@viewrootobjid,@grpobjid,@ruleid,@precedenceid)
		IF (@@ERROR<>0)
		BEGIN
			ROLLBACK TRANSACTION SetQuery
			COMMIT TRANSACTION SetQuery
			exec master..nqp_sp_error @pidx
			RAISERROR('SetQuery: failed to insert query, viewid %d, parentgrpobjid %d, grpobjid %d %s, ruleid %d, precedenceid %d',
				18,-1,@viewid,@parentgrpobjid,@grpobjid,@groupname,@ruleid,@precedenceid)
			RETURN -1
		END

		
		IF (@nq_debug=1)
		BEGIN
			
			IF NOT EXISTS (SELECT 1 FROM dbo.Object WHERE ObjID = @grpobjid AND Status & 0x08000000 = 0)
			BEGIN
				ROLLBACK TRANSACTION SetQuery
				COMMIT TRANSACTION SetQuery
				exec master..nqp_sp_error @pidx
				RAISERROR('SetQuery: server group object @grpobjid %d is expected to exist for viewid %d.',
					18,-1,@grpobjid, @viewid)
				RETURN -1
			END

			SELECT @ogroupname=Name FROM dbo.Object WHERE ObjID = @grpobjid AND Status & 0x08000000 = 0
			IF (@groupname <> @ogroupname)
			BEGIN
				ROLLBACK TRANSACTION SetQuery
				COMMIT TRANSACTION SetQuery
				exec master..nqp_sp_error @pidx
				RAISERROR('SetQuery: passed-in @groupname %s <> existing groupname %s',
					18,-1,@groupname, @ogroupname)
				RETURN -1
			END

			IF NOT EXISTS (SELECT 1 FROM dbo.ViewHierarchy
				WHERE ObjID = @grpobjid AND ViewID = @viewid AND Status & 0x08000000 = 0)
			BEGIN
				ROLLBACK TRANSACTION SetQuery
				COMMIT TRANSACTION SetQuery
				exec master..nqp_sp_error @pidx
				RAISERROR('SetQuery: missing server group object %d in ViewHierarchy for view %d.',
					18,-1,@grpobjid, @viewid)
				RETURN -1
			END
		END
	END
END

COMMIT TRANSACTION SetQuery
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


