IF OBJECT_ID ( 'dbo.MetaD_GetJobCommentMProperty', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[MetaD_GetJobCommentMProperty]
GO

CREATE PROCEDURE dbo.MetaD_GetJobCommentMProperty @jobid int, @lastcomment nvarchar(3000) OUTPUT
WITH ENCRYPTION
AS
BEGIN
	DECLARE @pidx int,@stime int
	DECLARE @pret int
	SET NOCOUNT ON
	
	EXEC master..nqp_sp_try 'MetaD_GetJobCommentMProperty', @pidx output, @stime output
	
	SELECT @lastcomment = PropValue FROM dbo.MPropertyValueString WHERE PropID = N'19FB830F-8FF6-488A-B2F4-1E0DD0AF932D' 
			AND PropEntityID = @jobid
			AND (Status & dbo.MetaD_fnGetMPropertyValueStatusFromName('PROPVALUE_STATUS_DELETED') = 0)
	IF (@@ERROR <> 0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR('MetaD_GetJobCommentMProperty : Failed to get last comment property value for job id %d', 18, -1,@jobid)
		RETURN -3
	END
	IF (@lastcomment IS NULL)
	BEGIN
		SELECT @lastcomment = N''
	END
	
	EXEC @pret=dbo.MetaD_GetAllMPropertyValues N'F714C2FC-52D5-47EA-AD90-063FA26FB1DF',N'Job',@jobid
	IF (@pret <> 0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR('MetaD_GetJobCommentMProperty : Failed to get comment history property value for job id %d', 18, -1,@jobid)
		RETURN @pret
	END
	EXEC master..nqp_sp_done @pidx
	RETURN 0
END


GO


