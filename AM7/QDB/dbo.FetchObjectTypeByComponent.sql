IF OBJECT_ID ( 'dbo.FetchObjectTypeByComponent', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchObjectTypeByComponent]
GO


CREATE PROCEDURE [dbo].[FetchObjectTypeByComponent]
	@componentname varchar(128) = NULL
WITH ENCRYPTION
AS
IF (@componentname IS NULL)
  SELECT TypeID,Name,IconID,ComponentID,VTypeID,Header1,Header2,Header3,Header4,Header5,Header6,Header7,Header8
    FROM dbo.ObjectType ORDER BY TypeID
ELSE
BEGIN
  DECLARE @componentid int
  SELECT @componentid=ComponentID FROM dbo.Component WHERE Name=@componentname
  IF (@@ROWCOUNT<>1)
  BEGIN
    RAISERROR('FetchObjectTypeByComponent: invalid component name %s',18,-1,@componentname)
    RETURN -1
  END
  SELECT TypeID,Name,IconID,ComponentID,VTypeID,Header1,Header2,Header3,Header4,Header5,Header6,Header7,Header8
    FROM dbo.ObjectType
    WHERE ComponentID=@componentid
    ORDER BY VTypeID
END
RETURN 0


GO


