IF OBJECT_ID ( 'dbo.UpdateEventCountEx', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateEventCountEx]
GO


CREATE PROCEDURE [dbo].[UpdateEventCountEx]
	@objid int,
	@severity int,
	@amt int
WITH ENCRYPTION
AS
DECLARE @rc int, @Id int, @stime int, @pidx int
exec master..nqp_sp_try 'UpdateEventCountEx', @pidx output, @stime output

SELECT @Id =
	CASE	WHEN (SELECT val FROM dbo.GlobalPref WHERE id=5) <= @severity AND @severity <= (SELECT val FROM dbo.GlobalPref WHERE id=6) THEN 1
	WHEN (SELECT val FROM dbo.GlobalPref WHERE id=7) <= @severity AND @severity <= (SELECT val FROM dbo.GlobalPref WHERE id=8) THEN 2
	WHEN (SELECT val FROM dbo.GlobalPref WHERE id=9) <= @severity AND @severity <= (SELECT val FROM dbo.GlobalPref WHERE id=10) THEN 3
	WHEN (SELECT val FROM dbo.GlobalPref WHERE id=11) <= @severity AND @severity <= (SELECT val FROM dbo.GlobalPref WHERE id=12) THEN 4 
	ELSE 1 
	END
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('UpdateEventCountEx: failed SELECT @Id',18,-1)
	RETURN -1
END
EXEC @rc = dbo.UpdateEventCount @objid, @Id, @amt
IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('UpdateEventCountEx: failed dbo.UpdateEventCount with objid %u',18,-1,@objid)
	RETURN -1
END



exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


