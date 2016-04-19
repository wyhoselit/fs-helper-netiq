IF OBJECT_ID ( 'dbo.FetchDataDetail', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchDataDetail]
GO


CREATE PROCEDURE [dbo].[FetchDataDetail]
	@dataid int,
	@time int,
	@sdetail varchar(255) output,
	@ldetaillen int output,
	@schemaxmlpt int out,
	@schemaxmllen int out
WITH ENCRYPTION
AS

SELECT @sdetail=Detailshort, @ldetaillen=CASE WHEN NOT(Detailshort IS NULL) THEN 0 ELSE DATALENGTH(Detaillong) END
  FROM dbo.Data (NOLOCK)
  WHERE DataID=@dataid AND Time=@time
IF (@@ROWCOUNT=0)
BEGIN
  RAISERROR('FetchDataDetail: invalid dataid %d and/or time %d', 18, -1, @dataid, @time)
  RETURN -1
END

SELECT @schemaxmllen = 0, @schemaxmlpt = SchemaXMLPt FROM dbo.DataHeader (NOLOCK) 
WHERE DataID=@dataid AND Status & 0x08000000 = 0
IF (@@ROWCOUNT <> 1)
BEGIN
	RAISERROR('FetchDataDetail: invalid dataid %d',18,-1,@dataid)
	RETURN -1
END

IF (@schemaxmlpt <> -1 AND @schemaxmlpt IS NOT NULL)
BEGIN
	SELECT @schemaxmllen = ISNULL(DATALENGTH(TextField),0) FROM dbo.TextPt (NOLOCK) WHERE TextPointerID=@schemaxmlpt
	IF (@@ROWCOUNT <> 1)
	BEGIN
		RAISERROR('FetchDataDetail: invalid schemaxmlpt %d',18,-1,@schemaxmlpt)
		RETURN -1
	END
END		
RETURN 0


GO


