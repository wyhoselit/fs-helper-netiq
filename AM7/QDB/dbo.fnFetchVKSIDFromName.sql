IF OBJECT_ID ( 'dbo.fnFetchVKSIDFromName', 'FN' ) IS NOT NULL
DROP FUNCTION [dbo].[fnFetchVKSIDFromName]
GO


CREATE FUNCTION dbo.[fnFetchVKSIDFromName] (@ksname varchar(256))
RETURNS int
WITH ENCRYPTION
AS
BEGIN

DECLARE @vksid int

SELECT @vksid = VirtualKSID 
    FROM dbo.VirtualKS 
    WHERE UPPER(Name) =  UPPER(@ksname)
RETURN @vksid
END


GO


