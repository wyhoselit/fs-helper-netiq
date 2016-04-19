IF OBJECT_ID ( 'dbo.SetPrefScheduleByType', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[SetPrefScheduleByType]
GO


CREATE PROCEDURE [dbo].[SetPrefScheduleByType]
	@type int, @id int,
	@sun int, @mon int, @tue int, @wed int, @thu int, @fri int, @sat int
WITH ENCRYPTION
AS

IF (@type = 1)	
BEGIN
	UPDATE dbo.GlobalPref SET val = @sun WHERE id = @id
	IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
	BEGIN
		RAISERROR('SetPrefScheduleByType: invalid Sunday hour %d',18,-1,@sun)
		RETURN -1 
	END

	UPDATE dbo.GlobalPref SET val = @mon WHERE id = @id+1
	IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
	BEGIN
		RAISERROR('SetPrefScheduleByType: invalid Monday hour %d',18,-1,@mon)
		RETURN -1 
	END

	UPDATE dbo.GlobalPref SET val = @tue WHERE id = @id+2
	IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
	BEGIN
		RAISERROR('SetPrefScheduleByType: invalid Tuesday hour %d',18,-1,@tue)
		RETURN -1 
	END

	UPDATE dbo.GlobalPref SET val = @wed WHERE id = @id+3
	IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
	BEGIN
		RAISERROR('SetPrefScheduleByType: invalid Wednesday hour %d',18,-1,@wed)
		RETURN -1 
	END

	UPDATE dbo.GlobalPref SET val = @thu WHERE id = @id+4
	IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
	BEGIN
		RAISERROR('SetPrefScheduleByType: invalid Thursday hour %d',18,-1,@thu)
		RETURN -1 
	END

	UPDATE dbo.GlobalPref SET val = @fri WHERE id = @id+5
	IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
	BEGIN
		RAISERROR('SetPrefScheduleByType: invalid Friday hour %d',18,-1,@fri)
		RETURN -1 
	END

	UPDATE dbo.GlobalPref SET val = @sat WHERE id = @id+6
	IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
	BEGIN
		RAISERROR('SetPrefScheduleByType: invalid Saturday hour %d',18,-1,@sat)
		RETURN -1 
	END
END
IF (@type = 2)
BEGIN
	UPDATE dbo.CustomActionSchedule 
	SET val0 = @sun, val1=@mon, val2=@tue, val3=@wed, val4=@thu, val5=@fri, val6=@sat
	WHERE id = @id
	IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
	BEGIN
		RAISERROR('SetPrefScheduleByType: invalid Custom Schedule %d',18,-1,@id)
		RETURN -1 
	END
END

RETURN 0


GO


