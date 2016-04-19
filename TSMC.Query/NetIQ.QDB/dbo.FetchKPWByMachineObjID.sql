IF OBJECT_ID ( 'dbo.FetchKPWByMachineObjID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchKPWByMachineObjID]
GO


CREATE PROCEDURE [dbo].[FetchKPWByMachineObjID]
	@machineobjid int
WITH ENCRYPTION
AS
SELECT Label, SubLabel, Val1, Val2, Val3
  FROM dbo.KPW
  WHERE MachineObjID=@machineobjid


GO


