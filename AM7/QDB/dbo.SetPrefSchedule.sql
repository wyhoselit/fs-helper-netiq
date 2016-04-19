IF OBJECT_ID ( 'dbo.SetPrefSchedule', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[SetPrefSchedule]
GO


CREATE PROCEDURE [dbo].[SetPrefSchedule]
	@workhoursun int, @workhourmon int, @workhourtue int, 
	@workhourwed int, @workhourthu int, @workhourfri int,
	@workhoursat int,

	@nonworkhoursun int, @nonworkhourmon int, @nonworkhourtue int,
	@nonworkhourwed int, @nonworkhourthu int, @nonworkhourfri int,
	@nonworkhoursat int,

	@weekdaysun int, @weekdaymon int, @weekdaytue int,
	@weekdaywed int, @weekdaythu int, @weekdayfri int,
	@weekdaysat int,

	@weekendsun int, @weekendmon int, @weekendtue int,
	@weekendwed int, @weekendthu int, @weekendfri int,
	@weekendsat int,

	@c1sun int, @c1mon int, @c1tue int, @c1wed int, @c1thu int, @c1fri int,	@c1sat int,
	@c2sun int, @c2mon int, @c2tue int, @c2wed int, @c2thu int, @c2fri int,	@c2sat int,
	@c3sun int, @c3mon int, @c3tue int, @c3wed int, @c3thu int, @c3fri int,	@c3sat int,
	@c4sun int, @c4mon int, @c4tue int, @c4wed int, @c4thu int, @c4fri int,	@c4sat int,
	@c5sun int, @c5mon int, @c5tue int, @c5wed int, @c5thu int, @c5fri int,	@c5sat int,
	@c6sun int, @c6mon int, @c6tue int, @c6wed int, @c6thu int, @c6fri int,	@c6sat int,
	@c7sun int, @c7mon int, @c7tue int, @c7wed int, @c7thu int, @c7fri int,	@c7sat int,
	@c8sun int, @c8mon int, @c8tue int, @c8wed int, @c8thu int, @c8fri int,	@c8sat int,
	@c9sun int, @c9mon int, @c9tue int, @c9wed int, @c9thu int, @c9fri int,	@c9sat int,
	@c10sun int, @c10mon int, @c10tue int, @c10wed int, @c10thu int, @c10fri int,@c10sat int,
	@c11sun int, @c11mon int, @c11tue int, @c11wed int, @c11thu int, @c11fri int,@c11sat int,
	@c12sun int, @c12mon int, @c12tue int, @c12wed int, @c12thu int, @c12fri int,@c12sat int,
	@c13sun int, @c13mon int, @c13tue int, @c13wed int, @c13thu int, @c13fri int,@c13sat int,
	@c14sun int, @c14mon int, @c14tue int, @c14wed int, @c14thu int, @c14fri int,@c14sat int,
	@c15sun int, @c15mon int, @c15tue int, @c15wed int, @c15thu int, @c15fri int,@c15sat int

WITH ENCRYPTION
AS

UPDATE dbo.GlobalPref SET val = @workhoursun WHERE id = 36
IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
BEGIN
  RAISERROR('SetPrefSchedule: invalid WorkHourSunday %d',18,-1,@workhoursun)
  RETURN -1 
END

UPDATE dbo.GlobalPref SET val = @workhourmon WHERE id = 37
IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
BEGIN
  RAISERROR('SetPrefSchedule: invalid WorkHourMonday %d',18,-1,@workhourmon)
  RETURN -1 
END

UPDATE dbo.GlobalPref SET val = @workhourtue WHERE id = 38
IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
BEGIN
  RAISERROR('SetPrefSchedule: invalid WorkHourTuesday %d',18,-1,@workhourtue)
  RETURN -1 
END

UPDATE dbo.GlobalPref SET val = @workhourwed WHERE id = 39
IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
BEGIN
  RAISERROR('SetPrefSchedule: invalid WorkHourWednesday %d',18,-1,@workhourwed)
  RETURN -1 
END

UPDATE dbo.GlobalPref SET val = @workhourthu WHERE id = 40
IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
BEGIN
  RAISERROR('SetPrefSchedule: invalid WorkHourThursday %d',18,-1,@workhourthu)
  RETURN -1 
END

UPDATE dbo.GlobalPref SET val = @workhourfri WHERE id = 41
IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
BEGIN
  RAISERROR('SetPrefSchedule: invalid WorkHourFriday %d',18,-1,@workhourfri)
  RETURN -1 
END

UPDATE dbo.GlobalPref SET val = @workhoursat WHERE id = 42
IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
BEGIN
  RAISERROR('SetPrefSchedule: invalid WorkHourSaturday %d',18,-1,@workhoursat)
  RETURN -1 
END


UPDATE dbo.GlobalPref SET val = @nonworkhoursun WHERE id = 43
IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
BEGIN
  RAISERROR('SetPrefSchedule: invalid NonWorkHourSunday %d',18,-1,@nonworkhoursun)
  RETURN -1 
END

UPDATE dbo.GlobalPref SET val = @nonworkhourmon WHERE id = 44
IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
BEGIN
  RAISERROR('SetPrefSchedule: invalid NonWorkHourMonday %d',18,-1,@nonworkhourmon)
  RETURN -1 
END

UPDATE dbo.GlobalPref SET val = @nonworkhourtue WHERE id = 45
IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
BEGIN
  RAISERROR('SetPrefSchedule: invalid NonWorkHourTuesday %d',18,-1,@nonworkhourtue)
  RETURN -1 
END

UPDATE dbo.GlobalPref SET val = @nonworkhourwed WHERE id = 46
IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
BEGIN
  RAISERROR('SetPrefSchedule: invalid NonWorkHourWednesday %d',18,-1,@nonworkhourwed)
  RETURN -1 
END

UPDATE dbo.GlobalPref SET val = @nonworkhourthu WHERE id = 47
IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
BEGIN
  RAISERROR('SetPrefSchedule: invalid NonWorkHourThursday %d',18,-1,@nonworkhourthu)
  RETURN -1 
END

UPDATE dbo.GlobalPref SET val = @nonworkhourfri WHERE id = 48
IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
BEGIN
  RAISERROR('SetPrefSchedule: invalid NonWorkHourFriday %d',18,-1,@nonworkhourfri)
  RETURN -1 
END

UPDATE dbo.GlobalPref SET val = @nonworkhoursat WHERE id = 49
IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
BEGIN
  RAISERROR('SetPrefSchedule: invalid NonWorkHourSaturday %d',18,-1,@nonworkhoursat)
  RETURN -1 
END


UPDATE dbo.GlobalPref SET val = @weekdaysun WHERE id = 50
IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
BEGIN
  RAISERROR('SetPrefSchedule: invalid WeekdaySunday %d',18,-1,@weekdaysun)
  RETURN -1 
END

UPDATE dbo.GlobalPref SET val = @weekdaymon WHERE id = 51
IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
BEGIN
  RAISERROR('SetPrefSchedule: invalid WeekdayMonday %d',18,-1,@weekdaymon)
  RETURN -1 
END

UPDATE dbo.GlobalPref SET val = @weekdaytue WHERE id = 52
IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
BEGIN
  RAISERROR('SetPrefSchedule: invalid WeekdayTuesday %d',18,-1,@weekdaytue)
  RETURN -1 
END

UPDATE dbo.GlobalPref SET val = @weekdaywed WHERE id = 53
IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
BEGIN
  RAISERROR('SetPrefSchedule: invalid WeekdayWednesday %d',18,-1,@weekdaywed)
  RETURN -1 
END

UPDATE dbo.GlobalPref SET val = @weekdaythu WHERE id = 54
IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
BEGIN
  RAISERROR('SetPrefSchedule: invalid WeekdayThursday %d',18,-1,@weekdaythu)
  RETURN -1 
END

UPDATE dbo.GlobalPref SET val = @weekdayfri WHERE id = 55
IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
BEGIN
  RAISERROR('SetPrefSchedule: invalid WeekdayFriday %d',18,-1,@weekdayfri)
  RETURN -1 
END

UPDATE dbo.GlobalPref SET val = @weekdaysat WHERE id = 56
IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
BEGIN
  RAISERROR('SetPrefSchedule: invalid WeekdaySaturday %d',18,-1,@weekdaysat)
  RETURN -1 
END


UPDATE dbo.GlobalPref SET val = @weekendsun WHERE id = 57
IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
BEGIN
  RAISERROR('SetPrefSchedule: invalid WeekendSunday %d',18,-1,@weekendsun)
  RETURN -1 
END

UPDATE dbo.GlobalPref SET val = @weekendmon WHERE id = 58
IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
BEGIN
  RAISERROR('SetPrefSchedule: invalid WeekendMonday %d',18,-1,@weekendmon)
  RETURN -1 
END

UPDATE dbo.GlobalPref SET val = @weekendtue WHERE id = 59
IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
BEGIN
  RAISERROR('SetPrefSchedule: invalid WeekendTuesday %d',18,-1,@weekendtue)
  RETURN -1 
END

UPDATE dbo.GlobalPref SET val = @weekendwed WHERE id = 60
IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
BEGIN
  RAISERROR('SetPrefSchedule: invalid WeekendWednesday %d',18,-1,@weekendwed)
  RETURN -1 
END

UPDATE dbo.GlobalPref SET val = @weekendthu WHERE id = 61
IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
BEGIN
  RAISERROR('SetPrefSchedule: invalid WeekendThursday %d',18,-1,@weekendthu)
  RETURN -1 
END

UPDATE dbo.GlobalPref SET val = @weekendfri WHERE id = 62
IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
BEGIN
  RAISERROR('SetPrefSchedule: invalid WeekendFriday %d',18,-1,@weekendfri)
  RETURN -1
END

UPDATE dbo.GlobalPref SET val = @weekendsat WHERE id = 63
IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
BEGIN
  RAISERROR('SetPrefSchedule: invalid WeekendSaturday %d',18,-1,@weekendsat)
  RETURN -1 
END


UPDATE dbo.CustomActionSchedule
   SET val0 = @c1sun, val1 = @c1mon, val2 = @c1tue, val3 = @c1wed,
	   val4 = @c1thu, val5 = @c1fri, val6 = @c1sat
 WHERE id = 6
IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
BEGIN
  RAISERROR('SetPrefSchedule: invalid Custom1 %d, %d, %d, %d, %d, %d, %d',18,-1,@c1sun, @c1mon, @c1tue, @c1wed, @c1thu, @c1fri, @c1sat)
  RETURN -1 
END


UPDATE dbo.CustomActionSchedule
   SET val0 = @c2sun, val1 = @c2mon, val2 = @c2tue, val3 = @c2wed,
	   val4 = @c2thu, val5 = @c2fri, val6 = @c2sat
 WHERE id = 7
IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
BEGIN
  RAISERROR('SetPrefSchedule: invalid Custom2 %d, %d, %d, %d, %d, %d, %d',18,-1,@c2sun, @c2mon, @c2tue, @c2wed, @c2thu, @c2fri, @c2sat)
  RETURN -1 
END


UPDATE dbo.CustomActionSchedule
   SET val0 = @c3sun, val1 = @c3mon, val2 = @c3tue, val3 = @c3wed,
	   val4 = @c3thu, val5 = @c3fri, val6 = @c3sat
 WHERE id = 8
IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
BEGIN
  RAISERROR('SetPrefSchedule: invalid Custom3 %d, %d, %d, %d, %d, %d, %d',18,-1,@c3sun, @c3mon, @c3tue, @c3wed, @c3thu, @c3fri, @c3sat)
  RETURN -1 
END


UPDATE dbo.CustomActionSchedule
   SET val0 = @c4sun, val1 = @c4mon, val2 = @c4tue, val3 = @c4wed,
	   val4 = @c4thu, val5 = @c4fri, val6 = @c4sat
 WHERE id = 9
IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
BEGIN
  RAISERROR('SetPrefSchedule: invalid Custom4 %d, %d, %d, %d, %d, %d, %d',18,-1,@c4sun, @c4mon, @c4tue, @c4wed, @c4thu, @c4fri, @c4sat)
  RETURN -1 
END


UPDATE dbo.CustomActionSchedule
   SET val0 = @c5sun, val1 = @c5mon, val2 = @c5tue, val3 = @c5wed,
	   val4 = @c5thu, val5 = @c5fri, val6 = @c5sat
 WHERE id = 10
IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
BEGIN
  RAISERROR('SetPrefSchedule: invalid Custom5 %d, %d, %d, %d, %d, %d, %d',18,-1,@c5sun, @c5mon, @c5tue, @c5wed, @c5thu, @c5fri, @c5sat)
  RETURN -1 
END


UPDATE dbo.CustomActionSchedule
   SET val0 = @c6sun, val1 = @c6mon, val2 = @c6tue, val3 = @c6wed,
	   val4 = @c6thu, val5 = @c6fri, val6 = @c6sat
 WHERE id = 11
IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
BEGIN
  RAISERROR('SetPrefSchedule: invalid Custom6 %d, %d, %d, %d, %d, %d, %d',18,-1,@c6sun, @c6mon, @c6tue, @c6wed, @c6thu, @c6fri, @c6sat)
  RETURN -1 
END


UPDATE dbo.CustomActionSchedule
   SET val0 = @c7sun, val1 = @c7mon, val2 = @c7tue, val3 = @c7wed,
	   val4 = @c7thu, val5 = @c7fri, val6 = @c7sat
 WHERE id = 12
IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
BEGIN
  RAISERROR('SetPrefSchedule: invalid Custom7 %d, %d, %d, %d, %d, %d, %d',18,-1,@c7sun, @c7mon, @c7tue, @c7wed, @c7thu, @c7fri, @c7sat)
  RETURN -1 
END


UPDATE dbo.CustomActionSchedule
   SET val0 = @c8sun, val1 = @c8mon, val2 = @c8tue, val3 = @c8wed,
	   val4 = @c8thu, val5 = @c8fri, val6 = @c8sat
 WHERE id = 13
IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
BEGIN
  RAISERROR('SetPrefSchedule: invalid Custom8 %d, %d, %d, %d, %d, %d, %d',18,-1,@c8sun, @c8mon, @c8tue, @c8wed, @c8thu, @c8fri, @c8sat)
  RETURN -1 
END


UPDATE dbo.CustomActionSchedule
   SET val0 = @c9sun, val1 = @c9mon, val2 = @c9tue, val3 = @c9wed,
	   val4 = @c9thu, val5 = @c9fri, val6 = @c9sat
 WHERE id = 14
IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
BEGIN
  RAISERROR('SetPrefSchedule: invalid Custom9 %d, %d, %d, %d, %d, %d, %d',18,-1,@c9sun, @c9mon, @c9tue, @c9wed, @c9thu, @c9fri, @c9sat)
  RETURN -1 
END


UPDATE dbo.CustomActionSchedule
   SET val0 = @c10sun, val1 = @c10mon, val2 = @c10tue, val3 = @c10wed,
	   val4 = @c10thu, val5 = @c10fri, val6 = @c10sat
 WHERE id = 15
IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
BEGIN
  RAISERROR('SetPrefSchedule: invalid Custom10 %d, %d, %d, %d, %d, %d, %d',18,-1,@c10sun, @c10mon, @c10tue, @c10wed, @c10thu, @c10fri, @c10sat)
  RETURN -1 
END


UPDATE dbo.CustomActionSchedule
   SET val0 = @c11sun, val1 = @c11mon, val2 = @c11tue, val3 = @c11wed,
	   val4 = @c11thu, val5 = @c11fri, val6 = @c11sat
 WHERE id = 16
IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
BEGIN
  RAISERROR('SetPrefSchedule: invalid Custom1 %d, %d, %d, %d, %d, %d, %d',18,-1,@c11sun, @c11mon, @c11tue, @c11wed, @c11thu, @c11fri, @c11sat)
  RETURN -1 
END


UPDATE dbo.CustomActionSchedule
   SET val0 = @c12sun, val1 = @c12mon, val2 = @c12tue, val3 = @c12wed,
	   val4 = @c12thu, val5 = @c12fri, val6 = @c12sat
 WHERE id = 17
IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
BEGIN
  RAISERROR('SetPrefSchedule: invalid Custom1 %d, %d, %d, %d, %d, %d, %d',18,-1,@c12sun, @c12mon, @c12tue, @c12wed, @c12thu, @c12fri, @c12sat)
  RETURN -1 
END


UPDATE dbo.CustomActionSchedule
   SET val0 = @c13sun, val1 = @c13mon, val2 = @c13tue, val3 = @c13wed,
	   val4 = @c13thu, val5 = @c13fri, val6 = @c13sat
 WHERE id = 18
IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
BEGIN
  RAISERROR('SetPrefSchedule: invalid Custom13 %d, %d, %d, %d, %d, %d, %d',18,-1,@c13sun, @c13mon, @c13tue, @c13wed, @c13thu, @c13fri, @c13sat)
  RETURN -1 
END


UPDATE dbo.CustomActionSchedule
   SET val0 = @c14sun, val1 = @c14mon, val2 = @c14tue, val3 = @c14wed,
	   val4 = @c14thu, val5 = @c14fri, val6 = @c14sat
 WHERE id = 19
IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
BEGIN
  RAISERROR('SetPrefSchedule: invalid Custom14 %d, %d, %d, %d, %d, %d, %d',18,-1,@c14sun, @c14mon, @c14tue, @c14wed, @c14thu, @c14fri, @c14sat)
  RETURN -1 
END


UPDATE dbo.CustomActionSchedule
   SET val0 = @c15sun, val1 = @c15mon, val2 = @c15tue, val3 = @c15wed,
	   val4 = @c15thu, val5 = @c15fri, val6 = @c15sat
 WHERE id = 20
IF (@@ERROR<>0 OR @@ROWCOUNT <> 1)
BEGIN
  RAISERROR('SetPrefSchedule: invalid Custom15 %d, %d, %d, %d, %d, %d, %d',18,-1,@c15sun, @c15mon, @c15tue, @c15wed, @c15thu, @c15fri, @c15sat)
  RETURN -1 
END

RETURN 0


GO


