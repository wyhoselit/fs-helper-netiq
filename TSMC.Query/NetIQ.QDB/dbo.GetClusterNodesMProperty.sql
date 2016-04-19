IF OBJECT_ID ( 'dbo.GetClusterNodesMProperty', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetClusterNodesMProperty]
GO


CREATE PROCEDURE [dbo].[GetClusterNodesMProperty] @entityid int
WITH ENCRYPTION
AS
BEGIN
	DECLARE @pidx int,@stime int, @id uniqueidentifier
	DECLARE @pret int
	SET NOCOUNT ON
	select @id = dbo.MetaD_fnGetMPropertyID( N'67A97F1D-BA96-476B-8012-C38BE5778DFE',  N'Computer')
	IF (@@ERROR <> 0 OR @id IS NULL)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR('GetClusterNodesMProperty: Failed to get information for property :Computer for ''%d''', 18, -1, @entityid)
		RETURN -1
	END
	SELECT PropValue FROM dbo.MPropertyValueString(nolock)
		WHERE PropID = @id And Status & 0x08000000 <> 0x08000000  AND PropEntityID =@entityid
	IF (@@ERROR <> 0)
	BEGIN
		EXEC master..nqp_sp_error @pidx
		RAISERROR('GetClusterNodesMProperty : Failed to get property value for entity id %d', 18, -1,@entityid)
		RETURN -1
	END
	EXEC master..nqp_sp_done @pidx
	RETURN 0
END


GO


