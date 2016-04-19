IF OBJECT_ID ( 'dbo.CreateEventDetailAction', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateEventDetailAction]
GO


CREATE PROCEDURE [dbo].[CreateEventDetailAction]
	@eventid int,
	@jobid int,
	@actionmsg varchar(4000),
	@aidx_cnt int, 
	@actionidx varchar (255)
WITH ENCRYPTION
AS









DECLARE @actionstatus int
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'CreateEventDetailAction', @pidx output, @stime output
DECLARE @akpname varchar(256), @actidx int, @cnt int,
	@msg varchar(255), @l_aidx varchar(255), @flag int,
	@start_time int, @rc int, @val int
IF (@jobid IS NULL) 
BEGIN
	exec master..nqp_sp_done @pidx, @stime
	RETURN 0
END


EXEC @rc = dbo.GetGlobalPref 29 , @val output
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('GetEventListInSecByViewID: failed dbo.GetGlobalPref 29',18,-1)
	RETURN -1
END

SELECT @cnt = 0
SELECT @start_time=FirstOccurTime
	FROM dbo.EventDetail (NOLOCK)
	WHERE EventID = @eventid
IF (@@ROWCOUNT <> 1)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateEventDetailAction: failed to retrieve FirstOccurTime(ActionStartTime) from dbo.EventDetail for EventID %d', 18, -1, @eventid) 
	RETURN -1  
END

BEGIN TRANSACTION CreateEventDetailAction
SAVE TRANSACTION CreateEventDetailAction

WHILE (@cnt < @aidx_cnt)
BEGIN  
	
	IF CHARINDEX(',',@actionidx) = 0
 		GOTO OneIdx

	
	SELECT @l_aidx = SUBSTRING(@actionidx,1,CHARINDEX(',',@actionidx)-1)
	SELECT @msg = SUBSTRING(@actionmsg,1,CHARINDEX(',',@actionmsg)-1)
					 
	
	SELECT @flag = CASE CHARINDEX('MC_',@l_aidx) WHEN 0 THEN 2   
		ELSE 1 END  

	
	IF (@flag = 1)
		SELECT @l_aidx = REPLACE(@l_aidx,'MC_','')



	EXEC dbo.GetLeadingInteger @l_aidx, @actidx output

	SELECT @akpname = ActionName 
		FROM dbo.ActionTmpl 
		WHERE ActionIdx = @actidx 
		AND OwnerJobID = @jobid
	IF (@@ROWCOUNT <> 1 OR @@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION CreateEventDetailAction
		COMMIT TRANSACTION CreateEventDetailAction
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateEventDetailAction: failed to retrieve ActionName for ownerjobid %d actionidx %d', 18, -1, @jobid,@actidx) 
		RETURN -1  
	END

	IF CHARINDEX('Undefined', @msg) > 0  
		SET @actionstatus = 0x00010000
	ELSE IF CHARINDEX('Progress', @msg) > 0
		SET @actionstatus = 0x00020000
	ELSE IF CHARINDEX ('Unscheduled', @msg) > 0
		SET @actionstatus = 0x00040000
	ELSE 
		SET @actionstatus = 0x00080000

	SET @actionstatus = @actionstatus|@flag

	INSERT dbo.EventDetailAction (EventID, ActionIdx, AKPName, ActionMsg, Status, ActionStartTime) 
		VALUES (@eventid, @actidx, @akpname, @msg, @actionstatus, @start_time)	
	IF (@@ERROR <> 0)	
	BEGIN
		ROLLBACK TRANSACTION CreateEventDetailAction
		COMMIT TRANSACTION CreateEventDetailAction
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateEventDetailAction: failed to create an event detail action for eventid  %d', 18, -1, @eventid) 
		RETURN -1 
	END
	IF (@val = 1)	
	BEGIN  
		IF (@flag = 1)
			EXEC @rc = dbo.CreateActionHistory @jobid, @actidx, @eventid, 3
		ELSE
			EXEC @rc = dbo.CreateActionHistory @jobid, @actidx, @eventid, 1
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
			RAISERROR('CreateEventDetailAction: CreateActionHistory failed, eventid %d, jobid %d, actidx %d',18,-1,@eventid,@jobid, @actidx)
	END

	SELECT @actionidx = SUBSTRING(@actionidx,CHARINDEX(',',@actionidx)+1,255)
	SELECT @actionmsg = SUBSTRING(@actionmsg,CHARINDEX(',',@actionmsg)+1,255)

	
	IF CHARINDEX(',',@actionidx) = 0
	BEGIN
OneIdx:
		
		
		SELECT @flag = CASE CHARINDEX('MC_',@actionidx) WHEN 0 THEN 2   
			ELSE 1 END  

		IF (@flag = 1)
			SELECT @actionidx = REPLACE(@actionidx,'MC_','')



		EXEC dbo.GetLeadingInteger @actionidx, @actidx output

		SELECT @akpname = ActionName 
			FROM dbo.ActionTmpl 
			WHERE ActionIdx = @actidx 
			AND OwnerJobID = @jobid
		IF (@@ROWCOUNT <> 1 OR @@ERROR <> 0)
		BEGIN
			ROLLBACK TRANSACTION CreateEventDetailAction
			COMMIT TRANSACTION CreateEventDetailAction
			exec master..nqp_sp_error @pidx
			RAISERROR('CreateEventDetailAction: failed to retrieve ActionName for ownerjobid %d actionidx %d', 18, -1, @jobid,@actidx) 
			RETURN -1
		END

		IF CHARINDEX('Undefined', @actionmsg) > 0  
			SET @actionstatus = 0x00010000
		ELSE IF CHARINDEX('Progress', @actionmsg) > 0
			SET @actionstatus = 0x00020000
		ELSE IF CHARINDEX ('Unscheduled', @actionmsg) > 0
			SET @actionstatus = 0x00040000
		ELSE 
			SET @actionstatus = 0x00080000

		SET @actionstatus = @actionstatus|@flag

		INSERT dbo.EventDetailAction (EventID,ActionIdx,AKPName,ActionMsg,Status,ActionStartTime) 
			VALUES (@eventid, @actidx, @akpname, @actionmsg, @actionstatus, @start_time)	
		IF (@@ERROR <> 0)	
		BEGIN
			ROLLBACK TRANSACTION CreateEventDetailAction
			COMMIT TRANSACTION CreateEventDetailAction
			exec master..nqp_sp_error @pidx
			RAISERROR('CreateEventDetailAction: failed to create an event detail action for eventid  %d', 18, -1, @eventid) 
			RETURN -1 
		END
		
		IF (@val = 1) 
		BEGIN  
			IF (@flag = 1)
				EXEC @rc = dbo.CreateActionHistory @jobid, @actidx, @eventid, 3
			ELSE
				EXEC @rc = dbo.CreateActionHistory @jobid, @actidx, @eventid, 1
			IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
				RAISERROR('CreateEventDetailAction: CreateActionHistory failed, eventid %d, jobid %d, actidx %d',18,-1,@eventid,@jobid, @actidx)
		END
		GOTO done
	END			
	SELECT @cnt = @cnt + 1
END
done:
COMMIT TRANSACTION CreateEventDetailAction
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


