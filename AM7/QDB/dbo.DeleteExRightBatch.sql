IF OBJECT_ID ( 'dbo.DeleteExRightBatch', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[DeleteExRightBatch]
GO


CREATE PROCEDURE [dbo].[DeleteExRightBatch]
	@cnt      int,
	@roleid1  int, @mobj1 int, @rightid1  int, 
	@roleid2  int, @mobj2 int, @rightid2  int, 
	@roleid3  int, @mobj3 int, @rightid3  int, 
	@roleid4  int, @mobj4 int, @rightid4  int, 
	@roleid5  int, @mobj5 int, @rightid5  int,  
	@roleid6  int, @mobj6 int, @rightid6  int, 
	@roleid7  int, @mobj7 int, @rightid7  int,
	@roleid8  int, @mobj8 int, @rightid8  int, 
	@roleid9  int, @mobj9 int, @rightid9  int, 
	@roleid10 int, @mobj10 int, @rightid10 int, 
	@roleid11 int, @mobj11 int, @rightid11 int, 
	@roleid12 int, @mobj12 int, @rightid12 int, 
	@roleid13 int, @mobj13 int, @rightid13 int, 
	@roleid14 int, @mobj14 int, @rightid14 int, 
	@roleid15 int, @mobj15 int, @rightid15 int, 
	@roleid16 int, @mobj16 int, @rightid16 int, 
	@roleid17 int, @mobj17 int, @rightid17 int, 
	@roleid18 int, @mobj18 int, @rightid18 int, 
	@roleid19 int, @mobj19 int, @rightid19 int, 
	@roleid20 int, @mobj20 int, @rightid20 int 
WITH ENCRYPTION
AS
DECLARE @pidx int, @stime int, @rc int
exec master..nqp_sp_try 'DeleteExRightBatch', @pidx output, @stime output

IF (@cnt>20 OR @cnt<1) 
BEGIN
  exec master..nqp_sp_error @pidx
  RETURN -1
END

IF (@cnt > 0)
  EXEC @rc = dbo.DeleteExRight @roleid1, @mobj1, @rightid1
IF (@cnt > 1)
  EXEC @rc = dbo.DeleteExRight @roleid2, @mobj2, @rightid2 
IF (@cnt > 2) 
  EXEC @rc = dbo.DeleteExRight @roleid3, @mobj3, @rightid3
IF (@cnt > 3)
  EXEC @rc = dbo.DeleteExRight @roleid4, @mobj4, @rightid4
IF (@cnt > 4)
  EXEC @rc = dbo.DeleteExRight @roleid5, @mobj5, @rightid5
IF (@cnt > 5)
  EXEC @rc = dbo.DeleteExRight @roleid6, @mobj6, @rightid6 
IF (@cnt > 6)
  EXEC @rc = dbo.DeleteExRight @roleid7, @mobj7, @rightid7
IF (@cnt > 7)
  EXEC @rc = dbo.DeleteExRight @roleid8, @mobj8, @rightid8
IF (@cnt > 8)
  EXEC @rc = dbo.DeleteExRight @roleid9, @mobj9, @rightid9
IF (@cnt > 9)
  EXEC @rc = dbo.DeleteExRight @roleid10, @mobj10, @rightid10
IF (@cnt > 10)
  EXEC @rc = dbo.DeleteExRight @roleid11,  @mobj11, @rightid11
IF (@cnt > 11)
  EXEC @rc = dbo.DeleteExRight @roleid12, @mobj12, @rightid12
IF (@cnt > 12)
  EXEC @rc = dbo.DeleteExRight @roleid13, @mobj13, @rightid13
IF (@cnt > 13)
  EXEC @rc = dbo.DeleteExRight @roleid14, @mobj14, @rightid14
IF (@cnt > 14)
  EXEC @rc = dbo.DeleteExRight @roleid15, @mobj15, @rightid15
IF (@cnt > 15)
  EXEC @rc = dbo.DeleteExRight @roleid16, @mobj16, @rightid16
IF (@cnt > 16)
  EXEC @rc = dbo.DeleteExRight @roleid17,@mobj17, @rightid17
IF (@cnt > 17)
  EXEC @rc = dbo.DeleteExRight @roleid18, @mobj18, @rightid18 
IF (@cnt > 18)
  EXEC @rc = dbo.DeleteExRight @roleid19, @mobj19, @rightid19
IF (@cnt > 19)
  EXEC @rc = dbo.DeleteExRight @roleid20, @mobj20, @rightid20

exec master..nqp_sp_done @pidx, @stime
RETURN @rc


GO


