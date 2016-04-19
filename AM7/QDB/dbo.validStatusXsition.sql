IF OBJECT_ID ( 'dbo.validStatusXsition', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[validStatusXsition]
GO


CREATE PROCEDURE [dbo].[validStatusXsition]
	@oldstatus int, @newstatus int
WITH ENCRYPTION
AS

IF  
   (((@oldstatus & 0xFF = 2) OR (@oldstatus & 0xFF = 0)) AND @newstatus&0xFF = 1)


or ((@oldstatus & 0xFF = 1) AND (@newstatus&0xFF = 1) AND (@oldstatus&0x00000600<> @newstatus&0x00000600))


or ((@oldstatus&0xFF = 0 OR @oldstatus&0xFF = 4) AND @newstatus=2) 


or ((@oldstatus&0xFF = 1 OR @oldstatus&0xFF = 8) AND @newstatus = 4)


or (@oldstatus&0xFF = 8 AND @newstatus&0xFF  = 1)

 
or ((@oldstatus&0xFF<=8 OR @oldstatus&0xFF=64 OR @oldstatus&0xFF=128) AND @newstatus=128)


or (@oldstatus&0xFF=2 AND @newstatus=4)
return 0
else return -1


GO


