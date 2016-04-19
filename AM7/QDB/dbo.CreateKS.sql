IF OBJECT_ID ( 'dbo.CreateKS', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateKS]
GO


CREATE PROCEDURE [dbo].[CreateKS]
	@name varchar (256), 
	@versid int,
	@status int, 
	@platform int,      
	@comment varchar(255),
	@iconid int,
	@sourceid int,
	@buildid varchar(20),
	@logcomment varchar(255),
	@description varchar(255),
	@help varchar(255),
	@delim varchar(10) =':',	
	@pathdelim varchar(10),
	@ksdatasourcexml text,
	@ksparameterxml text,
	@ksschedulexml text,
	@ksactionxml text,
	@ksadvancedxml text,
	@umbrellaksid int OUT,
	@ksdatasourcexmlpt int = -1,
	@ksparameterxmlpt int = -1,
	@ksschedulexmlpt int = -1,
	@ksactionxmlpt int = -1,
	@ksadvancedxmlpt int = -1
WITH ENCRYPTION
AS

DECLARE @versidtemp int, @langidtemp int, @ksid int
DECLARE @mt int, @now int, @rc int, @stime int, @pidx int, @operation varchar(40)

exec master..nqp_sp_try 'CreateKS', @pidx output, @stime output

CREATE TABLE #tmp1 (VersID int, LangID int)
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateKS: failed to create #tmp1',18,-1)
	RETURN -1
END

EXEC master..nq_time @mt out
EXEC master..nq_now @now out

EXEC @rc = dbo.ifadmin 'currentuser'
IF (@@ERROR<>0 OR @rc = -1 OR @rc IS NULL)  
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateKS: failed dbo.ifadmin currentuser',18,-1)
	RETURN -1
END
IF (@rc=0 AND @status&1=1)
BEGIN
	DECLARE @username varchar(255)
	SELECT @username = USER_NAME()
	
	
END

IF EXISTS (SELECT * FROM dbo.KS WHERE Name = @name and VersID = @versid)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateKS: there already exists a KS with the name %s and versid %d', 18, -1, @name, @versid)
	RETURN -1
END
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateKS: failed in IF EXISTS (SELECT * FROM dbo.VirtualKS WHERE Name = @name and VersID = @versid)',
		18, -1)
	RETURN -1
END

IF EXISTS (SELECT * FROM dbo.VirtualKS WHERE Name = @name AND Status & 0x200 = 0x200)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateKS: there already exists a KSG with the name %s', 18, -1, @name)
	RETURN -1
END
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateKS: failed in IF EXISTS (SELECT * FROM dbo.KS WHERE Name = @name and VersID = @versid)',
		18, -1)
	RETURN -1
END

IF (@platform IS NULL OR @platform = 0)
	SELECT @platform  =  0xFFFFFFFF  

BEGIN TRANSACTION CreateKS
SAVE TRANSACTION CreateKS

IF (@ksdatasourcexmlpt = -1)
BEGIN
	EXEC @rc = dbo.CreateTextPt @ksdatasourcexml, @ksdatasourcexmlpt OUT
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION CreateKS
		COMMIT TRANSACTION CreateKS
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateKS: failed to CreateTextPt for ksdata, name=%s, versid=%d',18,-1,@name,@versid)
		RETURN -1
	END
END

IF (@ksparameterxmlpt = -1) 
BEGIN
	EXEC @rc = dbo.CreateTextPt @ksparameterxml, @ksparameterxmlpt OUT
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION CreateKS
		COMMIT TRANSACTION CreateKS
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateKS: failed to CreateTextPt for ksparameter, name=%s, versid=%d',18,-1,@name,@versid)
		RETURN -1
	END
END

IF (@ksschedulexmlpt = -1) 
BEGIN
	EXEC @rc = dbo.CreateTextPt @ksschedulexml, @ksschedulexmlpt OUT
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION CreateKS
		COMMIT TRANSACTION CreateKS
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateKS: failed to CreateTextPt for ksschedule, name=%s, versid=%d',18,-1,@name,@versid)
		RETURN -1
	END
END

IF (@ksactionxmlpt = -1) 
BEGIN
	EXEC @rc = dbo.CreateTextPt @ksactionxml, @ksactionxmlpt OUT
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION CreateKS
		COMMIT TRANSACTION CreateKS
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateKS: failed to CreateTextPt for ksaction, name=%s, versid=%d',18,-1,@name,@versid)
		RETURN -1
	END
END

IF (@ksadvancedxmlpt = -1) 
BEGIN
	EXEC @rc = dbo.CreateTextPt @ksadvancedxml, @ksadvancedxmlpt OUT
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION CreateKS
		COMMIT TRANSACTION CreateKS
		exec master..nqp_sp_error @pidx
		RAISERROR('CreateKS: failed to CreateTextPt for ksadvanced, name=%s, versid=%d',18,-1,@name,@versid)
		RETURN -1
	END
END

SELECT @umbrellaksid = NULL


IF(@name NOT LIKE '[a-z,A-Z,0-9]_%')
BEGIN
	ROLLBACK TRANSACTION CreateKS
	COMMIT TRANSACTION CreateKS
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateKS: The KSName = %s should preceeds under specific Category, failed with error code %d',18,-1,@name,@@ERROR)
	RETURN -1
END


INSERT 	dbo.KS(Name, Status, Platform, CreateTime, CreateUserID, Comment, ModificationTime, 
	SourceID, BuildID, VersID, LangID, VirtualKSID, Description, Help, Delimiter, PathDelimiter,
	KSDataSourceXMLPt, KSParameterXMLPt, KSScheduleXMLPt, KSActionXMLPt, KSAdvancedXMLPt)
	VALUES	(@name, @status, @platform, @now, SUSER_SID(), @comment, @mt, 
	@sourceid, @buildid, @versid, 0, @umbrellaksid, @description, @help, @delim, @pathdelim,
	@ksdatasourcexmlpt, @ksparameterxmlpt, @ksschedulexmlpt, @ksactionxmlpt, @ksadvancedxmlpt)
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION CreateKS
	COMMIT TRANSACTION CreateKS
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateKS: insertion into KS table of KSName=%s, failed with error code %d',18,-1,@name,@@ERROR)
	RETURN -1
END
SELECT @ksid = @@IDENTITY


IF EXISTS(SELECT KSID FROM KSHistory WHERE Name = @name AND VersID = @versid)
	SELECT @operation = 'Check-in'
ELSE 
	SELECT @operation = 'Create' 

INSERT	dbo.KSHistory(KSID, Name, Operation, UserID, LogTime, VersID, BuildID, SourceID, LogComment, ModificationTime)
	VALUES  (@ksid, @name, @operation, SUSER_SID(), @now, @versid, @buildid, @sourceid, ISNULL(@logcomment,''), @mt)
IF (@@ERROR <> 0)
BEGIN
	ROLLBACK TRANSACTION CreateKS
	COMMIT TRANSACTION CreateKS
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateKS: failed to insert KSHistory, name=%s, versid=%d',18,-1,@name,@versid)
	RETURN -1
END




SELECT @status = @status | 0x100

EXEC @rc = dbo.CreateUpdateUmbrellaKS @name, @description, @status, @platform, @iconid, @umbrellaksid out
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	ROLLBACK TRANSACTION CreateKS
	COMMIT TRANSACTION CreateKS
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateKS: Creation of Umbrella KSName=%s',18,-1,@name)
	RETURN -1
END

COMMIT TRANSACTION CreateKS
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


