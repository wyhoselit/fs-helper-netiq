USE [QDB]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER OFF
GO

/****** 
	Object:  UserDefinedFunction [dbo].[fnGetParentObjFromName]    
	Script Date: 02/17/2013 
******/
IF Object_ID('fnGetParentObjFromName') IS NOT NULL
    DROP FUNCTION fnGetParentObjFromName
GO  

CREATE function [dbo].[fnGetParentObjFromName] (@name nvarchar(128))
RETURNS nvarchar(128)
BEGIN
	DECLARE @ParentObj nvarchar(128)

	SELECT @ParentObj = dbo.fnGetNameFromObjID(ParentObjID) 
					FROM ViewHierarchy
						Where ViewID = 0
							and ObjID = (select top 1 ObjID FROM Object WHERE Name = @name and Status & 0x08000000 = 0)
	RETURN (@ParentObj)
END

GO


/****** 
	Object:  View [dbo].[vNewAlert]    
	Script Date: 02/17/2013
******/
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


/****** 
	Object:  View [dbo].[vUpdateAlert]    
	Script Date: 02/17/2013
******/
IF Object_ID('vUpdateAlert') IS NOT NULL
    DROP View vUpdateAlert
GO

CREATE view [dbo].[vUpdateAlert]
as

SELECT 
	ParentEventID as EventID,
	EventID as ChildID,
	LastOccurrenceTime,
	Status,
	CASE Status&0x800000FF WHEN 0 THEN 'Open' WHEN 1 THEN 'Acknowledged' ELSE 'Closed' END StatusName
 FROM (
  SELECT
    ROW_NUMBER() OVER (PARTITION BY parentEventID  ORDER BY EventID DESC) AS rownum,
    ParentEventID,
    EventID,
    dbo.fnSQLDateTime(LastOccurTime - ISNULL(C.activebias, 0) ) as LastOccurrenceTime,
    A.Status
  FROM Event A
  LEFT JOIN dbo.vtimezone C
		ON A.MachineObjID = C.objid
  Where ParentEventID is not null
) AS vEvent
WHERE rownum = 1

GO
