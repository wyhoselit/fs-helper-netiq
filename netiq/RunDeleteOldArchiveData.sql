USE [QDB]
GO

DECLARE	@return_value int

EXEC	@return_value = [dbo].[DeleteOldArchiveData]
		@days = 90,
		@DataID = 0

SELECT	'Return Value' = @return_value

GO
