IF OBJECT_ID ( 'dbo.FetchDataDetaillong', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchDataDetaillong]
GO


CREATE  PROCEDURE dbo.FetchDataDetaillong
	@dataid int,
	@time int
WITH ENCRYPTION
AS

DECLARE 
@DataLength int, 
@SchemaLength int, 
@Ptrval binary(16), 
@TextPointerID int,
@DetaillongLength int,
@InitialText varchar(8000),
@AfterText varchar(8000),
@TextValidTest int


SET @DataLength = 0 
SET @SchemaLength = 0
SET @TextPointerID = 0
SET @TextValidTest = 0

SELECT 
@SchemaLength = CASE WHEN @SchemaLength < DATALENGTH(T.TextField) THEN DATALENGTH(T.TextField) ELSE @SchemaLength END, 
@DataLength = CASE WHEN  @DataLength < DATALENGTH(Detaillong) THEN DATALENGTH(Detaillong) ELSE @DataLength END,
@TextPointerID = T.TextPointerID 
FROM dbo.Data D(NOLOCK), dbo.TextPt T(NOLOCK), dbo.DataHeader DH(NOLOCK)
  WHERE D.DataID=@dataid 
    AND D.Time=@time
    AND DH.DataID=@dataid
    AND DH.SchemaXMLPt = T.TextPointerID
IF (@@ROWCOUNT=0)
BEGIN
	RAISERROR('FetchDataDetaillong: invalid dataid %d and/or time %d', 18, -1, @dataid, @time)
  	RETURN -1
END


IF(@TextPointerID = 0)
BEGIN
	SELECT D.Detaillong 
	  FROM dbo.Data D(NOLOCK), dbo.DataHeader DH(NOLOCK)
	  WHERE D.DataID=@dataid 
	    AND D.Time=@time
	    AND DH.DataID=@dataid
	IF (@@ROWCOUNT=0)
	BEGIN
  		RAISERROR('FetchDataDetaillong: invalid dataid %d and/or time %d', 18, -1, @dataid, @time)
  		RETURN -1
	END
END


IF(@SchemaLength <> 0 AND (@SchemaLength + @DataLength) > 8000 AND @TextPointerID <> 0) 
BEGIN
	CREATE TABLE #FetchDataDetaillong (IDEN int IDENTITY(1,1), DataID int, Tm int, TXT text)
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('FetchDataDetaillong: Creation of #FetchDataDetaillong table failed for dataid %d and/or time %d. Will not able to return Detaillong value', 18, -1, @dataid, @time)
  		RETURN -1
	END

	INSERT INTO #FetchDataDetaillong SELECT D.DataID,D.Time,D.Detaillong
	  FROM dbo.Data D(NOLOCK)
	  WHERE D.DataID=@dataid 
	    AND D.Time=@time
	IF (@@ERROR <> 0 OR @@ROWCOUNT = 0)
	BEGIN
		RAISERROR('FetchDataDetaillong: Insert into #FetchDataDetaillong table failed for dataid %d and/or time %d. Will not able to return Detaillong value', 18, -1, @dataid, @time)
  		RETURN -1
	END

	SELECT @Ptrval = TEXTPTR(TXT),@DetaillongLength=DataLength(TXT)
	   FROM #FetchDataDetaillong
	      WHERE DataID = @dataid AND Tm = @time
	SELECT @TextValidTest = TEXTVALID ('#FetchDataDetaillong.TXT', TEXTPTR(TXT)) 
		FROM #FetchDataDetaillong
	IF(@TextValidTest <> 1)
	BEGIN
		RAISERROR('FetchDataDetaillong: TextPointer to #FetchDataDetaillong is not valid for dataid %d and/or time %d. Will not able to return Detaillong value', 18, -1, @dataid, @time)
  		RETURN -1
	END
	SELECT @InitialText = SUBSTRING(T.TextField,1,PATINDEX('%</CDEF>%',T.TextField)+6)
	       ,@AfterText=SUBSTRING(T.TextField,PATINDEX('%</TABLE>%',T.TextField), DATALENGTH(T.TextField)-PATINDEX('%</TABLE>%',T.TextField)+5) 
	FROM TextPt T WHERE T.TextPointerID = @TextPointerID
	IF (@@ERROR <> 0 OR @@ROWCOUNT = 0)
	BEGIN
		RAISERROR('FetchDataDetaillong: selecting initial and trailing text TextPt failed for dataid %d and/or time %d. Will not able to return Detaillong value', 18, -1, @dataid, @time)
  		RETURN -1
	END

	UPDATETEXT #FetchDataDetaillong.TXT @Ptrval 0 0 @InitialText
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('FetchDataDetaillong: UPDATETEXT into #FetchDataDetaillong failed for initial text for dataid %d and/or time %d. Will not able to return Detaillong value', 18, -1, @dataid, @time)
  		RETURN -1
	END

	SELECT @DetaillongLength = DATALENGTH(@InitialText) + @DetaillongLength
	
	UPDATETEXT #FetchDataDetaillong.TXT @Ptrval @DetaillongLength 0 @AfterText
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('FetchDataDetaillong: UPDATETEXT into #FetchDataDetaillong failed for trailing text for dataid %d and/or time %d. Will not able to return Detaillong value', 18, -1, @dataid, @time)
  		RETURN -1
	END

	SELECT TXT FROM #FetchDataDetaillong
	IF(@@ROWCOUNT = 0)
	BEGIN
		RAISERROR('FetchDataDetaillong: invalid dataid %d and/or time %d', 18, -1, @dataid, @time)
	  	DROP TABLE #FetchDataDetaillong
		RETURN -1
	END
	DROP TABLE #FetchDataDetaillong

END
ELSE
BEGIN
	SELECT CASE WHEN (PATINDEX('%<EVENTDETAIL>%', D.Detaillong) = 0 AND PATINDEX('%<DATADETAIL>%', D.Detaillong) = 0
			AND (PATINDEX('%<EVENTDETAIL>%', T.TextField) <> 0 OR PATINDEX('%<DATADETAIL>%', T.TextField) <> 0 ))
		   THEN SUBSTRING(T.TextField,1,PATINDEX('%</CDEF>%',T.TextField)+6) + convert(varchar(8000),D.Detaillong) +
		  	SUBSTRING(T.TextField,PATINDEX('%</TABLE>%',T.TextField), DATALENGTH(T.TextField)-PATINDEX('%</TABLE>%',T.TextField)+5)
		   ELSE D.Detaillong END
	  FROM dbo.Data D(NOLOCK), dbo.TextPt T(NOLOCK), dbo.DataHeader DH(NOLOCK)
	  WHERE D.DataID=@dataid 
	    AND D.Time=@time
	    AND DH.DataID=@dataid
	    AND DH.SchemaXMLPt = T.TextPointerID
	IF (@@ROWCOUNT=0)
	BEGIN
  		RAISERROR('FetchDataDetaillong: invalid dataid %d and/or time %d', 18, -1, @dataid, @time)
  		RETURN -1
	END
END

	
RETURN 0



GO


