IF OBJECT_ID ( 'dbo.ndFillGetFullPath', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[ndFillGetFullPath]
GO


CREATE PROCEDURE [dbo].[ndFillGetFullPath]
	@p_objpath1 varchar(255) out, @p_objpath2 varchar(255) out, 
	@p_objpath3 varchar(255) out, @p_objpath4 varchar(255) out, 
	@p_objpath5 varchar(255) out, @p_objpath6 varchar(255) out, 
	@p_objpath7 varchar(255) out, @xname varchar(128) 
WITH ENCRYPTION
AS

DECLARE @pathnum int, @len int

SELECT 	@p_objpath1 = ISNULL(@p_objpath1, ''), @p_objpath2 = ISNULL(@p_objpath2, ''), @p_objpath3 = ISNULL(@p_objpath3, ''), @p_objpath4 = ISNULL(@p_objpath4, ''),
	@p_objpath5 = ISNULL(@p_objpath5, ''), @p_objpath6 = ISNULL(@p_objpath6, ''), @p_objpath7 = ISNULL(@p_objpath7, '')

SELECT @pathnum = CASE 
		WHEN @p_objpath2 = '' THEN 1
		WHEN @p_objpath3 = '' THEN 2 
		WHEN @p_objpath4 = '' THEN 3 
		WHEN @p_objpath5 = '' THEN 4 
		WHEN @p_objpath6 = '' THEN 5 
		WHEN @p_objpath7 = '' THEN 6 
		ELSE 7
	END

IF @pathnum = 1  
BEGIN
	SELECT @len = LEN(@p_objpath1) + LEN(@xname) + 1 
	IF @len <= 255  
	BEGIN
		SELECT @p_objpath1 = LTRIM(RTRIM(@p_objpath1 + ':' + @xname))
		GOTO done
	END
	ELSE
		GOTO path2
END
IF @pathnum = 2  
BEGIN
path2:
	SELECT @len = LEN(@p_objpath2) + LEN(@xname) + 1 
	IF @len <= 255  
	BEGIN
		SELECT @p_objpath2 = LTRIM(RTRIM(@p_objpath2 + ':' + @xname))
		GOTO done
	END
	ELSE
		GOTO path3
END
IF @pathnum = 3  
BEGIN
path3:
	SELECT @len = LEN(@p_objpath3) + LEN(@xname) + 1 
	IF @len <= 255  
	BEGIN
		SELECT @p_objpath3 = LTRIM(RTRIM(@p_objpath3 + ':' + @xname))
		GOTO done
	END
	ELSE
		GOTO path4
END
IF @pathnum = 4  
BEGIN
path4:
	SELECT @len = LEN(@p_objpath4) + LEN(@xname) + 1 
	IF @len <= 255  
	BEGIN
		SELECT @p_objpath4 = LTRIM(RTRIM(@p_objpath4 + ':' + @xname))
		GOTO done
	END
	ELSE
		GOTO path5
END
IF @pathnum = 5  
BEGIN
path5:
	SELECT @len = LEN(@p_objpath5) + LEN(@xname) + 1 
	IF @len <= 255  
	BEGIN
		SELECT @p_objpath5 = LTRIM(RTRIM(@p_objpath5 + ':' + @xname))
		GOTO done
	END
	ELSE
		GOTO path6
END
IF @pathnum = 6  
BEGIN
path6:
	SELECT @len = LEN(@p_objpath6) + LEN(@xname) + 1 
	IF @len <= 255  
	BEGIN
		SELECT @p_objpath6 = LTRIM(RTRIM(@p_objpath6 + ':' + @xname))
		GOTO done
	END
END

SELECT @len = LEN(@p_objpath7) + LEN(@xname) + 1 
IF @len <= 255  
	SELECT @p_objpath7 = LTRIM(RTRIM(@p_objpath7 + ':' + @xname))
ELSE

	SELECT @p_objpath7 = @xname
done:
RETURN 0


GO


