IF OBJECT_ID ( 'dbo.VOIPCallPerfAudit', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[VOIPCallPerfAudit]
GO


CREATE PROCEDURE dbo.VOIPCallPerfAudit
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @stime   int, @pidx int
DECLARE @ix      int
DECLARE @numJobs int, @jobid int, @status int
DECLARE @rc int, @now int, @severity int, @occurrence int
DECLARE @machobjid int, @rootsrvobjid int 
DECLARE @eventid int, @parenteventid int
DECLARE @name         varchar(128)
DECLARE @ksname       varchar(40)
DECLARE @listenerlist varchar(1000)
DECLARE @listener     varchar(1000)
DECLARE @agtmsg       varchar(4000)
DECLARE @eventmsg     varchar(255)
DECLARE @objname      varchar(128)
DECLARE @typename     varchar(40)

exec master..nqp_sp_try 'VOIPCallPerfAudit', @pidx output, @stime output

-- For @agtmsg construction
EXEC dbo.GetGlobalPref 8 /*GPREF_C2SEVERITY_MAX*/, @severity out
SET CONCAT_NULL_YIELDS_NULL OFF -- for @agtmsg construction
SET @agtmsg = ''

--Get all CallPerf jobs and create row for each talker/listener
CREATE TABLE #TempRawJobs (
    Id        int           IDENTITY(1,1),
    name      varchar(128)  NOT NULL,
    jobid     int           NOT NULL,
    status    int           NOT NULL,
    listeners varchar(1000) NOT NULL)

INSERT #TempRawJobs
    SELECT name      = REPLACE(REPLACE(O.Name, 'Call Performance:', ''),'Cisco SAA:', ''),
           jobid     = Job.JobID,
           status    = Job.Status,
           listeners = LTRIM(RTRIM(SUBSTRING(TPT.TextField,
                           CHARINDEX('<Value>', TPT.TextField, CHARINDEX('<Param name="LISTENER_LIST">', TPT.TextField)) + LEN('<Value>'),
                           CHARINDEX('</Value>', TPT.TextField, CHARINDEX('<Param name="LISTENER_LIST">', TPT.TextField)) -
                           (CHARINDEX('<Value>', TPT.TextField, CHARINDEX('<Param name="LISTENER_LIST">', TPT.TextField)) + LEN('<Value>')))))
    FROM Job (NOLOCK)
    INNER JOIN JobObject (NOLOCK)
    ON    Job.JobID = JobObject.JobID
    INNER JOIN Object O (NOLOCK)
    ON         JobObject.RootSrvObjID = O.ObjID
    INNER JOIN ObjectType OT (NOLOCK)
    ON         O.TypeID = OT.TypeID
    INNER JOIN Props
    ON         Job.PropID = Props.PropID
    LEFT JOIN  TextPt TPT WITH (INDEX = PK_TextPt, NOLOCK)
    ON         Props.ParameterXMLPt = TPT.TextPointerID
    WHERE (OT.Name = 'CallPerformance' OR OT.Name = 'VoIPQuality')
      AND   Job.ParentJobID IS NOT NULL
      AND   Job.Status & 0x08000000 = 0

-- Cycle through the raw jobs and break listeners into separte rows.
CREATE TABLE #TempData (
    name      varchar(128)  NOT NULL,
    jobid     int           NOT NULL,
    status    int           NOT NULL,
    listener  varchar(1000) NOT NULL)

-- Loop through the table
SELECT @numJobs = COUNT(*) FROM #TempRawJobs
SET @ix = 1
WHILE (@ix <= @numJobs)
    BEGIN

        SELECT @name = name,
               @jobid  = jobid,
               @status = status,
               @listenerlist = listeners
        FROM #TempRawJobs
        WHERE Id = @ix

        -- Loop through the list of listeners and place into table
        SELECT @listenerlist = RTRIM(@listenerlist)
        WHILE (CHARINDEX(',',@listenerlist) <> 0)
        BEGIN
            SELECT @listener = SUBSTRING(@listenerlist,1,CHARINDEX(',',@listenerlist)-1)

            IF (RTRIM(@listener) <> '')
            BEGIN
                INSERT #TempData (name, jobid, status, listener)
                    VALUES (@name, @jobid, @status, @listener )
            END
            SELECT @listenerlist = LTRIM(RTRIM(SUBSTRING(@listenerlist,CHARINDEX(',',@listenerlist)+1,1000)))
        END

        IF @listenerlist IS NOT NULL
        BEGIN
            INSERT #TempData (name, jobid, status, listener)
                VALUES (@name, @jobid, @status, @listenerlist)
        END

        SET @ix = @ix + 1
    END

-- Create a table of the possible CallPerformance object
-- instance names
CREATE TABLE #TempCallPerfObj (
    name      varchar(128)  NOT NULL)
INSERT #TempCallPerfObj 
    SELECT REPLACE(REPLACE(O.Name, 'Call Performance:', ''),'Cisco SAA:', '')
    FROM dbo.Object O (NOLOCK)
         INNER JOIN dbo.ObjectType OT
         ON O.TypeID = OT.TypeID
    WHERE (O.Status & 0x08000000) = 0
          AND (OT.Name = 'CallPerformance' OR OT.Name = 'VoIPQuality')


-- Get rid of rows where the CallPerformance object exists for
-- the listener
DELETE 
FROM #TempData
WHERE listener IN (SELECT name FROM #TempCallPerfObj)
 

-- What we are left with is the offending jobs/listeners
IF EXISTS(SELECT * FROM #TempData (NOLOCK))
    BEGIN
    SELECT @agtmsg = @agtmsg + 'The following VoIP Quality jobs have listeners '
             + 'that are not licensed.'
    SELECT @agtmsg = @agtmsg + CHAR(10)

    SELECT @agtmsg = @agtmsg +
                     '  Job ' + CONVERT(varchar(10),jobid) + 
                     ': Talker = ' + name + 
                     ', Listener = ' + listener + CHAR(10)
    FROM #TempData

    SELECT @agtmsg = @agtmsg + 'You need to run discovery for the listener computer(s).'
    SELECT @agtmsg = @agtmsg + CHAR(10) + CHAR(10)
    END
  
IF (@agtmsg <> '')
BEGIN

    SELECT @eventmsg = 'VoIP Quality License Audit Failed'

    -- if MS is always NT, then do not need TypeID 16 and UNIX_MachineFolder stuff
    -- we still do it in more generic way.
    SELECT @machobjid = ObjID, @objname = Name, @typename=CASE TypeID WHEN 2 THEN 'NT_MachineFolder' ELSE 'UNIX_MachineFolder' END
     FROM dbo.Object (NOLOCK)
      WHERE Status&0x08000002=2 -- this has problem if there are multiple MS.
       AND (TypeID=2 OR TypeID=16)
    IF (@@ROWCOUNT = 0 OR @@ERROR <> 0)
    BEGIN
        SELECT @machobjid = RootSrvObjID, @objname = Name
         FROM dbo.Object (NOLOCK)
          WHERE ObjID = @rootsrvobjid
          AND Status&0x08000000=0            
        IF (@@ROWCOUNT <> 1 OR @@ERROR <> 0)
        BEGIN
            exec master..nqp_sp_error @pidx
            RAISERROR('VOIPCallPerfAudit: failed to get the object name for objid %d', 18,-1, @machobjid)
            RETURN -1
        END
    END 

    EXEC master..nq_now @now out


    EXEC @rc = dbo.CreateEvent @eventid output, @parenteventid output,
                      NULL /*@jobid - NULL for system event*/, @machobjid, 
                      @now, NULL/*@userstatusid*/,@typename,
                      @objname,':'/*@pathdelim*/, @severity,
                      @eventmsg, NULL /*actionmsg*/, @occurrence output,
                      @agtmsg,NULL/*@value*/,NULL/*@ajobid*/
    IF (@rc <> 0) OR (@@ERROR<>0)
    BEGIN
        exec master..nqp_sp_error @pidx
        RAISERROR('VOIPCallPerfAudit: failed to create system event for license audit', 18,-1)
        RETURN -1
    END
END
-- Drop temporary tables
DROP TABLE #TempData
DROP TABLE #TempCallPerfObj
DROP TABLE #TempRawJobs

exec master..nqp_sp_done @pidx, @stime
SET NOCOUNT OFF
RETURN 0


GO


