IF OBJECT_ID ( 'dbo.CreateDataBatch', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateDataBatch]
GO


CREATE PROCEDURE [dbo].[CreateDataBatch]
	@cnt int,
	@dataid1 int output,@jobid1 int,@streamid1 int,@value1 float,@time1 int,@btime1 int,@streamname1 varchar(1024),@detail1 text,
	@dataid2 int output,@jobid2 int,@streamid2 int,@value2 float,@time2 int,@btime2 int,@streamname2 varchar(1024),@detail2 text,
	@dataid3 int output,@jobid3 int,@streamid3 int,@value3 float,@time3 int,@btime3 int,@streamname3 varchar(1024),@detail3 text,
	@dataid4 int output,@jobid4 int,@streamid4 int,@value4 float,@time4 int,@btime4 int,@streamname4 varchar(1024),@detail4 text,
	@dataid5 int output,@jobid5 int,@streamid5 int,@value5 float,@time5 int,@btime5 int,@streamname5 varchar(1024),@detail5 text,
	@dataid6 int output,@jobid6 int,@streamid6 int,@value6 float,@time6 int,@btime6 int,@streamname6 varchar(1024),@detail6 text,
	@dataid7 int output,@jobid7 int,@streamid7 int,@value7 float,@time7 int,@btime7 int,@streamname7 varchar(1024),@detail7 text,
	@dataid8 int output,@jobid8 int,@streamid8 int,@value8 float,@time8 int,@btime8 int,@streamname8 varchar(1024),@detail8 text,
	@dataid9 int output,@jobid9 int,@streamid9 int,@value9 float,@time9 int,@btime9 int,@streamname9 varchar(1024),@detail9 text,
	@dataid10 int output,@jobid10 int,@streamid10 int,@value10 float,@time10 int,@btime10 int,@streamname10 varchar(1024),@detail10 text,
	@dataid11 int output,@jobid11 int,@streamid11 int,@value11 float,@time11 int,@btime11 int,@streamname11 varchar(1024),@detail11 text,
	@dataid12 int output,@jobid12 int,@streamid12 int,@value12 float,@time12 int,@btime12 int,@streamname12 varchar(1024),@detail12 text,
	@dataid13 int output,@jobid13 int,@streamid13 int,@value13 float,@time13 int,@btime13 int,@streamname13 varchar(1024),@detail13 text,
	@dataid14 int output,@jobid14 int,@streamid14 int,@value14 float,@time14 int,@btime14 int,@streamname14 varchar(1024),@detail14 text,
	@dataid15 int output,@jobid15 int,@streamid15 int,@value15 float,@time15 int,@btime15 int,@streamname15 varchar(1024),@detail15 text,
	@dataid16 int output,@jobid16 int,@streamid16 int,@value16 float,@time16 int,@btime16 int,@streamname16 varchar(1024),@detail16 text,
	@dataid17 int output,@jobid17 int,@streamid17 int,@value17 float,@time17 int,@btime17 int,@streamname17 varchar(1024),@detail17 text,
	@dataid18 int output,@jobid18 int,@streamid18 int,@value18 float,@time18 int,@btime18 int,@streamname18 varchar(1024),@detail18 text,
	@dataid19 int output,@jobid19 int,@streamid19 int,@value19 float,@time19 int,@btime19 int,@streamname19 varchar(1024),@detail19 text,
	@dataid20 int output,@jobid20 int,@streamid20 int,@value20 float,@time20 int,@btime20 int,@streamname20 varchar(1024),@detail20 text
WITH ENCRYPTION
AS
DECLARE @rc int
DECLARE @pidx int, @stime int
exec master..nqp_sp_try 'CreateDataBatch', @pidx output, @stime output

IF (@cnt <= 0 OR @cnt > 20)
BEGIN
  RAISERROR('CreateDataBatch: invalid count %d',18,-1,@cnt)
  exec master..nqp_sp_error @pidx
  RETURN -1
END
IF (@cnt > 0) 
  EXEC @rc = dbo.CreateData @dataid1 out, @jobid1, @streamid1, @value1, @time1, 
			    @btime1, @streamname1, @detail1
IF (@cnt > 1)
  EXEC @rc = dbo.CreateData @dataid2 out, @jobid2, @streamid2, @value2, @time2, 
			    @btime2, @streamname2, @detail2
IF (@cnt > 2)
  EXEC @rc = dbo.CreateData @dataid3 out, @jobid3, @streamid3, @value3, @time3, 
			    @btime3, @streamname3, @detail3
IF (@cnt > 3)
  EXEC @rc = dbo.CreateData @dataid4 out, @jobid4, @streamid4, @value4, @time4, 
			    @btime4, @streamname4, @detail4
IF (@cnt > 4)
  EXEC @rc = dbo.CreateData @dataid5 out, @jobid5, @streamid5, @value5, @time5,
			    @btime5, @streamname5, @detail5
IF (@cnt > 5)
  EXEC @rc = dbo.CreateData @dataid6 out, @jobid6, @streamid6, @value6, @time6, 
			    @btime6, @streamname6, @detail6
IF (@cnt > 6)
  EXEC @rc = dbo.CreateData @dataid7 out, @jobid7, @streamid7, @value7, @time7, 
			    @btime7, @streamname7, @detail7
IF (@cnt > 7)
  EXEC @rc = dbo.CreateData @dataid8 out, @jobid8, @streamid8, @value8, @time8, 
			    @btime8, @streamname8, @detail8
IF (@cnt > 8)
  EXEC @rc = dbo.CreateData @dataid9 out, @jobid9, @streamid9, @value9, @time9, 
			    @btime9, @streamname9, @detail9
IF (@cnt > 9)
  EXEC @rc = dbo.CreateData @dataid10 out, @jobid10, @streamid10, @value10, 
			    @time10, @btime10, @streamname10, @detail10
IF (@cnt > 10)
  EXEC @rc = dbo.CreateData @dataid11 out, @jobid11, @streamid11, @value11, 
			    @time11, @btime11, @streamname11, @detail11
IF (@cnt > 11)
  EXEC @rc = dbo.CreateData @dataid12 out, @jobid12, @streamid12, @value12, 
			    @time12, @btime12, @streamname12, @detail12
IF (@cnt > 12)
  EXEC @rc = dbo.CreateData @dataid13 out, @jobid13, @streamid13, @value13, 
			    @time13, @btime13, @streamname13, @detail13
IF (@cnt > 13)
  EXEC @rc = dbo.CreateData @dataid14 out, @jobid14, @streamid14, @value14, 
			    @time14, @btime14, @streamname14, @detail14
IF (@cnt > 14)
  EXEC @rc = dbo.CreateData @dataid15 out, @jobid15, @streamid15, @value15, 
			    @time15, @btime15, @streamname15, @detail15
IF (@cnt > 15)
  EXEC @rc = dbo.CreateData @dataid16 out, @jobid16, @streamid16, @value16, 
			    @time16, @btime16, @streamname16, @detail16
IF (@cnt > 16)
  EXEC @rc = dbo.CreateData @dataid17 out, @jobid17, @streamid17, @value17, 
			    @time17, @btime17, @streamname17, @detail17
IF (@cnt > 17)
  EXEC @rc = dbo.CreateData @dataid18 out, @jobid18, @streamid18, @value18,
			    @time18, @btime18, @streamname18, @detail18
IF (@cnt > 18)
  EXEC @rc = dbo.CreateData @dataid19 out, @jobid19, @streamid19, @value19, 
			    @time19, @btime19, @streamname19, @detail19
IF (@cnt > 19)
  EXEC @rc = dbo.CreateData @dataid20 out, @jobid20, @streamid20, @value20, 
			    @time20, @btime20, @streamname20, @detail20

exec master..nqp_sp_done @pidx, @stime
RETURN @rc


GO


