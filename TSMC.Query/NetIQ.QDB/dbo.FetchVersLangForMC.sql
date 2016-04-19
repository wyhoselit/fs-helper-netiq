IF OBJECT_ID ( 'dbo.FetchVersLangForMC', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchVersLangForMC]
GO


CREATE PROCEDURE [dbo].[FetchVersLangForMC]
	@machineobjid int,
	@versid int output,
	@agentbuild varchar(255) = '' output
WITH ENCRYPTION
AS
SET @agentbuild = ''
SELECT @versid = ISNULL(VersID,-1) FROM dbo.MCVersLang (NOLOCK) WHERE MCMachineObjID = @machineobjid
IF (@@ERROR<>0)
BEGIN
	RAISERROR('FetchVersLangForMC: Error in retrieving VersID for MCMachineObjID = %d.', 18, -1, @machineobjid)
	RETURN -1
END
IF (@versid <> -1)
BEGIN
	SET @agentbuild = dbo.GetAgentVersionByMachineObjID(@machineobjid)
	IF (@@ERROR<>0)
	BEGIN
		RAISERROR('FetchVersLangForMC: Failed to fetch the AgentVersion for MachineObjID = %d.', 18, -1, @machineobjid)
		RETURN -1
	END
END

RETURN 0


GO


