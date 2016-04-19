IF OBJECT_ID ( 'dbo.RestartErrJob', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[RestartErrJob]
GO


CREATE PROCEDURE [dbo].[RestartErrJob]
WITH ENCRYPTION
AS
UPDATE dbo.Job
  SET Status = ((Status&0xFFFFFF00)|2)
  WHERE (Status&0x080000FF) = 0x80


GO


