IF OBJECT_ID ( 'dbo.GrantRevokeRightsBatch', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GrantRevokeRightsBatch]
GO


CREATE PROCEDURE [dbo].[GrantRevokeRightsBatch]
    @cnt int,
	@username1 varchar(128), @rightid1  int, @status1 varchar(20),
	@username2 varchar(128), @rightid2  int, @status2 varchar(20),
	@username3 varchar(128), @rightid3  int, @status3 varchar(20),
	@username4 varchar(128), @rightid4  int, @status4 varchar(20),
	@username5 varchar(128), @rightid5  int, @status5 varchar(20), 
	@username6 varchar(128), @rightid6  int, @status6 varchar(20),
	@username7 varchar(128), @rightid7  int, @status7 varchar(20),
	@username8 varchar(128), @rightid8  int, @status8 varchar(20),
	@username9 varchar(128), @rightid9  int, @status9 varchar(20),
	@username10 varchar(128), @rightid10 int, @status10 varchar(20),
	@username11 varchar(128), @rightid11 int, @status11 varchar(20),
	@username12 varchar(128), @rightid12 int, @status12 varchar(20),
	@username13 varchar(128), @rightid13 int, @status13 varchar(20),
	@username14 varchar(128), @rightid14 int, @status14 varchar(20),
    @username15 varchar(128), @rightid15 int, @status15 varchar(20),
	@username16 varchar(128), @rightid16 int, @status16 varchar(20),
	@username17 varchar(128), @rightid17 int, @status17 varchar(20),
	@username18 varchar(128), @rightid18 int, @status18 varchar(20),
	@username19 varchar(128), @rightid19 int, @status19 varchar(20),
	@username20 varchar(128), @rightid20 int, @status20 varchar(20)
WITH ENCRYPTION
AS
DECLARE @pidx int, @stime int, @rc int
IF (@cnt>20 OR @cnt<1) RETURN -1
exec master..nqp_sp_try 'GrantRevokeRightsBatch', @pidx output, @stime output

IF (@cnt > 0)
  EXEC @rc = dbo.GrantRevokeRight @username1, @rightid1, @status1
IF (@cnt > 1)
  EXEC @rc = dbo.GrantRevokeRight @username2, @rightid2, @status2
IF (@cnt > 2)
  EXEC @rc = dbo.GrantRevokeRight @username3, @rightid3, @status3
IF (@cnt > 3)
  EXEC @rc = dbo.GrantRevokeRight @username4, @rightid4, @status4
IF (@cnt > 4)
  EXEC @rc = dbo.GrantRevokeRight @username5, @rightid5, @status5
IF (@cnt > 5)
  EXEC @rc = dbo.GrantRevokeRight @username6, @rightid6, @status6
IF (@cnt > 6)
  EXEC @rc = dbo.GrantRevokeRight @username7, @rightid7, @status7
IF (@cnt > 7)
  EXEC @rc = dbo.GrantRevokeRight @username8, @rightid8, @status8
IF (@cnt > 8)
  EXEC @rc = dbo.GrantRevokeRight @username9, @rightid9, @status9
IF (@cnt > 9)
  EXEC @rc = dbo.GrantRevokeRight @username10, @rightid10, @status10
IF (@cnt > 10)
  EXEC @rc = dbo.GrantRevokeRight @username11, @rightid11, @status11
IF (@cnt > 11)
  EXEC @rc = dbo.GrantRevokeRight @username12, @rightid12, @status12
IF (@cnt > 12)
  EXEC @rc = dbo.GrantRevokeRight @username13, @rightid13, @status13
IF (@cnt > 13)
  EXEC @rc = dbo.GrantRevokeRight @username14, @rightid14, @status14
IF (@cnt > 14)
  EXEC @rc = dbo.GrantRevokeRight @username15, @rightid15, @status15
IF (@cnt > 15)
  EXEC @rc = dbo.GrantRevokeRight @username16, @rightid16, @status16
IF (@cnt > 16)
  EXEC @rc = dbo.GrantRevokeRight @username17, @rightid17, @status17
IF (@cnt > 17)
  EXEC @rc = dbo.GrantRevokeRight @username18, @rightid18, @status18 
IF (@cnt > 18)
  EXEC @rc = dbo.GrantRevokeRight @username19, @rightid19, @status19
IF (@cnt > 19)
  EXEC @rc = dbo.GrantRevokeRight @username20, @rightid20, @status20

exec master..nqp_sp_done @pidx, @stime
RETURN @rc


GO


