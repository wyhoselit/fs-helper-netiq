IF OBJECT_ID ( 'dbo.QDW_UpdateEndModTime', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[QDW_UpdateEndModTime]
GO


CREATE PROCEDURE [dbo].[QDW_UpdateEndModTime]
  @tabname varchar(255), 
  @mt int
WITH ENCRYPTION
AS


DECLARE @tabid int
SELECT @tabid = CASE @tabname 		WHEN 'Object' THEN 3 
					WHEN 'Event' THEN 2
					WHEN 'Job' THEN 1
					WHEN 'ArchiveDataHeader' THEN 886
					WHEN 'timezone' THEN 14
					WHEN 'ViewServerObject' THEN 887
					WHEN 'JobObject' THEN 12
					WHEN 'ViewHierarchy' THEN 16
					WHEN 'Component' THEN 888
					WHEN 'licensesum' THEN 889
					WHEN 'ObjectType' THEN 890
					WHEN 'Version' THEN 891
					WHEN 'Views' THEN 892
				ELSE 0
				END
UPDATE dbo.QDW_DTSModTime
 SET EndModTime = @mt
  FROM dbo.QDW_DTSModTime 
   WHERE tabid = @tabid

RETURN 0


GO


