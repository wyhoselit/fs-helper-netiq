IF OBJECT_ID ( 'dbo.GetAgentVersionByMachineObjID', 'FN' ) IS NOT NULL
DROP FUNCTION [dbo].[GetAgentVersionByMachineObjID]
GO


CREATE FUNCTION [dbo].[GetAgentVersionByMachineObjID] (@machineobjid int)
RETURNS VARCHAR(255)
WITH ENCRYPTION
AS
BEGIN
	DECLARE @agentversion varchar(255)
	SET @agentversion = ''
	SELECT @agentversion = ISNULL(MAX(Version),'')
		FROM dbo.Version A (NOLOCK), dbo.Object B (NOLOCK)
		WHERE A.MachineName = B.Name
		AND B.ObjID = @machineobjid
		AND A.Component = 'AppManagerAgent'
	RETURN (@agentversion)
END


GO


