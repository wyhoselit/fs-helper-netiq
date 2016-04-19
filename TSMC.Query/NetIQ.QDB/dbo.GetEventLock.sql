IF OBJECT_ID ( 'dbo.GetEventLock', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetEventLock]
GO


CREATE PROCEDURE [dbo].[GetEventLock]
WITH ENCRYPTION
AS
declare @a int
select @a=1 from dbo.EventLock(TABLOCKX)
IF (@@ERROR<>0)
	RETURN -1
RETURN 0


GO


