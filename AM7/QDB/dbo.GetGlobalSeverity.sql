IF OBJECT_ID ( 'dbo.GetGlobalSeverity', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetGlobalSeverity]
GO


CREATE PROCEDURE [dbo].[GetGlobalSeverity] 
	@c1min int output,
	@c1max int output, 
	@c2min int output, 
	@c2max int output, 
	@c3min int output,
	@c3max int output, 
	@c4min int output, 
	@c4max int output
WITH ENCRYPTION
AS
DECLARE @pidx int, @stime int, @idx int, @tmpval int

	DECLARE severity_cursor CURSOR FOR SELECT val FROM dbo.GlobalPref WHERE id BETWEEN 5 AND 12
	OPEN severity_cursor
	FETCH NEXT FROM severity_cursor INTO @tmpval
	SELECT @idx = 1
	WHILE (@@FETCH_STATUS=0)
	BEGIN
		IF (@idx = 1)
		  SELECT @c1min = @tmpval
		ELSE 
		IF (@idx = 2)
		  SELECT @c1max = @tmpval
		ELSE
		IF (@idx = 3)
		  SELECT @c2min = @tmpval
		ELSE
		IF (@idx = 4)
		  SELECT @c2max = @tmpval
		ELSE
		IF (@idx = 5)
		  SELECT @c3min = @tmpval
		ELSE
		IF (@idx = 6)
		  SELECT @c3max = @tmpval
		ELSE
		IF (@idx = 7)
		  SELECT @c4min = @tmpval
		ELSE
		IF (@idx = 8)
		  SELECT @c4max = @tmpval
		FETCH NEXT FROM severity_cursor INTO @tmpval
		SELECT @idx = @idx + 1
	END
	DEALLOCATE severity_cursor


GO


