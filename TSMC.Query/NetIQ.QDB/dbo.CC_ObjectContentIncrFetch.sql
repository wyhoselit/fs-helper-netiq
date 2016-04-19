IF OBJECT_ID ( 'dbo.CC_ObjectContentIncrFetch', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_ObjectContentIncrFetch]
GO

CREATE PROCEDURE dbo.CC_ObjectContentIncrFetch
@lastretrievaltime int,
@MaxTypeID int
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @isAdmin int
SET @isAdmin = 0
EXEC @isAdmin = dbo.ifadmin
IF (@isAdmin <> 1)
BEGIN
	RAISERROR('CC_ObjectContentIncrFetch: You need to be an admin.',18,-1)
	RETURN -1
END

DECLARE @mt int, @stime int, @pidx int
EXEC master..nq_time @mt output
exec master..nqp_sp_try 'CC_ObjectContentIncrFetch', @pidx output, @stime output






CREATE TABLE #tempOTHasHdr
(
   [TypeID] 		int,
   [DisplayTypeID]	int,
   PRIMARY KEY([TypeID])
)




CREATE TABLE #tempObjectTypeHdr
(
   [TypeID]	int,
   [Idx]	int,
   [Header]	NVARCHAR(20),

   PRIMARY KEY (TypeID,Idx)	
)












INSERT INTO #tempOTHasHdr(TypeID,DisplayTypeID)
   SELECT OT.TypeID, OT.TypeID as DisplayTypeID FROM ObjectType OT (NOLOCK) 
   JOIN Object O (NOLOCK) on O.TypeID = OT.TypeID AND O.String1 is not null and OT.Header1 is not null
   Where (O.DiscoveryTime > @lastretrievaltime) And (O.Status & 0x08000000)=0
   GROUP BY OT.TypeID, OT.TypeID



INSERT INTO #tempOTHasHdr(TypeID,DisplayTypeID)
   SELECT OT.TypeID, OT2.TypeID as DisplayTypeID
   FROM Object 		O   (NOLOCK)
   JOIN ViewHierarchy 	VH  (NOLOCK) ON VH.ObjID=O.ObjID and ViewID=0
   JOIN ObjectType 	OT  (NOLOCK) ON OT.TypeID=O.TypeID AND OT.Header1 is null
   JOIN Object 		O2  (NOLOCK) ON O2.ObjID=VH.ParentObjID
   JOIN ObjectType 	OT2 (NOLOCK) ON OT2.TypeID = O2.TypeID    
   WHERE (O.String1 is not NULL) 
     And (O.DiscoveryTime > @lastretrievaltime)And (O.Status & 0x08000000)=0
   GROUP BY OT.TypeID, OT2.TypeID
   Order by OT.TypeID


INSERT INTO #tempOTHasHdr(TypeID,DisplayTypeID)
    SELECT OT.TypeID, OT.TypeID as DisplayTypeID
    FROM ObjectType OT (NOLOCK)
    WHERE OT.TypeID not in (SELECT TypeID FROM #tempOTHasHdr)
    AND  Header1 is not null
    AND OT.TypeID > @MaxTypeID




insert into #tempObjectTypeHdr([TypeID],Idx,[Header])
   SELECT H.[TypeID], 1, OT.[Header1] FROM #tempOTHasHdr H
   JOIN ObjectType OT (NOLOCK) ON  OT.TypeID = H.DisplayTypeID
   WHERE Header1 is not NULL

insert into #tempObjectTypeHdr([TypeID],Idx,[Header])
   SELECT H.[TypeID], 2, OT.[Header2] FROM #tempOTHasHdr H
   JOIN ObjectType OT (NOLOCK) ON  OT.TypeID = H.DisplayTypeID
   WHERE Header2 is not NULL

insert into #tempObjectTypeHdr([TypeID],Idx,[Header])
   SELECT H.[TypeID], 3, OT.[Header3] FROM #tempOTHasHdr H
   JOIN ObjectType OT (NOLOCK) ON  OT.TypeID = H.DisplayTypeID
   WHERE Header3 is not NULL

insert into #tempObjectTypeHdr([TypeID],Idx,[Header])
   SELECT H.[TypeID], 4, OT.[Header4] FROM #tempOTHasHdr H
   JOIN ObjectType OT (NOLOCK) ON  OT.TypeID = H.DisplayTypeID
   WHERE Header4 is not NULL

insert into #tempObjectTypeHdr([TypeID],Idx,[Header])
   SELECT H.[TypeID], 5, OT.[Header5] FROM #tempOTHasHdr H
   JOIN ObjectType OT (NOLOCK) ON  OT.TypeID = H.DisplayTypeID
   WHERE Header5 is not NULL

insert into #tempObjectTypeHdr([TypeID],Idx,[Header])
   SELECT H.[TypeID], 6, OT.[Header6] FROM #tempOTHasHdr H
   JOIN ObjectType OT (NOLOCK) ON  OT.TypeID = H.DisplayTypeID
   WHERE Header6 is not NULL

insert into #tempObjectTypeHdr([TypeID],Idx,[Header])
   SELECT H.[TypeID], 7, OT.[Header7] FROM #tempOTHasHdr H
   JOIN ObjectType OT (NOLOCK) ON  OT.TypeID = H.DisplayTypeID
   WHERE Header7 is not NULL

insert into #tempObjectTypeHdr([TypeID],Idx,[Header])
   SELECT H.[TypeID], 8, OT.[Header8] FROM #tempOTHasHdr H
   JOIN ObjectType OT (NOLOCK) ON  OT.TypeID = H.DisplayTypeID
   WHERE Header8 is not NULL






CREATE TABLE #tempObjStr
( 
   TypeID	int,
   [String1]	NVARCHAR(512) NULL,
   [String2]	NVARCHAR(512) NULL,
   [String3]	NVARCHAR(512) NULL,
   [String4]	NVARCHAR(512) NULL,
   [String5]	NVARCHAR(512) NULL,
   [String6]	NVARCHAR(512) NULL,
   [String7]	NVARCHAR(512) NULL,
   [String8]	NVARCHAR(512) NULL,

   
   [ComputedCheckSum] as 
	BINARY_CHECKSUM(TypeID,String1,String2,String3,String4,String5,String6,String7,String8) 
)



CREATE TABLE #dt
(
   [TypeID]	int,
   [Idx]	int,
   [String]	NVARCHAR(512)
 )


CREATE INDEX dtIdx on #dt([TypeID],[Idx])





INSERT INTO #tempObjStr( TypeID, 
			 String1, String2, String3, String4,
			 String5, String6, String7, String8 )
 SELECT   O.TypeID,
	  O.String1, O.String2, O.String3, O.String4, 
 	  O.String5, O.String6, O.String7, O.String8  
 FROM Object O (NOLOCK)
 WHERE (O.String1 is not null) And (O.DiscoveryTime > @lastretrievaltime)And (O.Status & 0x08000000)=0
 GROUP BY O.TypeID,
	  O.String1, O.String2, O.String3, O.String4, 
 	  O.String5, O.String6, O.String7, O.String8 
   


INSERT INTO #dt([TypeID],Idx,[String])
  SELECT [TypeID], 1, String1 FROM #tempObjStr
  WHERE String1 is not null
  Group by [TypeID],String1

INSERT INTO #dt([TypeID],Idx,[String])
  SELECT [TypeID], 2, String2 FROM #tempObjStr
  WHERE String2 is not null
  Group by [TypeID],String2

INSERT INTO #dt([TypeID],Idx,[String])
  SELECT [TypeID], 3, String3 FROM #tempObjStr
  WHERE String3 is not null
  Group by [TypeID],String3

INSERT INTO #dt([TypeID],Idx,[String])
  SELECT [TypeID], 4, String4 FROM #tempObjStr
  WHERE String4 is not null
  Group by [TypeID],String4

INSERT INTO #dt([TypeID],Idx,[String])
  SELECT [TypeID], 5, String5 FROM #tempObjStr
  WHERE String5 is not null
  Group by [TypeID],String5

INSERT INTO #dt([TypeID],Idx,[String])
  SELECT [TypeID], 6, String6 FROM #tempObjStr
  WHERE String6 is not null
  Group by [TypeID],String6

INSERT INTO #dt([TypeID],Idx,[String])
  SELECT [TypeID], 7, String7 FROM #tempObjStr
  WHERE String7 is not null
  Group by [TypeID],String7

INSERT INTO #dt([TypeID],Idx,[String])
  SELECT [TypeID], 8, String8 FROM #tempObjStr
  WHERE String8 is not null
  Group by [TypeID],String8


CREATE TABLE #allTypes
(
   TypeID		int,		
   Idx			int	      NULL,	
   [Header]		NVARCHAR(20)  NULL,
   [String]		NVARCHAR(512) NULL
)


INSERT INTO #allTypes(TypeID,Idx,[Header],[String])

  SELECT  dt.[TypeID],
          dt.Idx,
             [Header], 
	     [String]
  FROM #dt dt
  JOIN #tempObjStr    tOS         ON tOS.[TypeID] = dt.[TypeID]
  JOIN #tempObjectTypeHdr tOT     ON tOT.TypeID = tOS.TypeID and dt.Idx = tOT.Idx
  GROUP BY dt.TypeID, dt.Idx, [Header], [String]


INSERT INTO #allTypes(TypeID,Idx,[Header])
       SELECT   tOTHH.TypeID,
                      Idx,
                      [Header]
	FROM #tempOTHasHdr tOTHH
	JOIN  #tempObjectTypeHdr tOTH 	   ON tOTH.TypeID = tOTHH.DisplayTypeID
        WHERE tOTHH.TypeID not in (SELECT r.TypeID FROM #allTypes r GROUP BY r.TypeID)


INSERT INTO #allTypes(TypeID)
       SELECT OT.TypeID
       FROM ObjectType  OT  (NOLOCK)
       WHERE OT.TypeID not in (SELECT r.TypeID FROM #allTypes r GROUP BY r.TypeID)
		And (OT.TypeID > @MaxTypeID)


SELECT DISTINCT C.[Name] as ComponentName, OT.[Name] as TypeName, Idx, [Header], [String]
FROM #allTypes ats
JOIN ObjectType OT  (NOLOCK) ON OT.TypeID = ats.TypeID
JOIN Component   C  (NOLOCK) ON  C.ComponentID = OT.ComponentID
order by ComponentName, TypeName, Idx, String  

    






exec master..nqp_sp_done @pidx, @stime



GO


