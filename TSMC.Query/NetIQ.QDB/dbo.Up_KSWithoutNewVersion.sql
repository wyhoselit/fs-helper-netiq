IF OBJECT_ID ( 'dbo.Up_KSWithoutNewVersion', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[Up_KSWithoutNewVersion]
GO


CREATE Procedure [dbo].[Up_KSWithoutNewVersion]
WITH ENCRYPTION
As

DECLARE @buildid varchar(20) 
SET NOCOUNT ON
SELECT  @buildid = '6.0'

SELECT Distinct KS=K.Name, 
       'Current BuildID' = BuildID
       From dbo.KS K (NOLOCK)
       Where SubString(BuildID,1,3) < @buildid
       and CHARINDEX('Report',K.Name) = 0     
       and CHARINDEX('SAP',K.Name)    = 0     

       and CHARINDEX(':',K.Name)      = 0     
       Order By 1
SET NOCOUNT OFF


GO


