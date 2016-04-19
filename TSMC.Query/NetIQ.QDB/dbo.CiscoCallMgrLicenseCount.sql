IF OBJECT_ID ( 'dbo.CiscoCallMgrLicenseCount', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CiscoCallMgrLicenseCount]
GO


CREATE PROCEDURE dbo.CiscoCallMgrLicenseCount
	@lviewname	varchar(20),
	@agentCount int output /* @agentCount returns number of CM licenses used. */
WITH ENCRYPTION
AS

    -- ENG189173:  Removed CiscoCME phone count from this routine.  We will count
    --             these later on in the licensesproc_CiscoCallMgr routine.

    -- CiscoCallMgr
    -- String6 is the 'device license count'
    -- for bogus (non-numeric) values, count 1
    SELECT @agentCount = SUM(CASE WHEN (O.String6 LIKE '[%0-9%]') THEN convert(int, O.String6) ELSE 1 END) 
    FROM dbo.ObjectType T (NOLOCK), dbo.Object O (NOLOCK)
    WHERE T.Name = 'CCM_Module'          
        AND T.TypeID = O.TypeID
        AND O.Status & 0x08000000 = 0

    IF @agentCount IS NULL SELECT @agentCount = 0

RETURN 0


GO


