IF OBJECT_ID ( 'dbo.DelActionTmplCascade', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[DelActionTmplCascade]
GO


CREATE PROCEDURE [dbo].[DelActionTmplCascade]
	 @ownerjobid int,
	 @batch int = 0,
	 @versid int = NULL 
WITH ENCRYPTION
AS





IF (dbo.IsSingleVersID(@versid) = 0) 
BEGIN
	RAISERROR('DelActionTmplCascade: @versid cannot be bit combination %d',
		18,-1,@versid)
	RETURN -1
END
DECLARE @parentjobid int, @mt int, @versmask int
DECLARE @versid2 int
DECLARE @myerror int
DECLARE @myrowcount int
DECLARE @verscount int
SET @verscount = 0
DECLARE @dummy int
DECLARE @verifyNoChildActionByPJobID int
SET @verifyNoChildActionByPJobID = 0
DECLARE @stime int, @pidx int

exec master..nqp_sp_try 'DelActionTmplCascade', @pidx output, @stime output
EXEC master..nq_time @mt output

DECLARE @parentactionid int
DECLARE @nq_debug int
DECLARE @rc       int



IF (NOT EXISTS(SELECT * FROM dbo.Job(NOLOCK) WHERE JobID=@ownerjobid))
BEGIN
     exec master..nqp_sp_done @pidx, @stime
     RETURN 0
END

EXEC @rc = dbo.GetGlobalPref 9999 , @nq_debug output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN 
	IF (@batch=0 OR @nq_debug=1)
		RAISERROR('failed dbo.GetGlobalPref 9999; @rc %d.', 18, -1, @rc)
	exec master..nqp_sp_error @pidx
	RETURN -1
END

SELECT @parentjobid=ParentJobID, @versmask = VersID FROM dbo.Job WHERE JobID=@ownerjobid AND Status&0x08000000=0
IF (@@ROWCOUNT <> 1 OR @@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	IF (@batch=0 OR @nq_debug=1)
		RAISERROR('DelActionTmplCascade: invalid jobid %d',18,-1,@ownerjobid)
	RETURN -1
END

Declare @masterjobid int

SELECT @masterjobid=JobID FROM dbo.Job WHERE JobID=@ownerjobid AND Status&0x08004000=0x00004000


IF NOT EXISTS (SELECT 1 FROM dbo.ActionTmpl WHERE OwnerJobID = @ownerjobid) 	
	AND (@parentjobid IS NOT NULL)  					
BEGIN
	exec master..nqp_sp_done @pidx, @stime
	RETURN 0
END


DECLARE @strict_scheme int
EXEC @rc = GetActionScheme @strict_scheme OUT, @ownerjobid, @versid
IF (@rc <> 0 OR @@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RETURN -1
END



BEGIN TRANSACTION DelActionTmplCascade
SAVE TRANSACTION DelActionTmplCascade

CREATE TABLE #del_action (ActID int NULL)


IF (@parentjobid IS NULL) 
BEGIN
	IF (@strict_scheme = 0) 
	BEGIN
	        IF (@versid IS NULL)
	        BEGIN
			

		        SELECT @parentactionid = ActionID FROM ActionTmpl WHERE OwnerJobID = @ownerjobid

		        INSERT INTO #del_action (ActID)
			        SELECT DISTINCT ActionID 
			        FROM dbo.ActionTmpl
			        WHERE OwnerJobID = @ownerjobid 
			        UNION
			        SELECT DISTINCT ActionID 
			        FROM dbo.ActionTmpl, dbo.Job 
			        WHERE ParentJobID=@ownerjobid 
			        AND Status&0x08000000=0 
			        AND JobID=OwnerJobID
		        IF (@@ERROR<>0)
		        BEGIN
				ROLLBACK TRANSACTION DelActionTmplCascade
				COMMIT TRANSACTION DelActionTmplCascade
			        exec master..nqp_sp_error @pidx
			        IF (@batch=0 OR @nq_debug=1)
				        RAISERROR('DelActionTmplCascade: failed to insert into #del_action for jobid %d',18,-1,@ownerjobid)
			        RETURN -1
		        END
	        END
	        ELSE
	        BEGIN
			

		        SELECT @parentactionid = ActionID FROM ActionTmpl WHERE OwnerJobID = @parentjobid
        
		        INSERT INTO #del_action 
			        SELECT DISTINCT ActionID 
			        FROM dbo.ActionTmpl, dbo.Job 
			        WHERE JobID = OwnerJobID 
			        AND (OwnerJobID = @ownerjobid OR ParentJobID = @ownerjobid)
			        AND VersID & @versid = @versid
			        AND Status & 0x08000000=0
		        IF (@@ERROR<>0)
		        BEGIN
				ROLLBACK TRANSACTION DelActionTmplCascade
				COMMIT TRANSACTION DelActionTmplCascade
			        exec master..nqp_sp_error @pidx
			        IF (@batch=0 OR @nq_debug=1)
				        RAISERROR('DelActionTmplCascade: failed to insert into #del_action (2) for jobid %d',18,-1,@ownerjobid)
			        RETURN -1
		        END
	        END
	END

	ELSE 
	BEGIN
	        IF (@versid IS NULL)
	        BEGIN
			

		        INSERT INTO #del_action (ActID)
			        SELECT DISTINCT ActionID 
			        FROM dbo.ActionTmpl
			        WHERE OwnerJobID = @ownerjobid 
			        UNION
				
				
			        SELECT DISTINCT ActionID 
			        FROM dbo.ActionTmpl, dbo.Job 
			        WHERE ParentJobID=@ownerjobid 
			        AND Status&0x08000000=0 
			        AND JobID=OwnerJobID
		        IF (@@ERROR<>0)
		        BEGIN
				ROLLBACK TRANSACTION DelActionTmplCascade
				COMMIT TRANSACTION DelActionTmplCascade
			        exec master..nqp_sp_error @pidx
			        IF (@batch=0 OR @nq_debug=1)
				        RAISERROR('DelActionTmplCascade: failed to insert into #del_action for jobid %d',18,-1,@ownerjobid)
			        RETURN -1
		        END
	        END
	        ELSE
	        BEGIN
			

		        
			
			
			
			INSERT INTO #del_action 
				
			        SELECT DISTINCT A.ActionID 
			        FROM dbo.ActionTmpl A, dbo.ActionParentProperty PP, dbo.Props P
			        WHERE A.OwnerJobID = @ownerjobid
				AND A.ActionID = PP.ActionID
			        AND PP.PropID = P.PropID
			        AND P.ReservedInteger2 = @versid
				UNION
				
				SELECT DISTINCT A.ActionID
				FROM dbo.ActionTmpl A, dbo.Job J, dbo.Props P
				WHERE J.ParentJobID = @ownerjobid
				AND J.JobID = A.OwnerJobID
				AND A.PropID = P.PropID
				AND P.ReservedInteger2 = @versid
				AND J.Status & 0x08000000 = 0
		        IF (@@ERROR<>0)
		        BEGIN
				ROLLBACK TRANSACTION DelActionTmplCascade
				COMMIT TRANSACTION DelActionTmplCascade
			        exec master..nqp_sp_error @pidx
			        IF (@batch=0 OR @nq_debug=1)
				        RAISERROR('DelActionTmplCascade: failed to insert into #del_action (2) for jobid %d versid %d',
						18,-1,@ownerjobid, @versid)
			        RETURN -1
		        END
	        END
	END
END
ELSE  
	IF (@masterjobid IS NOT NULL) 
	BEGIN
		IF (@strict_scheme = 0) 
		BEGIN
		        IF (@versid IS NULL)
		        BEGIN
				
	
			        SELECT @parentactionid = ActionID FROM ActionTmpl WHERE OwnerJobID = @ownerjobid
	
			        INSERT INTO #del_action (ActID)
				        SELECT DISTINCT ActionID 
				        FROM dbo.ActionTmpl
				        WHERE OwnerJobID = @ownerjobid 
				        UNION
				        SELECT DISTINCT ActionID 
				        FROM dbo.ActionTmpl, dbo.Job 
				        WHERE MasterJobID=@ownerjobid 
				        AND Status&0x08000000=0 
				        AND JobID=OwnerJobID
			        IF (@@ERROR<>0)
			        BEGIN
					ROLLBACK TRANSACTION DelActionTmplCascade
					COMMIT TRANSACTION DelActionTmplCascade
				        exec master..nqp_sp_error @pidx
				        IF (@batch=0 OR @nq_debug=1)
					        RAISERROR('DelActionTmplCascade: failed to insert into #del_action for jobid %d',18,-1,@ownerjobid)
				        RETURN -1
			        END
		        END
		        ELSE
		        BEGIN
				
	
			        SELECT @parentactionid = ActionID FROM ActionTmpl WHERE OwnerJobID = @parentjobid
	        
			        INSERT INTO #del_action 
				        SELECT DISTINCT ActionID 
				        FROM dbo.ActionTmpl, dbo.Job 
				        WHERE JobID = OwnerJobID 
				        AND (OwnerJobID = @ownerjobid OR MasterJobID = @ownerjobid)
				        AND VersID & @versid = @versid
				        AND Status & 0x08000000=0
			        IF (@@ERROR<>0)
			        BEGIN
					ROLLBACK TRANSACTION DelActionTmplCascade
					COMMIT TRANSACTION DelActionTmplCascade
				        exec master..nqp_sp_error @pidx
				        IF (@batch=0 OR @nq_debug=1)
					        RAISERROR('DelActionTmplCascade: failed to insert into #del_action (2) for jobid %d',18,-1,@ownerjobid)
				        RETURN -1
			        END
		        END
		END
	
		ELSE 
		BEGIN
		        IF (@versid IS NULL)
		        BEGIN
				
	
			        INSERT INTO #del_action (ActID)
				        SELECT DISTINCT ActionID 
				        FROM dbo.ActionTmpl
				        WHERE OwnerJobID = @ownerjobid 
				        UNION
					
					
				        SELECT DISTINCT ActionID 
				        FROM dbo.ActionTmpl, dbo.Job 
				        WHERE MasterJobID=@ownerjobid 
				        AND Status&0x08000000=0 
				        AND JobID=OwnerJobID
			        IF (@@ERROR<>0)
			        BEGIN
					ROLLBACK TRANSACTION DelActionTmplCascade
					COMMIT TRANSACTION DelActionTmplCascade
				        exec master..nqp_sp_error @pidx
				        IF (@batch=0 OR @nq_debug=1)
					        RAISERROR('DelActionTmplCascade: failed to insert into #del_action for jobid %d',18,-1,@ownerjobid)
				        RETURN -1
			        END
		        END
		        ELSE
		        BEGIN
				
	
			        
				
				
				
				INSERT INTO #del_action 
					
				        SELECT DISTINCT A.ActionID 
				        FROM dbo.ActionTmpl A, dbo.Props P
				        WHERE A.OwnerJobID = @ownerjobid
					AND A.PropID = P.PropID
				        AND P.ReservedInteger2 = @versid
					UNION
					
					SELECT DISTINCT A.ActionID
					FROM dbo.ActionTmpl A, dbo.Job J, dbo.Props P
					WHERE J.MasterJobID = @ownerjobid
					AND J.JobID = A.OwnerJobID
					AND A.PropID = P.PropID
					AND P.ReservedInteger2 = @versid
					AND J.Status & 0x08000000 = 0
			        IF (@@ERROR<>0)
			        BEGIN
					ROLLBACK TRANSACTION DelActionTmplCascade
					COMMIT TRANSACTION DelActionTmplCascade
				        exec master..nqp_sp_error @pidx
				        IF (@batch=0 OR @nq_debug=1)
					        RAISERROR('DelActionTmplCascade: failed to insert into #del_action (2) for jobid %d versid %d',
							18,-1,@ownerjobid, @versid)
				        RETURN -1
			        END
		        END
		END
	END

ELSE 
BEGIN
	
	SELECT @versid2 = VersID FROM dbo.Job WHERE JobID = @ownerjobid AND Status & 0x08000000 = 0
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION DelActionTmplCascade
		COMMIT TRANSACTION DelActionTmplCascade
		exec master..nqp_sp_error @pidx
		IF (@batch=0 OR @nq_debug=1)
			RAISERROR('DelActionTmplCascade: failed to SELECT @versid2 for jobid %d', 18, -1, @ownerjobid)
		RETURN -1
	END
	
	IF (@versid IS NULL)
	BEGIN
		

		 SET @versid = @versid2 
	END
	ELSE IF (@versid <> @versid2)
	BEGIN
		RAISERROR('DelActionTmplCascade: VersID %d expected to be %d for Job %d',
				10,-1, @versid, @versid2, @ownerjobid)
		IF (@nq_debug=1)
		BEGIN
			ROLLBACK TRANSACTION DelActionTmplCascade
			COMMIT TRANSACTION DelActionTmplCascade
			exec master..nqp_sp_error @pidx
			RETURN -1
		END
	END
	IF (@strict_scheme = 0) 
	BEGIN
		

	        INSERT INTO #del_action SELECT ActionID FROM dbo.ActionTmpl WHERE OwnerJobID = @ownerjobid
	        IF (@@ERROR<>0)
	        BEGIN
		        ROLLBACK TRANSACTION DelActionTmplCascade
		        COMMIT TRANSACTION DelActionTmplCascade
		        exec master..nqp_sp_error @pidx
		        IF (@batch=0 OR @nq_debug=1)
			        RAISERROR('DelActionTmplCascade: failed to insert #del_action (3) jobid %d, versid %d',
					18, -1, @ownerjobid, @versid)
		        RETURN -1
	        END
	END
	ELSE 
	BEGIN
		

		
		INSERT INTO #del_action
			SELECT DISTINCT A.ActionID
			FROM dbo.ActionTmpl A, dbo.Props P
			WHERE A.OwnerJobID = @ownerjobid
			AND A.PropID = P.PropID
			AND P.ReservedInteger2 = @versid
			
	        IF (@@ERROR<>0)
	        BEGIN
		        ROLLBACK TRANSACTION DelActionTmplCascade
		        COMMIT TRANSACTION DelActionTmplCascade
		        exec master..nqp_sp_error @pidx
		        IF (@batch=0 OR @nq_debug=1)
			        RAISERROR('DelActionTmplCascade: failed to insert #del_action (4) jobid %d, versid %d',
					18, -1, @ownerjobid, @versid)
		        RETURN -1
	        END
	END
END


IF (@parentjobid IS NOT NULL And @masterjobid is NULL)
BEGIN
	
	
	
	
	UPDATE dbo.Job
		SET Status = Status & 0xFEFFFFFF, ModificationTime = @mt
		WHERE JobID = @ownerjobid		
	IF (@@ERROR <>0)
	BEGIN
		ROLLBACK TRANSACTION DelActionTmplCascade
		COMMIT TRANSACTION DelActionTmplCascade
		exec master..nqp_sp_error @pidx
		IF (@batch=0 OR @nq_debug=1)
			RAISERROR('DelActionTmplCascade: failed to set Job.Status, ownerjobid %d', 18, -1, @ownerjobid)
		RETURN -1
	END

END

ELSE 


BEGIN
	
	
	
	
	IF (@versid IS NULL)
	BEGIN
		
		
		IF (@parentjobid IS NULL) 
		UPDATE dbo.Job
			SET Status = Status & 0xFEFFFFFF, ModificationTime = @mt
			WHERE ParentJobID = @ownerjobid AND Status&0x08000000=0
		ELSE
			UPDATE dbo.Job
			SET Status = Status & 0xFEFFFFFF, ModificationTime = @mt
			WHERE MasterJobID = @ownerjobid AND Status&0x08000000=0
		IF (@@ERROR <>0)
		BEGIN
			ROLLBACK TRANSACTION DelActionTmplCascade
			COMMIT TRANSACTION DelActionTmplCascade
			exec master..nqp_sp_error @pidx
			IF (@batch=0 OR @nq_debug=1)
				RAISERROR('DelActionTmplCascade: failed to set update Job for JobID %d', 18, -1, @ownerjobid)
			RETURN -1
		END
		
		UPDATE dbo.Job
			SET Status = Status & 0xFEFFFFFF, ModificationTime = @mt
			WHERE JobID = @ownerjobid		
		IF (@@ERROR <>0)
		BEGIN
			ROLLBACK TRANSACTION DelActionTmplCascade
			COMMIT TRANSACTION DelActionTmplCascade
			exec master..nqp_sp_error @pidx
			IF (@batch=0 OR @nq_debug=1)
				RAISERROR('DelActionTmplCascade: failed to set Job.Status (2), ownerjobid %d',
					18, -1, @ownerjobid)
			RETURN -1
	
			
			IF (@nq_debug <> 0)
			BEGIN
				SET @verifyNoChildActionByPJobID = @ownerjobid
			END
		END
	END
	ELSE 
	BEGIN
		

		

		
		IF (@parentjobid IS NULL)
		UPDATE dbo.Job
			SET Status = Status & 0xFEFFFFFF, ModificationTime = @mt
			WHERE ParentJobID = @ownerjobid AND Status&0x08000000=0
			AND VersID = @versid
		ELSE
			UPDATE dbo.Job
			SET Status = Status & 0xFEFFFFFF, ModificationTime = @mt
			WHERE MasterJobID = @ownerjobid AND Status&0x08000000=0
			AND VersID = @versid
		IF (@@ERROR <>0)
		BEGIN
			ROLLBACK TRANSACTION DelActionTmplCascade
			COMMIT TRANSACTION DelActionTmplCascade
			exec master..nqp_sp_error @pidx
			IF (@batch=0 OR @nq_debug=1)
				RAISERROR('DelActionTmplCascade: failed to set update Job (2) for JobID %d', 18, -1, @ownerjobid)
			RETURN -1
		END

		
	        
	        
		
		
		
		
		Set @verscount=0	
		IF (@parentjobid IS NULL)
		Begin
		IF (@strict_scheme = 0)
		BEGIN
			
		        SELECT @verscount = COUNT(DISTINCT APP.VersID)
			        FROM dbo.ActionParentProperty APP, dbo.ActionTmpl A
			        WHERE A.OwnerJobID = @ownerjobid
			        AND A.ActionID = APP.ActionID
				AND APP.VersID <> @versid 
					
	                IF (@@ERROR <> 0)
	                BEGIN
		                ROLLBACK TRANSACTION DelActionTmplCascade
		                COMMIT TRANSACTION DelActionTmplCascade
		                exec master..nqp_sp_error @pidx
		                IF (@batch=0 OR @nq_debug=1)
			                RAISERROR('DelActionTmplCascade: failed to SELECT @verscount = COUNT(DISTINCT APP.VersID)..., ownerjobid %d',
				                18, -1, @ownerjobid)
		                RETURN -1
	                END
		END
		ELSE 
		BEGIN
			IF (@nq_debug <> 0)
			BEGIN
				IF EXISTS (SELECT 1 
					FROM dbo.ActionParentProperty APP, dbo.ActionTmpl A, dbo.Props P
			                WHERE A.OwnerJobID = @ownerjobid
			                AND A.ActionID = APP.ActionID
				        AND APP.PropID = P.PropID
				        AND P.ReservedInteger2 IS NULL)
				BEGIN
		                        ROLLBACK TRANSACTION DelActionTmplCascade
		                        COMMIT TRANSACTION DelActionTmplCascade
		                        exec master..nqp_sp_error @pidx
		                        IF (@batch=0 OR @nq_debug=1)
			                        RAISERROR('DelActionTmplCascade: unexpect ReservedInteger2(VersID) being NULL, ownerjobid %d',
				                        18, -1, @ownerjobid)
		                        RETURN -1
				END
			END

		        SELECT @verscount = COUNT(DISTINCT P.ReservedInteger2) 
			        FROM dbo.ActionParentProperty APP, dbo.ActionTmpl A, dbo.Props P
			        WHERE A.OwnerJobID = @ownerjobid
			        AND A.ActionID = APP.ActionID
				AND APP.PropID = P.PropID
				AND P.ReservedInteger2 IS NOT NULL 
				AND P.ReservedInteger2 <> @versid 
					
	                IF (@@ERROR <> 0)
	                BEGIN
		                ROLLBACK TRANSACTION DelActionTmplCascade
		                COMMIT TRANSACTION DelActionTmplCascade
		                exec master..nqp_sp_error @pidx
		                IF (@batch=0 OR @nq_debug=1)
			                RAISERROR('DelActionTmplCascade: failed to SELECT @verscount = COUNT(DISTINCT P.ReservedInteger2)..., ownerjobid %d',
				                18, -1, @ownerjobid)
		                RETURN -1
	                END
	        END
        	END
	        IF (@verscount = 0) 
	        BEGIN
		        UPDATE dbo.Job
			        SET Status = Status & 0xFEFFFFFF, ModificationTime = @mt
			        WHERE JobID = @ownerjobid		
		        IF (@@ERROR <>0)
		        BEGIN
			        ROLLBACK TRANSACTION DelActionTmplCascade
			        COMMIT TRANSACTION DelActionTmplCascade
			        exec master..nqp_sp_error @pidx
			        IF (@batch=0 OR @nq_debug=1)
				        RAISERROR('DelActionTmplCascade: failed to set Job.Status (3), ownerjobid %d',
					        18, -1, @ownerjobid)
			        RETURN -1
	        
			        
			        IF (@nq_debug <> 0)
			        BEGIN
				        SET @verifyNoChildActionByPJobID = @ownerjobid
			        END
		        END
		END
	END
END




IF (@versid IS NULL)
BEGIN
	

	DELETE dbo.ActionBaseScript FROM #del_action D WHERE ActionID = D.ActID
	IF (@@ERROR <>0)
	BEGIN
		ROLLBACK TRANSACTION DelActionTmplCascade
		COMMIT TRANSACTION DelActionTmplCascade
		exec master..nqp_sp_error @pidx
		IF (@batch=0 OR @nq_debug=1)
			RAISERROR('DelActionTmplCascade: failed to delete from ActionBaseScript for JobID %d', 18, -1, @ownerjobid)
		RETURN -1
	END
END
ELSE
BEGIN
	IF (@strict_scheme = 0) 
	BEGIN
		

		DELETE dbo.ActionBaseScript FROM #del_action WHERE ActionID = ActID AND VersID = @versid
	END
	ELSE
	BEGIN
		

		DELETE dbo.ActionBaseScript FROM #del_action 
			WHERE ActionID = ActID
			
			
	END
	IF (@@ERROR <>0)
	BEGIN
		ROLLBACK TRANSACTION DelActionTmplCascade
		COMMIT TRANSACTION DelActionTmplCascade
		exec master..nqp_sp_error @pidx
		IF (@batch=0 OR @nq_debug=1)
			RAISERROR('DelActionTmplCascade: failed to delete from ActionBaseScript (2) for JobID %d', 18, -1, @ownerjobid)
		RETURN -1
	END
END


IF (@parentjobid IS NULL)
BEGIN
	IF (@versid IS NULL)
	BEGIN
		

		DELETE dbo.ActionParentProperty FROM #del_action WHERE ActionID = ActID
		IF (@@ERROR <>0)
		BEGIN
			ROLLBACK TRANSACTION DelActionTmplCascade
			COMMIT TRANSACTION DelActionTmplCascade
			exec master..nqp_sp_error @pidx
			IF (@batch=0 OR @nq_debug=1)
				RAISERROR('DelActionTmplCascade: failed to delete from ActionParentProperty for JobID %d, Versid "%d"', 18, -1, @ownerjobid, @versid)
			RETURN -1
		END
	END
	ELSE 
	BEGIN
		IF (@strict_scheme = 0) 
		BEGIN
			

			DELETE dbo.ActionParentProperty FROM #del_action WHERE ActionID = ActID AND VersID = @versid
			
		END
		ELSE
		BEGIN
			

			DELETE dbo.ActionParentProperty FROM #del_action D
				WHERE ActionID = D.ActID
			
		END
		IF (@@ERROR <>0)
		BEGIN
			ROLLBACK TRANSACTION DelActionTmplCascade
			COMMIT TRANSACTION DelActionTmplCascade
			exec master..nqp_sp_error @pidx
			IF (@batch=0 OR @nq_debug=1)
				RAISERROR('DelActionTmplCascade: failed to delete from ActionParentProperty (2) for JobID %d VersID %d',
					18, -1, @ownerjobid, @versid)
			RETURN -1
		END
	END
END
ELSE 
	
BEGIN
	IF (@strict_scheme = 1) 
	BEGIN
		

		DELETE dbo.ActionParentProperty FROM #del_action D
			WHERE ActionID = D.ActID
		IF (@@ERROR <>0)
		BEGIN
			ROLLBACK TRANSACTION DelActionTmplCascade
			COMMIT TRANSACTION DelActionTmplCascade
			exec master..nqp_sp_error @pidx
			IF (@batch=0 OR @nq_debug=1)
				RAISERROR('DelActionTmplCascade: failed to delete from ActionParentProperty (3) for JobID %d VersID %d',
					18, -1, @ownerjobid, @versid)
			RETURN -1
		END
	END
END


IF (@strict_scheme = 0) 
BEGIN
	
	
	
	
	
	IF (@parentjobid IS NULL AND EXISTS (
		SELECT 1 FROM dbo.ActionTmpl A, dbo.ActionParentProperty P
			WHERE A.ActionID = P.ActionID
			AND A.OwnerJobID = @ownerjobid))
	BEGIN
		
		
		
		DELETE dbo.ActionTmpl FROM #del_action WHERE ActionID = ActID AND OwnerJobID <> @ownerjobid
		IF (@@ERROR <>0)
		BEGIN
			ROLLBACK TRANSACTION DelActionTmplCascade
			COMMIT TRANSACTION DelActionTmplCascade
			exec master..nqp_sp_error @pidx
			IF (@batch=0 OR @nq_debug=1)
				RAISERROR('DelActionTmplCascade: failed to delete from ActionTmpl for JobID %d', 18, -1, @ownerjobid)
			RETURN -1
		END
	END
	ELSE
	BEGIN
		

		DELETE dbo.ActionTmpl FROM #del_action WHERE ActionID = ActID
		IF (@@ERROR <>0)
		BEGIN
			ROLLBACK TRANSACTION DelActionTmplCascade
			COMMIT TRANSACTION DelActionTmplCascade
			exec master..nqp_sp_error @pidx
			IF (@batch=0 OR @nq_debug=1)
				RAISERROR('DelActionTmplCascade: failed to delete from ActionTmpl (2) for JobID %d', 18, -1, @ownerjobid)
			RETURN -1
		END
	END
END

ELSE 
BEGIN
		

	DELETE dbo.ActionTmpl FROM #del_action WHERE ActionID = ActID
	IF (@@ERROR <>0)
	BEGIN
		ROLLBACK TRANSACTION DelActionTmplCascade
		COMMIT TRANSACTION DelActionTmplCascade
		exec master..nqp_sp_error @pidx
		IF (@batch=0 OR @nq_debug=1)
			RAISERROR('DelActionTmplCascade: failed to delete from ActionTmpl (3) for JobID %d VersID %d',
				18, -1, @ownerjobid, @versid)
		RETURN -1
	END
END


IF (@nq_debug <> 0)
BEGIN
	IF (@verifyNoChildActionByPJobID <> 0)
	BEGIN
		
		
		
		SET @parentjobid = @verifyNoChildActionByPJobID
		SELECT @dummy = COUNT(*)
			FROM dbo.Job J, dbo.ActionTmpl A
			WHERE J.ParentJobID = @parentjobid
			AND A.OwnerJobID = J.JobID
			AND J.Status & 0x08000000 = 0
		IF (@dummy <> 0)
		BEGIN
			ROLLBACK TRANSACTION DelActionTmplCascade
			COMMIT TRANSACTION DelActionTmplCascade
			exec master..nqp_sp_error @pidx
			RAISERROR('DelActionTmplCascade: expect no child actions for Parent Job ID %d @ownerjobid %d %versid %d',
				18, -1, @parentjobid, @ownerjobid, @versid)
			RETURN -1
		END
	END

	EXEC @rc = dbo.verifyAllActions 'DelActionTmplCascade'
	IF (@@trancount = 0) 
	BEGIN
		exec master..nqp_sp_error @pidx
		RETURN -1
	END
END

COMMIT TRANSACTION DelActionTmplCascade
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


