declare @Return nvarchar(1000)
declare @replacelist nvarchar(1000)
declare @p_Delimeter nvarchar(10)

set @replacelist = 'PingMachine ,(,)'
set @p_Delimeter = ','

set @Return = 'PingMachine (www.google.com)' -- @INPUT_STRING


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
	  print '@replacelist:' + @replacelist
	  print '@w_Length:' +@w_Length
	  print '@w_Delimeter_Len' + @w_Delimeter_Len

	WHILE @w_Continue = 1
	BEGIN
		SET @w_Delimeter_pos = CHARINDEX( @p_Delimeter
		,(SUBSTRING( @replacelist, @w_StartPos
		,((@w_Length - @w_StartPos) + @w_Delimeter_Len)))
      )
	  print '@w_Delimeter_Len' + @w_Delimeter_Len

	  IF @w_Delimeter_pos > 0  -- delimeter(s) found, get the value
	  BEGIN
	   SET @w_tmp_txt = LTRIM(RTRIM( SUBSTRING( @replacelist, @w_StartPos 
        ,(@w_Delimeter_pos - 1)) ))
		
		SET @Return = REPLACE(@Return,@w_tmp_txt,'')
		
		print '@w_tmp_txt: ' + @w_tmp_txt 
		print 'Return: ' + @Return

		SET @w_StartPos = @w_Delimeter_pos + @w_StartPos + (@w_Delimeter_Len- 1)
		print '@w_StartPos' + @w_StartPos
	  END
	  ELSE -- No more delimeters, get last value
	  BEGIN
		SET @w_tmp_txt = LTRIM(RTRIM( SUBSTRING( @replacelist, @w_StartPos 
			  ,((@w_Length - @w_StartPos) + @w_Delimeter_Len)) ))
		
		SET @Return = REPLACE(@Return,@w_tmp_txt,'')
		print '@w_tmp_txt' + @w_tmp_txt 
		print 'Return' + @Return

	  END
	  SELECT @w_Continue = 0
	END

	print @Return
