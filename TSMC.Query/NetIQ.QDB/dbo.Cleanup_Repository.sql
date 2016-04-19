IF OBJECT_ID ( 'dbo.Cleanup_Repository', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[Cleanup_Repository]
GO


CREATE  PROCEDURE [dbo].[Cleanup_Repository]
@reportonly int =1 
WITH ENCRYPTION
AS

DECLARE @rc int,
	@errmsg varchar(2000),
	@report varchar(8000),
	@report_temp varchar(2000)
	
IF(@reportonly =0)
SELECT @report = 'Repository cleanup result report :'

IF(@reportonly =1)
SELECT @report = 'Repository cleanup report:'


EXECUTE @rc = [dbo].[Cleanup_TextPt] @report_temp OUT, @reportonly
IF(@rc <> 0 OR @@ERROR <> 0)
BEGIN
	SELECT @errmsg = 'Failed to clean dbo.TextPt table'
END
ELSE
BEGIN
	SELECT @report = @report + CHAR(10) + CHAR(13) +  @report_temp
END

EXECUTE @rc = [dbo].[Cleanup_Deleted_Jobs_TextPt] @report_temp OUT, @reportonly
IF(@rc <> 0 OR @@ERROR <> 0)
BEGIN
	SELECT @errmsg = @errmsg + CHAR(10) + CHAR(13) +  'Failed to clean deleted job data from dbo.TextPt table'
END
ELSE
BEGIN
	SELECT @report = @report + CHAR(10) + CHAR(13) +  @report_temp
END







IF(LEN(@errmsg) > 0)
SELECT 0 , @errmsg
ELSE
SELECT 1, @report 


GO


