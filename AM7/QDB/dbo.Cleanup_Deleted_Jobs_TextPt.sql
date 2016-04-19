IF OBJECT_ID ( 'dbo.Cleanup_Deleted_Jobs_TextPt', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[Cleanup_Deleted_Jobs_TextPt]
GO



CREATE   PROCEDURE [dbo].[Cleanup_Deleted_Jobs_TextPt]
@report_temp varchar(2000) OUT,
@reportonly int=1 
WITH ENCRYPTION
AS
DECLARE @jobid int,
	@propid int,
	@parentjobid int,
	@DataSourceXMLPt int,
	@ParameterXMLPt int,
	@ScheduleXMLPt int,
	@AdvanceXMLPt int,
	@ActionDefXMLPt int,
	@PrivateObjListXMLPt int,
	@Err int,
	@Rowsdeleted int,
	@RowCount int
SELECT @Rowsdeleted = 0
SELECT @RowCount = 0
DECLARE Job_Cursor CURSOR FOR 
SELECT JobID, ParentJobID FROM dbo.Job WHERE (Status & 0x8000000 = 0x8000000)AND (ChildCount = 1)
OPEN Job_Cursor
FETCH NEXT FROM Job_Cursor INTO @jobid,@parentjobid
WHILE @@FETCH_STATUS = 0
BEGIN
	
	IF (@parentjobid IS NULL)
	BEGIN
		SELECT 	@propid = PropID from dbo.ParentJobProperty WHERE JobID=@jobid
	END
	ELSE
	BEGIN
		SELECT 	@propid = PropID from dbo.Job WHERE JobID=@jobid
	END
		
	SELECT 	@DataSourceXMLPt = DataSourceXMLPt,
	     	@ParameterXMLPt = ParameterXMLPt,
	     	@ScheduleXMLPt = ScheduleXMLPt,
	     	@AdvanceXMLPt = AdvanceXMLPt,
	     	@ActionDefXMLPt = ActionDefXMLPt,
	     	@PrivateObjListXMLPt = PrivateObjListXMLPt FROM dbo.Props WHERE PropID = @propid

	BEGIN TRANSACTION Deleted_Job_TextPt
	SELECT @Err = 0

	IF(@reportonly =0)
	DELETE FROM dbo.TextPt WHERE TextPointerID =  @DataSourceXMLPt
	ELSE
	SELECT @RowCount = ISNULL(Count(*),0) FROM dbo.TextPt WHERE TextPointerID =  @DataSourceXMLPt
	
	IF(@@ERROR <> 0)
	BEGIN
	SELECT @Err = @@ERROR
	END
	ELSE
	SELECT @Rowsdeleted = @Rowsdeleted + @RowCount

	IF(@reportonly =0)
	DELETE FROM dbo.TextPt WHERE TextPointerID =  @ParameterXMLPt
	ELSE
	SELECT @RowCount = ISNULL(Count(*),0)  FROM dbo.TextPt WHERE TextPointerID =  @ParameterXMLPt

	IF(@@ERROR <> 0)
	BEGIN
	SELECT @Err = @@ERROR
	END
	ELSE
	SELECT @Rowsdeleted = @Rowsdeleted + @RowCount
	
	IF(@reportonly =0)
	DELETE FROM dbo.TextPt WHERE TextPointerID =  @ScheduleXMLPt
	ELSE
	SELECT @RowCount = ISNULL(Count(*),0) FROM dbo.TextPt WHERE TextPointerID =  @ScheduleXMLPt

	IF(@@ERROR <> 0)
	BEGIN
	SELECT @Err = @@ERROR
	END
	ELSE
	SELECT @Rowsdeleted = @Rowsdeleted + @RowCount
	
	IF(@reportonly =0)
	DELETE FROM dbo.TextPt WHERE TextPointerID =  @AdvanceXMLPt
	ELSE
	SELECT @RowCount = ISNULL(Count(*),0) FROM dbo.TextPt WHERE TextPointerID =  @AdvanceXMLPt

	IF(@@ERROR <> 0)
	BEGIN
	SELECT @Err = @@ERROR
	END
	ELSE
	SELECT @Rowsdeleted = @Rowsdeleted + @RowCount
	
	IF(@reportonly =0)
	DELETE FROM dbo.TextPt WHERE TextPointerID =  @ActionDefXMLPt
	ELSE
	SELECT @RowCount = ISNULL(Count(*),0) FROM dbo.TextPt WHERE TextPointerID =  @ActionDefXMLPt

	IF(@@ERROR <> 0)
	BEGIN
	SELECT @Err = @@ERROR
	END
	ELSE
	SELECT @Rowsdeleted = @Rowsdeleted + @RowCount
	
	IF(@reportonly =0)
	DELETE FROM dbo.TextPt WHERE TextPointerID =  @PrivateObjListXMLPt
	ELSE
	SELECT @RowCount = ISNULL(Count(*),0) FROM dbo.TextPt WHERE TextPointerID =  @PrivateObjListXMLPt

	IF(@@ERROR <> 0)
	BEGIN
	SELECT @Err = @@ERROR
	END
	ELSE
	SELECT @Rowsdeleted = @Rowsdeleted + @RowCount
	
	IF(@Err <> 0)
	BEGIN
	ROLLBACK TRANSACTION Deleted_Job_TextPt
	END
	ELSE
	BEGIN
	COMMIT TRANSACTION Deleted_Job_TextPt
	END
	FETCH NEXT FROM Job_Cursor INTO @jobid,@parentjobid
END
CLOSE Job_Cursor
DEALLOCATE Job_Cursor

IF(@reportonly =0)
SELECT @report_temp = 'Deleted ' + CONVERT(varchar,@Rowsdeleted) + ' rows from dbo.TextPt for deleted jobs'

IF(@reportonly = 1)
BEGIN
	IF(@Rowsdeleted > 10000)
	SELECT @report_temp = 'Cleanup will delete ' + CONVERT(varchar,@Rowsdeleted) + ' rows from dbo.TextPt for deleted jobs' + CHAR(10) + CHAR(13) + 'It is recommended that you run AMAdmin_RepositoryCleanup for removing deleted job related data'
	ELSE
	SELECT @report_temp = 'Cleanup will delete ' + CONVERT(varchar,@Rowsdeleted) + ' rows from dbo.TextPt for deleted jobs'
END

RETURN 0


GO


