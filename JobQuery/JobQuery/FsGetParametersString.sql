-- ================================================
-- Template generated from Template Explorer using:
-- Create Scalar Function (New Menu).SQL
--
-- Use the Specify Values for Template Parameters 
-- command (Ctrl-Shift-M) to fill in the parameter 
-- values below.
--
-- This block of comments will not be included in
-- the definition of the function.
-- ================================================
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		<Slowhand,,Name>
-- Create date: <Create Date, ,>
-- Description:	<Description, ,>
-- =============================================
IF OBJECT_ID('dbo.FsGetParametersString') IS NOT NULL
  DROP FUNCTION FsGetParametersString
GO

CREATE FUNCTION FsGetParametersString 
(
	-- Add the parameters for the function here
	@xmlstring nvarchar(max) ,
	@filter nvarchar(max)
)
RETURNS nvarchar(max)
AS
BEGIN


declare @xml xml

set @xml = @xmlstring
----https://stackoverflow.com/questions/3989395/convert-xml-to-table-sql-server
--select Name= Tab.Col.value('(Desc)[1]','nvarchar(1000)'),Value=  Tab.Col.value('(Value)[1]','nvarchar(1000)')
--from
--    @xml.nodes('/Parameter/Param') Tab(Col)
--	where  Tab.Col.value('(Value)[1]','nvarchar(1000)') is not null

DECLARE @result nvarchar(max)
SET @result = ''
select @result = @result + Tab.Col.value('@name[1]','nvarchar(1000)') +N'('+ Tab.Col.value('(Desc)[1]','nvarchar(1000)') +N')='+ Tab.Col.value('(Value)[1]','nvarchar(1000)') +N';\n<BR>'
from
    @xml.nodes('/Parameter/Param') Tab(Col)
	where Tab.Col.value('(Value)[1]','nvarchar(1000)') is not null
		and Tab.Col.value('@name[1]','nvarchar(1000)') like CONCAT('%',@filter,'%')


	-- Return the result of the function
	RETURN @result
	
    --  Configure access rights
    --GRANT EXECUTE on dbo.xxx TO StoredProcedureUser
END
GO

