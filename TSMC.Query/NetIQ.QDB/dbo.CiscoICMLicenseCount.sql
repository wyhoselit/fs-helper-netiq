IF OBJECT_ID ( 'dbo.CiscoICMLicenseCount', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CiscoICMLicenseCount]
GO

CREATE PROCEDURE dbo.CiscoICMLicenseCount
	@viewname 	varchar(20),
    @agentCount	int output /* @agentCount returns number of licenses used. */
WITH ENCRYPTION
AS
DECLARE @typename     varchar(40)

-- get the typename for this component/view
SELECT @typename = T.Name
FROM   dbo.Component C (NOLOCK),
       dbo.ObjectType T (NOLOCK)
WHERE  C.ComponentID = T.ComponentID
 AND UPPER(C.Name) = 'CISCOICM' 
 AND T.VTypeID = 1001  -- vtypeid of root object

SELECT @agentCount = SUM(maxagents)
FROM (select O.String4, MAX(CASE WHEN (O.String6 LIKE '[%0-9%]') THEN convert(int, O.String6) ELSE 1 END) As maxagents
	  FROM dbo.ObjectType T, dbo.Object O
WHERE T.Name = @typename          
 AND T.TypeID = O.TypeID
 AND O.Status & 0x08000000 = 0 GROUP BY O.String4) As q1

IF @agentCount IS NULL SELECT @agentCount = 0

RETURN 0


GO


