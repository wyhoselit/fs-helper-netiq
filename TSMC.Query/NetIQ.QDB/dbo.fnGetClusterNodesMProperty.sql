IF OBJECT_ID ( 'dbo.fnGetClusterNodesMProperty', 'IF' ) IS NOT NULL
DROP FUNCTION [dbo].[fnGetClusterNodesMProperty]
GO


CREATE FUNCTION [dbo].[fnGetClusterNodesMProperty] (@entityid int)
RETURNS TABLE 
WITH ENCRYPTION
AS

	RETURN (SELECT T.PropEntityID, T.PropValue FROM dbo.MPropertyValueText T, dbo.MProperty M 
			Where M.PropID = T.PropID AND T.PropEntityID = @entityid 
			AND PropUName = N'67A97F1D-BA96-476B-8012-C38BE5778DFE'
			AND PropEntityType = dbo.MetaD_fnGetEntityID(N'Computer')
		)
	


GO


