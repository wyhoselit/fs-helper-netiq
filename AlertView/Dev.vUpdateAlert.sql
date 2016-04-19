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

