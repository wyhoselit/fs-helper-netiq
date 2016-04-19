IF OBJECT_ID ( 'dbo.WebViewData', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[WebViewData]
GO


CREATE PROCEDURE [dbo].[WebViewData]
		@modificationtime int
WITH ENCRYPTION
AS
SET NOCOUNT ON
SELECT	'Data Source' = D.DataID,
		'Job No.' = D.JobID,
		'Reporting Machine' = O.Name,
        D.Legend,
		'Time Collected' = DATEADD(second,A.Time,'dec 31 1969 16:00:00'),
		'Value' = STR(ROUND(A.Value,3),8,2)
		
		
		
		
		
    FROM dbo.DataHeader D, dbo.Data A  (TABLOCK)
, dbo.Object O
    WHERE D.DataID = A.DataID AND
	  D.MCMachineObjID = O.ObjID AND 
	  D.ModificationTime > @modificationtime


GO


