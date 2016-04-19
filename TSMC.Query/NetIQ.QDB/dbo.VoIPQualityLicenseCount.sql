IF OBJECT_ID ( 'dbo.VoIPQualityLicenseCount', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[VoIPQualityLicenseCount]
GO

CREATE PROCEDURE dbo.VoIPQualityLicenseCount
   @viewname varchar(20),
   @agentCount int output /* @agentCount returns number of licenses used. */
WITH ENCRYPTION
AS
DECLARE @typename     varchar(40)

-- get the typename for this component/view
select @typename = T.Name
from dbo.Component C (NOLOCK),
     dbo.ObjectType T (NOLOCK)
where   C.ComponentID = T.ComponentID
        AND UPPER(C.Name) = UPPER(@viewname)
        AND T.VTypeID = 1001  -- vtypeid of root object

-- Number used is number discovered.
select distinct @agentCount = COUNT(*)
from dbo.ObjectType T, dbo.Object O
where T.Name = @typename          
 and T.TypeID = O.TypeID
 and O.Status & 0x08000000 = 0

-- Make sure we don't return NULL
if @agentCount IS NULL select @agentCount = 0

RETURN 0


GO


