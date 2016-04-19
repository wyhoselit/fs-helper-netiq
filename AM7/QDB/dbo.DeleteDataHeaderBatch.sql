IF OBJECT_ID ( 'dbo.DeleteDataHeaderBatch', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[DeleteDataHeaderBatch]
GO


CREATE PROCEDURE [dbo].[DeleteDataHeaderBatch]
	@cnt int, @force int, @others int output, @machinename varchar(128),
	@dataid1  int,
	@dataid2  int,
	@dataid3  int,
	@dataid4  int,
	@dataid5  int,
	@dataid6  int,
	@dataid7  int,
	@dataid8  int,
	@dataid9  int,
	@dataid10 int,
	@dataid11 int,
	@dataid12 int,
	@dataid13 int,
	@dataid14 int,
	@dataid15 int,
	@dataid16 int,
	@dataid17 int,
	@dataid18 int,
	@dataid19 int,
	@dataid20 int
WITH ENCRYPTION
AS
DECLARE @other1 int, @other2 int, @other3 int, @other4 int, @other5 int,
  @other6 int, @other7 int, @other8 int, @other9 int, @other10 int,
  @other11 int, @other12 int, @other13 int, @other14 int, @other15 int,
  @other16 int, @other17 int, @other18 int, @other19 int, @other20 int

DECLARE @pidx int, @stime int, @rc int
exec master..nqp_sp_try 'DeleteDataHeaderBatch', @pidx output, @stime output

SELECT @others=0, @other1=0, @other2=0, @other3=0, @other4=0, @other5=0,
  @other6=0, @other7=0, @other8=0, @other9=0, @other10=0,
  @other11=0, @other12=0, @other13=0, @other14=0, @other15=0,
  @other16=0, @other17=0, @other18=0, @other19=0, @other20=0
IF (@cnt>20 OR @cnt<1) 
BEGIN
   exec master..nqp_sp_error @pidx
   RETURN -1
END

BEGIN TRANSACTION DeleteDataHeaderBatch
SAVE TRANSACTION DeleteDataHeaderBatch
EXEC @rc = dbo.DeleteDataHeaderEx @dataid1,@force,@other1 output,1,@machinename
IF (@cnt > 1)
  EXEC @rc = dbo.DeleteDataHeaderEx @dataid2, @force, @other2 output,1,@machinename
IF (@cnt > 2)
  EXEC @rc = dbo.DeleteDataHeaderEx @dataid3, @force, @other3 output,1,@machinename
IF (@cnt > 3)
  EXEC @rc = dbo.DeleteDataHeaderEx @dataid4, @force, @other4 output,1,@machinename
IF (@cnt > 4)
  EXEC @rc = dbo.DeleteDataHeaderEx @dataid5, @force, @other5 output,1,@machinename
IF (@cnt > 5)
  EXEC @rc = dbo.DeleteDataHeaderEx @dataid6, @force, @other6 output,1,@machinename
IF (@cnt > 6)
  EXEC @rc = dbo.DeleteDataHeaderEx @dataid7, @force, @other7 output,1,@machinename
IF (@cnt > 7)
  EXEC @rc = dbo.DeleteDataHeaderEx @dataid8, @force, @other8 output,1,@machinename
IF (@cnt > 8)
  EXEC @rc = dbo.DeleteDataHeaderEx @dataid9, @force, @other9 output,1,@machinename
IF (@cnt > 9)
  EXEC @rc = dbo.DeleteDataHeaderEx @dataid10, @force, @other10 output,1,@machinename
IF (@cnt > 10) 
  EXEC @rc = dbo.DeleteDataHeaderEx @dataid11, @force, @other11 output,1,@machinename
IF (@cnt > 11) 
  EXEC @rc = dbo.DeleteDataHeaderEx @dataid12, @force, @other12 output,1,@machinename
IF (@cnt > 12)
  EXEC @rc = dbo.DeleteDataHeaderEx @dataid13, @force, @other13 output,1,@machinename
IF (@cnt > 13) 
  EXEC @rc = dbo.DeleteDataHeaderEx @dataid14, @force, @other14 output,1,@machinename
IF (@cnt > 14)
  EXEC @rc = dbo.DeleteDataHeaderEx @dataid15, @force, @other15 output,1,@machinename
IF (@cnt > 15)
  EXEC @rc = dbo.DeleteDataHeaderEx @dataid16, @force, @other16 output,1,@machinename
IF (@cnt > 16)
  EXEC @rc = dbo.DeleteDataHeaderEx @dataid17, @force, @other17 output,1,@machinename
IF (@cnt > 17) 
  EXEC @rc = dbo.DeleteDataHeaderEx @dataid18, @force, @other18 output,1,@machinename
IF (@cnt > 18)
  EXEC @rc = dbo.DeleteDataHeaderEx @dataid19, @force, @other19 output,1,@machinename
IF (@cnt > 19)
  EXEC @rc = dbo.DeleteDataHeaderEx @dataid20, @force, @other20 output,1,@machinename

SELECT @others=@other1+@other2+@other3+@other4+@other5+@other6+@other7+@other8+@other9+@other10+@other11+@other12+@other13+@other14+@other15+@other16+@other17+@other18+@other19+@other20

COMMIT TRANSACTION DeleteDataHeaderBatch
exec master..nqp_sp_done @pidx, @stime
RETURN @rc


GO


