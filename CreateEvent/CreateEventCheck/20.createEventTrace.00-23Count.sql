Declare @CheckDate  nvarchar(30) = '03/21/2018';
Declare @jobID  int = 20;


Select CONCAT(@CHeckDate,' ',Time) as Time, Count(*) as Total 
From(
SELECT  
	case 
		When TextData like '%2018 00:%' Then '00:'
		When TextData like '%2018 01:%' Then '01:'
		When TextData like '%2018 02:%' Then '02:'
		When TextData like '%2018 03:%' Then '03:'
		When TextData like '%2018 04:%' Then '04:'
		When TextData like '%2018 05:%' Then '05:'
		When TextData like '%2018 06:%' Then '06:'
		When TextData like '%2018 07:%' Then '07:'
		When TextData like '%2018 08:%' Then '08:'
		When TextData like '%2018 09:%' Then '09:'
		When TextData like '%2018 10:%' Then '10:'
		When TextData like '%2018 11:%' Then '11:'
		When TextData like '%2018 12:%' Then '12:'
		When TextData like '%2018 13:%' Then '13:'
		When TextData like '%2018 14:%' Then '14:'
		When TextData like '%2018 15:%' Then '15:'
		When TextData like '%2018 16:%' Then '16:'
		When TextData like '%2018 17:%' Then '17:'
		When TextData like '%2018 18:%' Then '18:'
		When TextData like '%2018 19:%' Then '19:'
		When TextData like '%2018 20:%' Then '20:'
		When TextData like '%2018 21:%' Then '21:'
		When TextData like '%2018 22:%' Then '22:'
		When TextData like '%2018 23:%' Then '23:'
		END As Time
  FROM [QDBCreateEventTrace].[dbo].[QDBCreateEventTest] WITH (NOLOCK)
    where 
	(
		TextData like CONCAT ('%@p2 output,',@jobID,'%', @CheckDate ,'%')
	 )
	) as TimeGroup
	Group by Time
	Order by Time