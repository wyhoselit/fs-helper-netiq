IF OBJECT_ID ( 'dbo.PortalMasterEventSummary', 'V' ) IS NOT NULL
DROP VIEW [dbo].[PortalMasterEventSummary]
GO


CREATE View [dbo].[PortalMasterEventSummary]
WITH ENCRYPTION
AS 
	SELECT VSO.SrvObjID AS RootSrvObjID, VSO.MachObjID AS MachineObjID,
	SUM(case E.Status when 0 then 1 else 0 end) AS TotOpenEvent, 
	SUM(case E.Status when 1 then 1 else 0 end) AS TotAckedEvent, 
	SUM(case E.Status when 2 then 1 else 0 end) AS TotClosedEvent,
	COUNT(E.Status) AS TotTot
	  FROM dbo.Event E RIGHT JOIN dbo.ViewServerObject VSO
	  ON VSO.SrvObjID = E.RootSrvObjID AND E.ParentEventID IS NOT NULL
	   WHERE VSO.Status & 0x08000000 = 0 
	   AND VSO.ViewID = 0
	   AND VSO.MachObjID IS NOT NULL
	   GROUP BY  VSO.MachObjID , VSO.SrvObjID


GO


