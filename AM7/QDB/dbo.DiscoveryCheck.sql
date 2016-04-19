IF OBJECT_ID ( 'dbo.DiscoveryCheck', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[DiscoveryCheck]
GO


CREATE PROCEDURE [dbo].[DiscoveryCheck] 
		@jobid int, @viewname varchar(20), @version varchar(255), 
		@discoveryResult text, @isNewDiscovery int OUTPUT, @mobjid int = NULL
WITH ENCRYPTION
AS
IF (ISNULL(@jobid,-1) < 1) AND (ISNULL(@mobjid,-1) < 1)
BEGIN  
	RAISERROR('DiscoveryCheck: both JobID and MachineObjID is empty for ', 18, -1)
	RETURN -1
END
DECLARE @pidx int, @stime int, @rc int
DECLARE @error int, @count int, @rootmachineobjid int
DECLARE @newChecksum int, @oldChecksum int
DECLARE @servername varchar(255)
DECLARE @idoc int
DECLARE @tmp TABLE (
	id 			int NOT NULL IDENTITY(1,1),
	ObjectName 		varchar(255) NULL,
	ViewName 		varchar(255) NULL,
	ParentObjectName 	varchar(255) NULL
)

exec master..nqp_sp_try 'DiscoveryCheck', @pidx output, @stime output

SET @isNewDiscovery = 1

IF (DATALENGTH(@discoveryResult)= 0)
BEGIN
	RAISERROR('DiscoveryCheck: DiscoveryResult is empty for JobID = %d', 18, -1, @jobid)
	exec master..nqp_sp_error @pidx
	RETURN -1
END

EXEC sp_xml_preparedocument @idoc OUTPUT, @discoveryResult 
IF (@@ERROR<>0)
BEGIN
	RAISERROR('DiscoveryCheck: xml document preparation failed for JobID = %d', 18, -1, @jobid)
	GOTO quitCheckContinueDiscovery
END

INSERT @tmp (ObjectName, ViewName, ParentObjectName)
SELECT    * 
FROM       OPENXML (@idoc, '/APPMANAGER/OBJECT//',2)
WITH ( 	ObjectName varchar(128) '@INST_NAME' ,
	ViewName varchar(128) '../@VIEW_NAME',
	ParentObjectName varchar(128) '../@INST_NAME'
)
IF (@@ERROR<>0)
BEGIN
	RAISERROR('DiscoveryCheck: insertion of XML doc into @tmp table failed for JobID = %d', 18, -1, @jobid)
	GOTO quitCheckContinueDiscovery
END
EXEC sp_xml_removedocument @idoc  
IF (@@ERROR<>0)
BEGIN
	RAISERROR('DiscoveryCheck: removal of xml document failed for JobID = %d', 18, -1, @jobid)
	GOTO quitCheckContinueDiscovery
END
SELECT @servername = ObjectName
	FROM @tmp
	WHERE ViewName = @viewname
	AND ViewName IS NOT NULL
	AND ParentObjectName IS NULL
SELECT @error = @@ERROR, @count = @@ROWCOUNT
IF ((@error<>0) OR (@count <> 1) OR (@servername IS NULL))
BEGIN
	RAISERROR('DiscoveryCheck: removal of xml document failed for JobID = %d', 18, -1, @jobid)
	GOTO quitCheckContinueDiscovery
END

EXEC master..nqext_checksum @discoveryResult, @newChecksum output
IF (@@ERROR<>0)
BEGIN
	RAISERROR('DiscoveryCheck: checksum calculation failed; will continue with discovery for JobID = %d', 18, -1, @jobid)
	GOTO quitCheckContinueDiscovery
END
SET @rootmachineobjid = NULL
IF (ISNULL(@mobjid,-1) > 0)  
BEGIN
	SELECT @rootmachineobjid = ObjID
		FROM dbo.Object (NOLOCK)
		WHERE ObjID = @mobjid
		AND Status & 0x08000000 = 0
		AND TypeID IN (SELECT TypeID From dbo.fnListAllMachineType(0))
	IF (@@ERROR<>0) OR (@@ROWCOUNT<>1)
	BEGIN
		RAISERROR('DiscoveryCheck: Unable to retrive the rootmachineobjid from jobid %d', 18, -1, @jobid)
		GOTO quitCheckContinueDiscovery
	END
END
ELSE
BEGIN  
	SELECT @rootmachineobjid = O.ObjID 
		FROM dbo.Job J (NOLOCK) , dbo.Object O (NOLOCK)
		WHERE J.JobID = @jobid  
		AND J.MachineObjID = O.ObjID
		AND O.Status & 0x08000000 = 0
		AND O.TypeID IN (SELECT TypeID From dbo.fnListAllMachineType(0))
	IF (@@ERROR<>0) OR (@@ROWCOUNT<>1)
	BEGIN
		RAISERROR('DiscoveryCheck: Unable to retrive the rootmachineobjid from jobid %d', 18, -1, @jobid)
		GOTO quitCheckContinueDiscovery
	END
END
IF (@rootmachineobjid IS NULL)
BEGIN
	RAISERROR('DiscoveryCheck: RootMachineObjID is null; will continue with discovery for JobID = %d', 18, -1, @jobid)
	GOTO quitCheckContinueDiscovery
END

SELECT @oldChecksum = DiscoveryChecksum
	FROM dbo.DiscoveryChecksum (NOLOCK)
	WHERE ViewName = @viewname 
	AND Version = @version 
	AND RootMachineObjID = @rootmachineobjid
	AND ServerName = @servername
SELECT @error = @@ERROR, @count = @@ROWCOUNT
IF (@error<>0)
BEGIN
	RAISERROR('DiscoveryCheck: Failed to select the old checksum for JobID = %d', 18, -1, @jobid)
	GOTO quitCheckContinueDiscovery
END
IF (@count = 1)
BEGIN
	IF NOT EXISTS (SELECT 1 FROM dbo.DiscoveryChecksum WHERE ViewName = @viewname AND RootMachineObjID = @rootmachineobjid AND Version <> @version)
	BEGIN  
		IF (@newChecksum = @oldChecksum)  
		BEGIN
			
			IF(EXISTS(SELECT 1 FROM dbo.Views WHERE Name = @viewname))
			BEGIN
	 			SET @isNewDiscovery = 0
			END

			UPDATE dbo.DiscoveryChecksum
				SET TotalCount = TotalCount + 1
				WHERE ViewName = @viewname 
				AND Version = @version 
				AND RootMachineObjID = @rootmachineobjid
				AND ServerName = @servername
			IF (@@ERROR<>0)
			BEGIN
				RAISERROR('DiscoveryCheck: Failed to update the total count for JobID = %d', 18, -1, @jobid)
			END
			exec master..nqp_sp_done @pidx, @stime
			RETURN 0  
		END
	END
	
END

BEGIN TRANSACTION NewDiscovery
SAVE TRANSACTION NewDiscovery

DELETE dbo.DiscoveryChecksum 
	WHERE ViewName = @viewname 
	AND RootMachineObjID = @rootmachineobjid
	AND ServerName = @servername
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION NewDiscovery
	COMMIT TRANSACTION NewDiscovery
	RAISERROR('DiscoveryCheck: Failed to delete old discovery Checksum value for JobID = %d', 18, -1, @jobid)
	GOTO quitCheckContinueDiscovery
END

INSERT dbo.DiscoveryChecksum (ViewName, Version, DiscoveryChecksum, RootMachineObjID, ServerName)
	VALUES (@viewname, @version, @newChecksum, @rootmachineobjid, @servername)
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION NewDiscovery
	COMMIT TRANSACTION NewDiscovery
	RAISERROR('DiscoveryCheck: Failed to insert new discovery Checksum value for JobID = %d', 18, -1, @jobid)
	GOTO quitCheckContinueDiscovery
END

COMMIT TRANSACTION NewDiscovery

quitCheckContinueDiscovery:
SET @isNewDiscovery = 1
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


