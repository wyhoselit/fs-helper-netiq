IF OBJECT_ID ( 'dbo.FetchDataHeader', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchDataHeader]
GO


CREATE PROCEDURE [dbo].[FetchDataHeader]
		@modificationtime int,
		@viewid int
WITH ENCRYPTION
AS
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'FetchDataHeader', @pidx output, @stime output
IF (@viewid = 0) 
	SELECT DataID, JobID, MCMachineObjID, KPID, StreamID, GraphID,
		Legend, LogLimit, Color, Style,
		MaxVal, MinVal, HighWatermark, LowWatermark, Interval,
		KPName, IconID, PtCount, ModificationTime, 
		LastVal, StatAvgVal, StatMaxVal, StatMinVal, ISNULL(QDW_Flag,0)
	  FROM dbo.DataHeader (NOLOCK)
	  WHERE ModificationTime > @modificationtime 
          AND   Status & 0x08000000 = 0
	  ORDER BY DataID
ELSE
	SELECT  DISTINCT DataID, D.JobID, MCMachineObjID, KPID, StreamID, GraphID,
		    Legend, LogLimit, Color, Style,
		    MaxVal, MinVal, HighWatermark, LowWatermark, Interval,
		    KPName, D.IconID, PtCount, D.ModificationTime, 
		    LastVal, StatAvgVal, StatMaxVal, StatMinVal, ISNULL(D.QDW_Flag,0)
	  FROM  dbo.DataHeader D (NOLOCK), dbo.ViewHierarchy V (NOLOCK), dbo.JobObject J (NOLOCK)
	  WHERE D.JobID = J.JobID
	  AND   J.TargetObjID = V.ObjID
	  AND   V.ViewID = @viewid
	  AND   D.ModificationTime > @modificationtime 
      	  AND   V.Status & 0x08000000  = 0
      	  AND   J.Status & 0x08000000  = 0
	  AND   D.Status & 0x08000000 = 0
	  ORDER BY DataID

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


