



IF NOT EXISTS (SELECT * FROM sysobjects WHERE type = 'V' AND name = 'GetNewID')

	BEGIN

		EXECUTE ('CREATE VIEW dbo.[GetNewID] AS RETURN 1')

	END

GO



ALTER VIEW dbo.[GetNewID]

AS

SELECT NewId() AS [NewID]

GO



SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

-- =============================================

-- Author:		Slowhand

-- Create date: 2015/4/10

-- Description:	return random top table

-- =============================================

IF NOT EXISTS (SELECT * FROM sysobjects WHERE type = 'TF' AND name = 'TOPNSample')

	BEGIN

		EXECUTE ('CREATE FUNCTION dbo.[GetNewID] AS RETURN 1')

	END

GO



ALTER FUNCTION [TOPNSample]

(	

	-- Add the parameters for the function here

	@samplenumber int =100, 

	@title nvarchar(10) = 'Server-'

)

RETURNS  @rtnTable TABLE 

(

	[ROWID] int,

	[Server] nvarchar(100),

	[PercentValue] decimal,

	[LargeValue] decimal,

	[BinaryValue] tinyint,

	[DateTime] datetime

)

AS

BEGIN

	if @samplenumber < 1 

		set @samplenumber = 1

	

	Declare @TOPN TABLE

	(

	[Server] nvarchar(100),

	[PercentValue] decimal,

	[LargeValue] decimal,

	[BinaryValue] tinyint

	)



	declare @i int;

		set @i = 0

		while @i < @samplenumber

		begin

		  set @i = @i + 1

		 insert into @TOPN

	 		SELECT

		@title+SUBSTRING(CONVERT(varchar(40), (select newid from GetNewID) ),0,LEN(@samplenumber)+3) ,

		ABS(CAST(CAST((select newid from GetNewID) AS VARBINARY) AS int)) % 100,

		ABS(CAST(CAST((select newid from GetNewID) AS VARBINARY) AS int)) %100000000,

		case ( CAST(CAST((select newid from GetNewID) AS VARBINARY) AS int) % 2) when 0  then 0 else 1 end

		end

	insert into @rtnTable

		select ROW=ROW_NUMBER() over(ORDER BY server) , * ,GETDATE() from @TOPN

	RETURN 

END



GO