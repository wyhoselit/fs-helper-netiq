USE [QDB]
GO

/****** 
	Object:  View [dbo].[vNewAlert]    
	Script Date: 02/17/2013
******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER OFF
GO


IF Object_ID('vNewAlert') IS NOT NULL
    DROP View vNewAlert
GO
    



CREATE view [dbo].[vNewAlert]
as
SELECT A.EventID,
	GroupName = dbo.fnGetParentObjFromName(A.MachineName),
	A.MachineName, 
	dbo.fnSQLDateTime(B.FirstOccurTime - ISNULL(C.activebias, 0) ) as FirstOccurrenceTime, 
	dbo.fnSQLDateTime(A.LastOccurTime - ISNULL(C.activebias, 0) ) as LastOccurrenceTime, 
	A.EventMsg as EventMessage,
	A.KPName as KSName, 
	A.Severity,
	dbo.fnGetSeverity (A.Severity) as SeverityName,
	A.Status, 
	CASE A.Status&0x800000FF WHEN 0 THEN 'Open' WHEN 1 THEN 'Acknowledged' ELSE 'Closed' END StatusName
FROM dbo.Event A 
	JOIN dbo.EventDetail B
		ON A.EventID = B.EventID
	LEFT JOIN dbo.vtimezone C
		ON A.MachineObjID = C.objid
WHERE A.Status&0x80000000 = 0
AND A.ParentEventID IS NULL

GO


