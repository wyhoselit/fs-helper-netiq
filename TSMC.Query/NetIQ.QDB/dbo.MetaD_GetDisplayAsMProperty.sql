IF OBJECT_ID ( 'dbo.MetaD_GetDisplayAsMProperty', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[MetaD_GetDisplayAsMProperty]
GO

CREATE PROCEDURE dbo.MetaD_GetDisplayAsMProperty @jobid int,@shortdisplayas nvarchar(256) OUTPUT
WITH ENCRYPTION
AS
BEGIN
	DECLARE @pidx int,@stime int
	DECLARE @pret int
	SET NOCOUNT ON
	
	EXEC master..nqp_sp_try 'MetaD_GetDisplayAsMProperty', @pidx output, @stime output
	
	SELECT @shortdisplayas = DisplayAs FROM dbo.Job WHERE JobID = @jobid
	IF (@@ERROR <> 0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR('MetaD_GetDisplayAsMProperty : Failed to get display as(job) property value for job id %d', 18, -1,@jobid)
		RETURN -3
	END
	IF (@shortdisplayas IS NULL)
	BEGIN
		SELECT @shortdisplayas = N''
	END
	EXEC @pret=dbo.MetaD_GetAllMPropertyValues N'F5625F7E-117F-41A9-BE0B-835D8BCA3225',N'Job',@jobid
	IF (@pret <> 0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR('MetaD_GetDisplayAsMProperty : Failed to get display as property value for job id %d', 18, -1,@jobid)
		RETURN @pret
	END
	EXEC master..nqp_sp_done @pidx
	RETURN 0
END


GO


