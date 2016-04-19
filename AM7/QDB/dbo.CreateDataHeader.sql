IF OBJECT_ID ( 'dbo.CreateDataHeader', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateDataHeader]
GO


CREATE PROCEDURE [dbo].[CreateDataHeader]
	@dataid int output,
	@jobid int,
	@typename varchar(40), 
	@objname varchar(128), 
	@pathdelim char(1),
	@config int,
	@nlogiter int,
	@streamid int,
	@graphid int,
	@legend varchar(128), 
    @dynalegend text, 
	@loglimit int,
	@color smallint,
	@style smallint,
	@maxval float,
	@minval float,
	@highwatermark float,
	@lowwatermark float,
	@interval int,
	@streamname varchar(1024) = NULL,
	@schemaxml text = NULL,	
	@ElementID	nvarchar(255)  = NULL,		
	@XMLData	ntext = NULL	
WITH ENCRYPTION
AS





SET NOCOUNT ON
DECLARE @rc int, @mt int, @ksid int, @mcmachineobjid int, @iconid int, @lm int
DECLARE @stime int, @pidx int, @kpname varchar(256), @machinename varchar(128) 
DECLARE @objid int, @typeobjname varchar(169), @pjobid int, @xmlpt int, @schemaxmlpt int
DECLARE @qdw_flag smallint
SELECT @qdw_flag = CASE WHEN @config & 0x10 = 0x10 THEN 1 ELSE NULL END
DECLARE @versid int, @depjobid int, @masterjobid int, @depdataid int
Declare @status int, @collectionflag int
SELECT @versid = VersID FROM dbo.Job
	WHERE JobID = @jobid AND Status & 0x08000000 = 0
IF (@@ERROR <> 0 OR @versid IS NULL)
BEGIN
	    RAISERROR('CreateDataHeader: failed to get VersID for Job %d',18,-1, @jobid)
	    RETURN -1
END

exec master..nqp_sp_try 'CreateDataHeader', @pidx output, @stime output




Exec @collectionflag = dbo.GetMasterJobID @jobid, @masterjobid output
if @collectionflag < 0
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CreateData: Failed to getMasterJobID for jobid %d', 18, -1, @jobid)
	RETURN -1
END
if @masterjobid is NOT NULL 
Begin
	if (@collectionflag =1) 
		Set @depjobid = @jobid	
	Set @jobid = @masterjobid
End	



BEGIN TRANSACTION CreateDataHeader
SAVE TRANSACTION CreateDataHeader
IF (@streamname IS NULL)
  SELECT @dataid = DataID FROM dbo.DataHeader WITH (index=DataHeader_JobIDStreamID_idx)	
    WHERE JobID=@jobid AND StreamID=@streamid AND Status & 0x08000000 = 0
ELSE
  SELECT @streamid=NULL,@dataid = DataID FROM dbo.DataHeader WITH (index=DataHeader_JobIDStreamName_idx)	
    WHERE JobID=@jobid AND StreamName=@streamname AND Status & 0x08000000 = 0

if @collectionflag=1 
  SELECT @depdataid = DataID FROM dbo.DataHeader WITH (index=DataHeader_JobIDStreamName_idx)	
    WHERE JobID=@depjobid AND StreamName=@streamname AND Status & 0x08000000 = 0

IF (@dataid IS NOT NULL And @depdataid IS NULL AND @collectionflag=1 ) 
Begin
  Set @dataid = NULL
  Set @jobid = @depjobid
  Set @collectionflag=0 
End
ELSE


  IF (@dataid IS NOT NULL OR @depdataid is NOT NULL)
BEGIN 
  
  
  
	
	IF ((SELECT ISNULL(Status, 0) FROM dbo.Job WHERE JobID = @jobid) & 0x00100000 = 0x00100000   
		AND @versid & 0x2 <> 0) 
	BEGIN
	
	  UPDATE dbo.DataHeader SET Interval=@interval, Config = @config

		
		WHERE DataID in (@dataid, @depdataid)
	  IF (@@ERROR<>0)
	  BEGIN    
	    ROLLBACK TRANSACTION CreateDataHeader
	    COMMIT TRANSACTION CreateDataHeader
	    exec master..nqp_sp_error @pidx
	    RAISERROR('CreateDataHeader: failed to update DataHeader.Interval',18,-1)
	    RETURN -1
	  END
	  UPDATE dbo.ArchiveDataHeader SET Interval=@interval, Config = @config

	 	WHERE DataID in (@dataid, @depdataid) 
	  IF (@@ERROR<>0)
	  BEGIN
	    ROLLBACK TRANSACTION CreateDataHeader
	    COMMIT TRANSACTION CreateDataHeader
	    exec master..nqp_sp_error @pidx
	    RAISERROR('CreateDataHeader: failed to update ArchiveDataHeader.Interval',18,-1)
	    RETURN -1
	  END
	  COMMIT TRANSACTION CreateDataHeader
	  exec master..nqp_sp_done @pidx, @stime
	  RETURN 0

	END
	ELSE
	BEGIN
	  UPDATE dbo.DataHeader SET Interval=@interval, Config = @config, 
		QDW_Flag = @qdw_flag
		WHERE DataID in (@dataid, @depdataid) 
	  IF (@@ERROR<>0)
	  BEGIN    
	    ROLLBACK TRANSACTION CreateDataHeader
	    COMMIT TRANSACTION CreateDataHeader
	    exec master..nqp_sp_error @pidx
	    RAISERROR('CreateDataHeader: failed to update DataHeader.Interval',18,-1)
	    RETURN -1
	  END
	  UPDATE dbo.ArchiveDataHeader SET Interval=@interval, Config = @config, 
		QDW_Flag = @qdw_flag
	 	WHERE DataID in (@dataid, @depdataid) 
	  IF (@@ERROR<>0)
	  BEGIN
	    ROLLBACK TRANSACTION CreateDataHeader
	    COMMIT TRANSACTION CreateDataHeader
	    exec master..nqp_sp_error @pidx
	    RAISERROR('CreateDataHeader: failed to update ArchiveDataHeader.Interval',18,-1)
	    RETURN -1
	  END
	  COMMIT TRANSACTION CreateDataHeader
	  exec master..nqp_sp_done @pidx, @stime
	  RETURN 0
	END

END 


SELECT @mcmachineobjid = MachineObjID, @kpname = KSName, @iconid = IconID,
       @pjobid = ParentJobID
  FROM dbo.Job (NOLOCK)
  WHERE JobID = @jobid AND Status&0x08000000=0
IF (@@ROWCOUNT <> 1)
BEGIN
  ROLLBACK TRANSACTION CreateDataHeader
  COMMIT TRANSACTION CreateDataHeader
  exec master..nqp_sp_error @pidx
  RAISERROR('CreateDataHeader: invalid jobid %d', 18, -1, @jobid)
  RETURN -1011 
END
SELECT @ksid=KSID 
 FROM dbo.KS K (NOLOCK), dbo.Job J (NOLOCK)
  WHERE J.JobID = @jobid
	AND J.KSName = @kpname
    AND K.VersID = J.VersID
    AND K.Name=@kpname
IF (@@ROWCOUNT <> 1)
BEGIN
  SELECT @ksid = 0
END
SELECT @machinename=Name 
 FROM dbo.Object WITH (index=1) 
  WHERE ObjID=@mcmachineobjid
    AND Status & 0x08000000 <> 0x08000000

IF (@@ROWCOUNT <> 1)
BEGIN
  ROLLBACK TRANSACTION CreateDataHeader
  COMMIT TRANSACTION CreateDataHeader
  exec master..nqp_sp_error @pidx
  RAISERROR('CreateDataHeader: invalid mcmachienobjid %d', 18, -1, @mcmachineobjid)
  RETURN -1
END
IF (@loglimit = 0xFFFFFFFF) OR (@loglimit = 0)
  SELECT @lm = val FROM dbo.GlobalPref WHERE id=4 
ELSE
BEGIN
  SELECT @lm = @loglimit

END
EXEC master..nq_time @mt output



IF (@typename IS NULL OR @objname IS NULL)
  SELECT @objid=@mcmachineobjid, @objname=NULL, @typeobjname=NULL
ELSE
BEGIN
  IF (SUBSTRING(@objname,1,1) = '#')
  BEGIN
    
    DECLARE @str_obj varchar(128), @tmp_objname varchar(128)
    SELECT @str_obj = SUBSTRING(@objname,2,CHARINDEX(@pathdelim,@objname)-2)


    EXEC dbo.GetLeadingInteger @str_obj, @objid output
    IF (@objid IS NULL) GOTO NOTOBJID 
        SELECT @iconid=T.IconID, @tmp_objname=O.Name
         FROM dbo.ObjectType T, dbo.Object O
          WHERE O.ObjID=@objid 
		    AND O.TypeID=T.TypeID 
			AND T.Name=@typename 
			AND O.RootMachineObjID=@mcmachineobjid
    IF (@@ROWCOUNT<>1) GOTO INVALIDTYPEOBJ 
    SELECT @objname = @tmp_objname 

	
	
	
	SELECT @iconid=H.IconID FROM dbo.ViewHierarchy H WHERE H.ObjID = @objid AND H.Status & 0x08000000 <> 0x08000000
	

    GOTO FOUND
  END
  ELSE
  BEGIN
NOTOBJID:
    SELECT @objid = O.ObjID
     FROM dbo.ObjectType T, dbo.Object O
      WHERE O.Name=@objname 
	    AND T.Name=@typename 
		AND O.TypeID=T.TypeID 
		AND O.RootMachineObjID=@mcmachineobjid 
    IF (@@ROWCOUNT<>1) 
    BEGIN
INVALIDTYPEOBJ: 


      IF (@typename IN (SELECT TypeName From dbo.fnListAllMachineType(0) ))
      BEGIN
	DECLARE @t_id int
	SELECT @t_id =TypeID From dbo.fnListAllMachineType(0) Where TypeName = @typename 
				
	SELECT @objid = O.ObjID
	 FROM dbo.ObjectType T, dbo.Object O
	  WHERE O.Name=@objname 
	    AND T.Name=@typename 
	    AND O.TypeID=@t_id AND T.TypeID=@t_id
	IF (@@ROWCOUNT<>1) GOTO UNKNOWN ELSE GOTO FOUND
      END
      ELSE
      BEGIN
UNKNOWN:
        SELECT @objid=@mcmachineobjid, @objname=NULL, @typeobjname='(unknown)'
      END
    END
    ELSE
    BEGIN
FOUND:
      SELECT @typeobjname=(@typename + @pathdelim + @objname) 
    END 
  END
END

EXEC @rc = dbo.CreateTextPt @dynalegend, @xmlpt out
IF (@rc <> 0)
BEGIN
  ROLLBACK TRANSACTION CreateDataHeader 
  COMMIT TRANSACTION CreateDataHeader
  IF (@streamname IS NOT NULL)
  RAISERROR('CreateDataHeader: CreateTextPt failed for dynalegend, job %d, stream %d',
	18, -1, @jobid, @streamid)
  ELSE
	RAISERROR('CreateDataHeader: CreateTextPt failed for dynalegend, job %d, stream %s',
	18, -1, @jobid, @streamname)

  exec master..nqp_sp_error @pidx
  RETURN -1
END

EXEC @rc = dbo.CreateTextPt @schemaxml, @schemaxmlpt out
IF (@rc <> 0)
BEGIN
  ROLLBACK TRANSACTION CreateDataHeader 
  COMMIT TRANSACTION CreateDataHeader
  IF (@streamname IS NOT NULL)
  RAISERROR('CreateDataHeader: CreateTextPt failed for schema, job %d, stream %d',
	18, -1, @jobid, @streamid)
  ELSE
	RAISERROR('CreateDataHeader: CreateTextPt failed for schema, job %d, stream %s',
	18, -1, @jobid, @streamname)
  exec master..nqp_sp_error @pidx
  RETURN -1
END


IF (@streamname IS NOT NULL)
BEGIN
  
  SELECT @streamid=MIN(StreamID)-1 FROM dbo.DataHeader WHERE JobID=@jobid AND StreamID<0
  IF (@streamid IS NULL) SELECT @streamid = -1
END




IF (@masterjobid <> @jobid And @masterjobid IS NOT NULL)
	set @status = 0x00000001
else
	set @status =0

INSERT dbo.DataHeader (JobID, MCMachineObjID, KPID, StreamID, GraphID, Legend, 
	LogLimit, Color, Style, MaxVal, MinVal, HighWatermark, LowWatermark,
	Interval, ModificationTime,Status, MachineName, KPName, IconID, HiddenLegend, StreamName,
	Config, ParentJobID, ObjID, nLogIter,DynamicLegendXMLPt, SchemaXMLPt, QDW_Flag)
  VALUES(@jobid, @mcmachineobjid, @ksid, @streamid, @graphid, @legend,
	@lm, @color, @style, @maxval, @minval, @highwatermark, @lowwatermark,
	@interval, @mt, @status, @machinename, @kpname, @iconid, @legend, @streamname,
	@config, @pjobid, @objid, @nlogiter,@xmlpt, @schemaxmlpt, @qdw_flag)
IF (@@ERROR <> 0)
BEGIN
  ROLLBACK TRANSACTION CreateDataHeader 
  COMMIT TRANSACTION CreateDataHeader
  RAISERROR('CreateDataHeader: failed to create DataHeader entry for job %d, stream %d',
	18, -1, @jobid, @streamid)
  exec master..nqp_sp_error @pidx
  RETURN -1
END

SELECT @dataid = @@IDENTITY
INSERT dbo.ArchiveDataHeader (DataID, JobID, MCMachineObjID, KPID, StreamID, GraphID, Legend, 
	LogLimit, Color, Style, MaxVal, MinVal, HighWatermark, LowWatermark,
	Interval, MachineName, KPName, HiddenLegend, StreamName,
	Config, ParentJobID, ObjID, nLogIter,DynamicLegendXMLPt, SchemaXMLPt,QDW_Flag, ModificationTime, Status)
  VALUES(@dataid, @jobid, @mcmachineobjid, @ksid, @streamid, @graphid, @legend,
	@lm, @color, @style, @maxval, @minval, @highwatermark, @lowwatermark,
	@interval, @machinename, @kpname, @legend, @streamname,
	@config, @pjobid, @objid, @nlogiter,@xmlpt, @schemaxmlpt,@qdw_flag, @mt, @status)
IF (@@ERROR <> 0)
BEGIN
  ROLLBACK TRANSACTION CreateDataHeader
  COMMIT TRANSACTION CreateDataHeader
  RAISERROR('CreateDataHeader: failed to create ArchiveDataHeader entry for job %d, stream %d',
	18, -1, @jobid, @streamid)
  exec master..nqp_sp_error @pidx
  RETURN -1
END

IF (@collectionflag=1) 
Begin
	IF (@masterjobid <> @depjobid)
		set @status = 0x00000001
	else
		set @status =0
	INSERT dbo.DataHeader (JobID, MCMachineObjID, KPID, StreamID, GraphID, Legend, 
		LogLimit, Color, Style, MaxVal, MinVal, HighWatermark, LowWatermark,
		Interval, ModificationTime, Status, MachineName, KPName, IconID, HiddenLegend, StreamName,
		Config, ParentJobID, ObjID, nLogIter,DynamicLegendXMLPt, SchemaXMLPt, QDW_Flag)
	  VALUES(@depjobid, @mcmachineobjid, @ksid, @streamid, @graphid, @legend,
		@lm, @color, @style, @maxval, @minval, @highwatermark, @lowwatermark,
		@interval, @mt,@status, @machinename, @kpname, @iconid, @legend, @streamname,
		@config, @pjobid, @objid, @nlogiter,@xmlpt, @schemaxmlpt, @qdw_flag)
	IF (@@ERROR <> 0)
	BEGIN
	  ROLLBACK TRANSACTION CreateDataHeader 
	  COMMIT TRANSACTION CreateDataHeader
	  RAISERROR('CreateDataHeader: failed to create DataHeader entry for job %d, stream %d',
		18, -1, @jobid, @streamid)
	  exec master..nqp_sp_error @pidx
	  RETURN -1
	END

	SELECT @depdataid = @@IDENTITY
	INSERT dbo.ArchiveDataHeader (DataID, JobID, MCMachineObjID, KPID, StreamID, GraphID, Legend, 
		LogLimit, Color, Style, MaxVal, MinVal, HighWatermark, LowWatermark,
		Interval, MachineName, KPName, HiddenLegend, StreamName,
		Config, ParentJobID, ObjID, nLogIter,DynamicLegendXMLPt, SchemaXMLPt,QDW_Flag, ModificationTime, Status)
	  VALUES(@depdataid, @depjobid, @mcmachineobjid, @ksid, @streamid, @graphid, @legend,
		@lm, @color, @style, @maxval, @minval, @highwatermark, @lowwatermark,
		@interval, @machinename, @kpname, @legend, @streamname,
		@config, @pjobid, @objid, @nlogiter,@xmlpt, @schemaxmlpt,@qdw_flag, @mt, @status)
	IF (@@ERROR <> 0)
	BEGIN
	  ROLLBACK TRANSACTION CreateDataHeader
	  COMMIT TRANSACTION CreateDataHeader
	  RAISERROR('CreateDataHeader: failed to create ArchiveDataHeader entry for job %d, stream %d',
		18, -1, @jobid, @streamid)
	  exec master..nqp_sp_error @pidx
	  RETURN -1
	END
End



If (Exists(Select 1 From dbo.ArchiveDataPreserveLegend Where @legend like HiddenLegend and Active = 1 ))
Begin
	Insert dbo.ArchiveDataPreserveList Values(@dataid,@legend,1)
End
Else
Begin
	Insert dbo.ArchiveDataPreserveList Values(@dataid,@legend,0)
End
IF (@@ERROR <> 0)
BEGIN
  ROLLBACK TRANSACTION CreateDataHeader
  COMMIT TRANSACTION CreateDataHeader
  RAISERROR('CreateDataHeader: failed to create ArchiveDataPreserveList entry for job %d, stream %d',
	18, -1, @jobid, @streamid)
  exec master..nqp_sp_error @pidx
  RETURN -1
END
COMMIT TRANSACTION CreateDataHeader 
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


