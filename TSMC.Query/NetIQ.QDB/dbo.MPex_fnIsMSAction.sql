IF OBJECT_ID ( 'dbo.MPex_fnIsMSAction', 'FN' ) IS NOT NULL
DROP FUNCTION [dbo].[MPex_fnIsMSAction]
GO


CREATE FUNCTION [dbo].[MPex_fnIsMSAction](@actionkp varchar(256),@jobid int)
RETURNS int
WITH ENCRYPTION
AS
BEGIN
DECLARE @ret int,@propid int,@actloc int
SELECT @ret = 0
SELECT @propid = PropID from dbo.ActionTmpl WHERE ActionName = @actionkp AND OwnerJobID = @jobid
IF (@propid IS NOT NULL)
BEGIN
	SELECT @actloc = ReservedInteger1 from dbo.Props where PropID = @propid
	IF (@actloc = 1)
		SELECT @ret = 1
	ELSE
		SELECT @ret = 0
END
RETURN @ret
END


GO


