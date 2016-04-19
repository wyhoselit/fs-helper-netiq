IF OBJECT_ID ( 'dbo.CiscoICDLicenseCount', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CiscoICDLicenseCount]
GO


CREATE PROCEDURE dbo.CiscoICDLicenseCount
   @viewname varchar(20),
   @agentCount int output /* @agentCount returns number of licenses used. */
WITH ENCRYPTION
AS
DECLARE @typename     varchar(40)

    -- get the typename for this component/view
    SELECT @typename = T.Name
    FROM dbo.Component C (NOLOCK),
         dbo.ObjectType T (NOLOCK)
    WHERE C.ComponentID = T.ComponentID
        AND UPPER(C.Name) = UPPER(@viewname)
        AND T.VTypeID = 1001  -- vtypeid of root object

    /* 
     * string2 is the 'licensed icd agents'
     * For bogus (non-numeric) values, count 1
     */
    SELECT @agentCount = SUM(CASE WHEN (O.String2 LIKE '[%0-9%]') THEN convert(int, O.String2) ELSE 1 END) 
    FROM dbo.ObjectType T, dbo.Object O
    WHERE T.Name = @typename          
        AND T.TypeID = O.TypeID
        AND O.Status & 0x08000000 = 0

    -- SUM for ICD returns NULL if no objects
    IF @agentCount IS NULL select @agentCount = 0

RETURN 0


GO


