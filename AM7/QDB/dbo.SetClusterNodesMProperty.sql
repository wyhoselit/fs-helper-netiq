IF OBJECT_ID ( 'dbo.SetClusterNodesMProperty', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[SetClusterNodesMProperty]
GO


CREATE PROCEDURE [dbo].[SetClusterNodesMProperty] @entityid int,@value nvarchar(4000) = NULL
WITH ENCRYPTION
AS
BEGIN
	DECLARE @pidx int,@stime int
	DECLARE @pret int
	SET NOCOUNT ON
	EXEC @pret=dbo.MetaD_SetMPropertyValueString N'67A97F1D-BA96-476B-8012-C38BE5778DFE',@entityid,@value,1
	IF (@@ERROR <> 0 OR @pret <> 0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR('SetClusterNodesMProperty : Failed to set property value for entity id %d', 18, -1,@entityid)
		RETURN -1
	END
	EXEC master..nqp_sp_done @pidx
	RETURN 0
END


GO


