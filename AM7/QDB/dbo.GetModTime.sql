IF OBJECT_ID ( 'dbo.GetModTime', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetModTime]
GO


CREATE PROCEDURE [dbo].[GetModTime]
	@tabid int,
	@ins_upt int out,
	@del int out
WITH ENCRYPTION
AS
DECLARE @stime int, @pidx int, @ins_upt2 int, @del2 int

exec master..nqp_sp_try 'GetModTime', @pidx output, @stime output

IF (@tabid = 1000)
BEGIN
	
	SELECT @ins_upt=ins_upt, @del=del FROM dbo.modtime (NOLOCK) WHERE tabid=3
	IF (@@ROWCOUNT<>1)
	BEGIN
	  exec master..nqp_sp_error @pidx
	  RAISERROR('GetModTime: invalid tabid %d', 18, -1, @tabid)
	  RETURN -1
	END
	exec master..nqp_sp_done @pidx, @stime
	RETURN 0	
END

SELECT @ins_upt=ins_upt, @del=del FROM dbo.modtime (NOLOCK) WHERE tabid=@tabid
IF (@@ROWCOUNT<>1)
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR('GetModTime: invalid tabid %d', 18, -1, @tabid)
  RETURN -1
END


IF (@tabid = 3)
BEGIN
  SELECT @ins_upt2=ins_upt, @del2=del FROM dbo.modtime (NOLOCK) where tabid=16
  IF (@ins_upt2 > @ins_upt)
    SELECT @ins_upt = @ins_upt2

  IF (@del2 > @del)
    SELECT @del = @del2
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


