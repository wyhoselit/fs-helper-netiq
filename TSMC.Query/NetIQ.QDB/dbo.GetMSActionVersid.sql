IF OBJECT_ID ( 'dbo.GetMSActionVersid', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetMSActionVersid]
GO





CREATE PROCEDURE [dbo].[GetMSActionVersid]
	@childjobid int,
	@versid_action int output
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @versid_childjob int
SELECT @versid_childjob = VersID FROM dbo.Job 
	WHERE JobID = @childjobid
	AND ParentJobID IS NOT NULL
	AND Status & 0x08000000 = 0
IF (@@ERROR <> 0 OR @@ROWCOUNT = 0)
BEGIN
	RAISERROR('GetMSActionVersid: failed to select @versid_childjob',18,-1)
	RETURN -1
END
IF (@versid_childjob = 0x1 OR @versid_childjob = 0x2)
BEGIN
	SET @versid_action = @versid_childjob
END
ELSE IF (@versid_childjob = 0x4) 
BEGIN
	SET @versid_action = 0x2
END
ELSE
BEGIN
	RAISERROR('GetMSActionVersid: unexpected @versid_childjob %d',
		18,-1, @versid_childjob)
	RETURN -1
END

RETURN 0


GO


