IF OBJECT_ID ( 'dbo.TypeDump', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[TypeDump]
GO


CREATE PROCEDURE [dbo].[TypeDump]
	@file varchar(255)
WITH ENCRYPTION
AS


IF (@file IS NULL) OR (@file = '')
BEGIN
  RAISERROR('TypeDump: invalid file',18,-1)
  RETURN -1
END
DUMP TABLE dbo.Component TO DISK = @file WITH INIT
IF (@@ERROR<>0)
BEGIN
  RAISERROR('TypeDump: failed to dump dbo.Component',18,-1)
  RETURN -1
END
DUMP TABLE dbo.ObjectType TO DISK = @file WITH NOINIT
IF (@@ERROR<>0)
BEGIN
  RAISERROR('TypeDump: failed to dump dbo.ObjectType',18,-1)
  RETURN -1
END
DUMP TABLE dbo.icon TO DISK = @file WITH NOINIT
IF (@@ERROR<>0)
BEGIN
  RAISERROR('TypeDump: failed to dump dbo.icon',18,-1)
  RETURN -1
END
RETURN 0


GO


