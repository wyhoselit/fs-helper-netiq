USE [TWMQDB1118]
GO

DECLARE	@return_value int

EXEC	@return_value = [dbo].[FSPerformanceDaily] @startdaytime = '2008/11/4', @enddaytime = '2008/11/8'


GO
