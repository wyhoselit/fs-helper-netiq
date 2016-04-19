IF OBJECT_ID ( 'dbo.PropagateKS', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[PropagateKS]
GO


CREATE PROCEDURE [dbo].[PropagateKS]
	@vksid int,	
	@datasource int, 
	@parameter int, 
	@schedule int,
	@advanced int,
	@action int,
	@script int,
	@versid int = NULL,	
	@jobtype int = NULL, 
			
	@ksbagid int = 0
WITH ENCRYPTION
AS






SET NOCOUNT ON

DECLARE @dummy int
SELECT @dummy = 1 FROM dbo.ActionTmpl(TABLOCKX)
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('PropagateKS: failed dbo.ActionTmpl(TABLOCKX)', 18, -1)
	RETURN -1
END
SELECT @dummy = 1 FROM dbo.ActionBaseScript(TABLOCKX)
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('PropagateKS: failed dbo.ActionBaseScript(TABLOCKX)', 18, -1)
	RETURN -1
END
SELECT @dummy = 1 FROM dbo.ActionParentProperty(TABLOCKX)
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('PropagateKS: failed dbo.ActionParentProperty(TABLOCKX)', 18, -1)
	RETURN -1
END
SELECT @dummy = 1 FROM dbo.Props(TABLOCKX)
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('PropagateKS: failed dbo.Props(TABLOCKX)', 18, -1)
	RETURN -1
END
SELECT @dummy = 1 FROM dbo.TextPt(TABLOCKX)
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('PropagateKS: failed dbo.TextPt(TABLOCKX)', 18, -1)
	RETURN -1
END

IF @versid = 0
	SET @versid = NULL
IF @jobtype = 0
	SET @jobtype = NULL

DECLARE @mt int
DECLARE @stime int, @pidx int
DECLARE @rc int
exec master..nqp_sp_try 'PropagateKS', @pidx output, @stime output
EXEC master..nq_time @mt output

BEGIN TRANSACTION PropagateKS
SAVE TRANSACTION PropagateKS

IF (@versid IS NULL)
BEGIN  
	DECLARE vers_cursor CURSOR LOCAL FOR
		SELECT DISTINCT VersID FROM dbo.KS WHERE VirtualKSID = @vksid
	OPEN vers_cursor 
	IF (@@ERROR<>0)
	BEGIN
		DEALLOCATE vers_cursor
		ROLLBACK TRANSACTION PropagateKS
		COMMIT TRANSACTION PropagateKS
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKS: failed to select KS', 18, -1)
		RETURN -1
	END
	FETCH NEXT FROM vers_cursor INTO @versid
	WHILE (@@FETCH_STATUS = 0)
	BEGIN
		EXEC @rc = dbo.PropagateKS @vksid, 
			@datasource, @parameter, @schedule, @advanced, @action, @script, 
			@versid , @jobtype, @ksbagid
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
		BEGIN
			DEALLOCATE vers_cursor
			ROLLBACK TRANSACTION PropagateKS
			COMMIT TRANSACTION PropagateKS
			exec master..nqp_sp_error @pidx
			RAISERROR('PropagateKS: failed to execute recurse from vers_cursor, VersID = %d', 18, -1, @versid)
			RETURN -1
		END
		FETCH NEXT FROM vers_cursor INTO @versid
	END
	DEALLOCATE vers_cursor
	COMMIT TRANSACTION PropagateKS
	exec master..nqp_sp_done @pidx, @stime
	RETURN 0	
END


DECLARE @isAction int 
SELECT @isAction = (CASE WHEN Status & 0x00000008 = 0x00000008 THEN 1 ELSE 0 END)
	FROM dbo.VirtualKS 
	WHERE VirtualKSID = @vksid
IF (@isAction = 1)
BEGIN
	EXEC @rc = dbo.PropagateKSToAction @vksid, 
		@parameter, @script, 
		@versid 
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION PropagateKS
		COMMIT TRANSACTION PropagateKS
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKS: failed to execute PropagateKSToAction', 18, -1)
		RETURN -1
	END
END
IF (@isAction <> 1) AND (@ksbagid = 0)
BEGIN
 
	EXEC @rc = dbo.PropagateKSToJob @vksid, 
		@datasource, @parameter, @schedule, @advanced, @action, @script, 
		@versid , @jobtype
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION PropagateKS
		COMMIT TRANSACTION PropagateKS
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKS: failed to execute PropagateKSToJob', 18, -1)
		RETURN -1
	END
END
IF (@isAction <> 1) AND (@ksbagid <> 0)
BEGIN
	EXEC @rc = dbo.PropagateKSToMemberKS @vksid, 
		@datasource, @parameter, @schedule, @advanced, @action, @script, 
		@versid , @ksbagid
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION PropagateKS
		COMMIT TRANSACTION PropagateKS
		exec master..nqp_sp_error @pidx
		RAISERROR('PropagateKS: failed to execute PropagateKSToKS', 18, -1)
		RETURN -1
	END
END
COMMIT TRANSACTION PropagateKS
exec master..nqp_sp_done @pidx, @stime
RETURN 0	


GO


