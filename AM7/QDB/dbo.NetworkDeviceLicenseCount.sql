IF OBJECT_ID ( 'dbo.NetworkDeviceLicenseCount', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[NetworkDeviceLicenseCount]
GO

CREATE PROCEDURE dbo.NetworkDeviceLicenseCount
   @viewname varchar(20),
   @agentCount int output /* @agentCount returns number of licenses used. */
WITH ENCRYPTION
AS
DECLARE @typename     varchar(40)

-- get the typename for this component/view
SELECT @typename = T.Name
FROM dbo.Component C (NOLOCK),
     dbo.ObjectType T (NOLOCK)
WHERE   C.ComponentID = T.ComponentID
        AND UPPER(C.Name) = UPPER(@viewname)
        AND T.VTypeID = 1001  -- vtypeid of root object

-- Number used is number discovered.
-- NetworkDevice
-- ENG155497 - Don't count CME machines in NetworkDevice
-- LicenseCount.  These are indicated by 'CME' as the NetworkDevice type
-- (detail string2)
-- ENG190867 - Don't count Cisco UnityExpress (CUE) in NetworkDevice license count.
SELECT DISTINCT @agentCount = COUNT(*)
FROM dbo.ObjectType T, dbo.Object O
WHERE T.Name = @typename
 AND T.TypeID = O.TypeID
 AND O.Status & 0x08000000 = 0
 AND O.String2 <> 'CME'
 AND O.String2 <> 'NortelCS'
 AND O.String2 <> 'CUE'

-- Make sure we don't return NULL
if @agentCount IS NULL select @agentCount = 0

RETURN 0


GO


