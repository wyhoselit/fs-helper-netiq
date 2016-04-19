IF OBJECT_ID ( 'dbo.FetchKS_ObjectType', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchKS_ObjectType]
GO


CREATE PROCEDURE [dbo].[FetchKS_ObjectType]
	@umbrellaksid int,
	@versid int,
	@typeid int,
	
	@status int out
WITH ENCRYPTION
AS 
DECLARE @ksid int
SELECT @ksid = KSID
	FROM dbo.KS
	WHERE VirtualKSID = @umbrellaksid
	AND VersID = @versid
IF (@@ROWCOUNT <> 1)
BEGIN
  RAISERROR('FetchKSScript: invalid virtualksid %d, versid %d',18,-1,@umbrellaksid,@versid)
  RETURN -1
END

SELECT @status = Status
	FROM dbo.KS_ObjectType
	WHERE KSID = @ksid
	AND TypeID = @typeid
IF (@@ROWCOUNT <> 1)
BEGIN
  RAISERROR('FetchKSScript: invalid ksid %d, typeid %d',18,-1,@ksid,@typeid)
  RETURN -1
END

RETURN 0


GO


