IF OBJECT_ID ( N'dbo.FSDB_Replace_All', N'FN' ) IS NOT NULL 
    DROP Function dbo.FSDB_Replace_All;
GO

SET QUOTED_IDENTIFIER OFF 
GO
SET ANSI_NULLS OFF 
GO

CREATE FUNCTION FSDB_Replace_All
(@INPUT_STRING nvarchar(1000),
 @replacelist varchar(8000),
 @p_Delimeter varchar(100) = ',' --default to comma delimited.
)
RETURNS nvarchar(1000)
AS
BEGIN
declare @Return nvarchar(1000)

set @Return = @INPUT_STRING


 DECLARE @w_Continue  int
  ,@w_StartPos  int
  ,@w_Length  int
  ,@w_Delimeter_pos int
  ,@w_tmp_txt   varchar(2000)
  ,@w_Delimeter_Len tinyint
   if len(@replacelist) = 0
	begin
	  SET  @w_Continue = 0 -- force early exit
	end 
	else
	 begin
		 -- parse the @replacelist
		 SET  @w_Continue = 1
		 SET @w_StartPos = 1
		 SET @replacelist = RTRIM( LTRIM( @replacelist))
		 SET @w_Length   = DATALENGTH( RTRIM( LTRIM( @replacelist)))
		 SET @w_Delimeter_Len = len(@p_Delimeter)
	  end
	WHILE @w_Continue = 1
	BEGIN
		SET @w_Delimeter_pos = CHARINDEX( @p_Delimeter
		,(SUBSTRING( @replacelist, @w_StartPos
		,((@w_Length - @w_StartPos) + @w_Delimeter_Len)))
      )
	  IF @w_Delimeter_pos > 0  -- delimeter(s) found, get the value
	  BEGIN
	   SET @w_tmp_txt = LTRIM(RTRIM( SUBSTRING( @replacelist, @w_StartPos 
        ,(@w_Delimeter_pos - 1)) ))
		SET @Return = REPLACE(@Return,@w_tmp_txt,'')
		
		SET @w_StartPos = @w_Delimeter_pos + @w_StartPos + (@w_Delimeter_Len- 1)

	  END
	  ELSE -- No more delimeters, get last value
	  BEGIN
		SET @w_tmp_txt = LTRIM(RTRIM( SUBSTRING( @replacelist, @w_StartPos 
			  ,((@w_Length - @w_StartPos) + @w_Delimeter_Len)) ))
		
		SET @Return = REPLACE(@Return,@w_tmp_txt,'')
		SELECT @w_Continue = 0
	  END
	END

--select @Return = REPLACE(@Return,txt_value,'') FROM FSDB_Parse2Table(@replacelist,',')
	set @Return = RTRIM(LTrim(@Return))
return @Return
END

