IF OBJECT_ID ( 'dbo.FetchAllViews', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchAllViews]
GO


CREATE PROCEDURE [dbo].[FetchAllViews]
	@modifiedtime int
WITH ENCRYPTION
AS
SET NOCOUNT ON
SELECT ViewID, Name, MapID, ModificationTime 
  FROM dbo.Views
  WHERE ModificationTime > @modifiedtime
  ORDER BY ViewID


GO


