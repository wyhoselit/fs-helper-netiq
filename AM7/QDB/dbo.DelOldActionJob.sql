IF OBJECT_ID ( 'dbo.DelOldActionJob', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[DelOldActionJob]
GO


CREATE PROCEDURE [dbo].[DelOldActionJob]
WITH ENCRYPTION
AS


DECLARE @ajobid int, @t int, @now int
SELECT @t=val*3600 FROM dbo.GlobalPref WHERE id=15


RAISERROR('DelOldActionJob: OBSOLETE in AM 4.0.  Action jobs are not in the Job table any more.',18,-1)
RETURN 0


GO


