IF OBJECT_ID ( 'dbo.CreateUpdateUmbrellaKS', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateUpdateUmbrellaKS]
GO


CREATE PROCEDURE [dbo].[CreateUpdateUmbrellaKS]
	@name varchar(255),
	@comment VARCHAR(255),
	@status INTEGER,
     	@platform int, 
	@iconid int,
	@virtualksid INTEGER OUTPUT
WITH ENCRYPTION
AS

DECLARE @mt int, @now int, @versid int, @langid int
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'CreateUpdateUmbrellaKS', @pidx output, @stime output

EXEC master..nq_now @now out
EXEC master..nq_time @mt out
SELECT @versid = 0, @langid = 0, @virtualksid = NULL

CREATE TABLE #tmp1 (VersID int, LangID int)
IF (@@ERROR<>0)
BEGIN
	RAISERROR('CreateUpdateUmbrellaKS: failed to create #tmp1, name=%s',18,-1,@name)
	exec master..nqp_sp_error @pidx
	RETURN -1
END

BEGIN TRANSACTION CreateUpdateUmbrellaKS
SAVE TRANSACTION CreateUpdateUmbrellaKS


SELECT @virtualksid = VirtualKSID FROM dbo.VirtualKS WHERE Name = @name
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION CreateUpdateUmbrellaKS
	COMMIT TRANSACTION CreateUpdateUmbrellaKS
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateUpdateUmbrellaKS: failed to select VirtualKS, name=%s',18,-1,@name)
	RETURN -1
END

IF (@virtualksid IS NULL)
BEGIN

	INSERT	dbo.VirtualKS(Status, Platform, CreateTime, CreateUserID, Name, Comment, IconID, ModificationTime, VersID, LangID)
		VALUES	(@status, @platform, @now, SUSER_SID(), @name, @comment, @iconid, @mt, 0, 0)
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION CreateUpdateUmbrellaKS
		COMMIT TRANSACTION CreateUpdateUmbrellaKS
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateUpdateUmbrellaKS: failed to create UmbrellaKS for the Umbrella %s',18,-1,@name)
		RETURN -1
	END
	SELECT @virtualksid = @@IDENTITY
END
ELSE  
BEGIN

	UPDATE 	dbo.VirtualKS 
	SET ModificationTime = @mt, Comment= @comment, 
	Platform = Case Platform WHEN 0xFFFFFFFF THEN (Platform & @platform) ELSE (Platform | @platform) END 
	WHERE Name = @name
		SELECT 	@virtualksid = VirtualKSID FROM dbo.VirtualKS WHERE Name = @name
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION CreateUpdateUmbrellaKS
		COMMIT TRANSACTION CreateUpdateUmbrellaKS
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateUpdateUmbrellaKS: failed to update VirtualKS, name=%s',18,-1,@name)
		RETURN -1
	END
END

UPDATE dbo.KS
	SET VirtualKSID = @virtualksid,
		ModificationTime = @mt
	WHERE Name = @name
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION CreateUpdateUmbrellaKS
	COMMIT TRANSACTION CreateUpdateUmbrellaKS
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateUpdateUmbrellaKS: failed to update KS, name=%s',18,-1,@name)
	RETURN -1
END

IF (@status & 0x400) = 0x400
BEGIN
	DECLARE @parentVKSID 	INT
	SELECT @parentVKSID = SUBSTRING(@name, 0, CHARINDEX(':', @name))
	UPDATE dbo.VirtualKS SET ParentVKSID = @parentVKSID WHERE VirtualKSID = @virtualksid
	IF (@@ERROR<>0)
	BEGIN
		ROLLBACK TRANSACTION CreateUpdateUmbrellaKS
		COMMIT TRANSACTION CreateUpdateUmbrellaKS
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateKS: Failed to set the parent virtual KS ID for KSName=%s',18,-1,@name)
		RETURN -1
	END
END

COMMIT TRANSACTION CreateUpdateUmbrellaKS
exec master..nqp_sp_done @pidx, @stime
RETURN 0 


GO


