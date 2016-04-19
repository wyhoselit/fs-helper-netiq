IF OBJECT_ID ( 'dbo.DelServersFromView', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[DelServersFromView]
GO


CREATE PROCEDURE [dbo].[DelServersFromView]
	@viewname varchar(20),
	@nservers int,
	@srv1name varchar(128),  @status1 int output,
	@srv2name varchar(128),  @status2 int output,
	@srv3name varchar(128),  @status3 int output,
	@srv4name varchar(128),  @status4 int output,
	@srv5name varchar(128),  @status5 int output,
	@srv6name varchar(128),  @status6 int output,
	@srv7name varchar(128),  @status7 int output,
	@srv8name varchar(128),  @status8 int output,
	@srv9name varchar(128),  @status9 int output,
	@srv10name varchar(128), @status10 int output,
	@srv11name varchar(128), @status11 int output,
	@srv12name varchar(128), @status12 int output,
	@srv13name varchar(128), @status13 int output,
	@srv14name varchar(128), @status14 int output,
	@srv15name varchar(128), @status15 int output,
	@srv16name varchar(128), @status16 int output,
	@srv17name varchar(128), @status17 int output,
	@srv18name varchar(128), @status18 int output,
	@srv19name varchar(128), @status19 int output,
	@srv20name varchar(128), @status20 int output
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @viewid int
DECLARE @stime int, @pidx int

exec master..nqp_sp_try 'DelServersFromView', @pidx output, @stime output

IF (@nservers < 1 OR @nservers > 20)
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR ('DelServersFromView: invalid @nservers %d',18,-1,@nservers)
  RETURN -1
END

SELECT @viewid=ViewID
  FROM dbo.Views (NOLOCK)
  WHERE Name = @viewname AND MapID IS NOT NULL
IF (@@ROWCOUNT <> 1) 
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR ('DelServersFromView: view %s does not exist or not a derived view',
              18,-1,@viewname)
  RETURN -1
END

IF (@nservers > 0)
   EXEC @status1 = DelSrvObjFromView @viewid, @srv1name
IF (@nservers > 1)
   EXEC @status2 = DelSrvObjFromView @viewid, @srv2name
IF (@nservers > 2)
   EXEC @status3 = DelSrvObjFromView @viewid, @srv3name
IF (@nservers > 3)
   EXEC @status4 = DelSrvObjFromView @viewid, @srv4name
IF (@nservers > 4)
   EXEC @status5 = DelSrvObjFromView @viewid, @srv5name
IF (@nservers > 5)
   EXEC @status6 = DelSrvObjFromView @viewid, @srv6name
IF (@nservers > 6)
   EXEC @status7 = DelSrvObjFromView @viewid, @srv7name
IF (@nservers > 7)
   EXEC @status8 = DelSrvObjFromView @viewid, @srv8name
IF (@nservers > 8)
   EXEC @status9 = DelSrvObjFromView @viewid, @srv9name
IF (@nservers > 9)
   EXEC @status10 = DelSrvObjFromView @viewid, @srv10name
IF (@nservers > 10)
   EXEC @status11 = DelSrvObjFromView @viewid, @srv11name
IF (@nservers > 11)
   EXEC @status12 = DelSrvObjFromView @viewid, @srv12name
IF (@nservers > 12)
   EXEC @status13 = DelSrvObjFromView @viewid, @srv13name
IF (@nservers > 13)
   EXEC @status14 = DelSrvObjFromView @viewid, @srv14name
IF (@nservers > 14)
   EXEC @status15 = DelSrvObjFromView @viewid, @srv15name
IF (@nservers > 15)
   EXEC @status16 = DelSrvObjFromView @viewid, @srv16name
IF (@nservers > 16)
   EXEC @status17 = DelSrvObjFromView @viewid, @srv17name
IF (@nservers > 17)
   EXEC @status18 = DelSrvObjFromView @viewid, @srv18name
IF (@nservers > 18)
   EXEC @status19 = DelSrvObjFromView @viewid, @srv19name
IF (@nservers > 19)
   EXEC @status20 = DelSrvObjFromView @viewid, @srv20name
MYDONE:
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


