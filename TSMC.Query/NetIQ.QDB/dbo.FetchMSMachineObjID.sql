IF OBJECT_ID ( 'dbo.FetchMSMachineObjID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchMSMachineObjID]
GO

CREATE PROCEDURE [dbo].[FetchMSMachineObjID]
	@machinename varchar(128 ),
	@machineobjid int output
WITH ENCRYPTION
AS
DECLARE @seed int
SELECT @machinename=UPPER(@machinename)
SELECT @machineobjid = ObjID
  FROM dbo.Object (NOLOCK)
  WHERE Name = @machinename 
   AND TypeID in (SELECT TypeID from dbo.fnListAllMachineType(0) )
	
   AND Status & 0x08000000 <> 0x08000000
IF (@@ROWCOUNT <> 1)
BEGIN
	SET @seed = 1
	SET @machineobjid = 0
	WHILE(@seed > 0)
	BEGIN
		SELECT TOP 1 @machineobjid =[Agent_Id] FROM [dbo].[Agent_IPAddress] WHERE [Agent_IP] = @machinename AND [Agent_Id] > @machineobjid ORDER BY [Agent_Id] ASC
		SELECT @seed = @@ROWCOUNT
		
		IF EXISTS(SELECT 1 FROM dbo.MSStatus WHERE MachineObjID = @machineobjid)
		BEGIN
			
			RETURN 0
		END
		IF(@seed = 0)
		BEGIN
			SET @machineobjid = 0
  			RAISERROR('FetchMachineObjID: Not exists objid of machine %s',18, -1, @machinename)
  			RETURN -1
		END 
	END
	
END
RETURN 0


GO


