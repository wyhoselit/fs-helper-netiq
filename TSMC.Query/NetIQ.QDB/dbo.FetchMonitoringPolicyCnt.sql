IF OBJECT_ID ( 'dbo.FetchMonitoringPolicyCnt', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchMonitoringPolicyCnt]
GO


CREATE PROCEDURE [dbo].[FetchMonitoringPolicyCnt]
	@objid int
WITH ENCRYPTION
AS
DECLARE @counter int

IF (@objid = -1)
BEGIN
	SELECT @counter = COUNT(*) FROM dbo.MonitoringPolicy 
	RETURN @counter
END

SELECT @counter = COUNT(*) FROM dbo.MonitoringPolicy WHERE ObjID = @objid
RETURN @counter


GO


