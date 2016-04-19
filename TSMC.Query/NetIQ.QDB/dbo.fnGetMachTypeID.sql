IF OBJECT_ID ( 'dbo.fnGetMachTypeID', 'FN' ) IS NOT NULL
DROP FUNCTION [dbo].[fnGetMachTypeID]
GO


CREATE FUNCTION [dbo].[fnGetMachTypeID](@machtype int )
Returns int
WITH ENCRYPTION
AS
BEGIN
  Declare @typeid int


  SELECT @typeid=TypeID From [dbo].[fnListAllMachineType] (0) Where machtype = @machtype
  Return @typeid
End


GO


