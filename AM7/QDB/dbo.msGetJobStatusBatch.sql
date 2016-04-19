IF OBJECT_ID ( 'dbo.msGetJobStatusBatch', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[msGetJobStatusBatch]
GO


CREATE PROCEDURE [dbo].[msGetJobStatusBatch]
    @cnt int,
	@jobid1 int,  @status1 int out,  @modtime1 int out,
	@jobid2 int,  @status2 int out,  @modtime2 int out,
	@jobid3 int,  @status3 int out,  @modtime3 int out,
	@jobid4 int,  @status4 int out,  @modtime4 int out,
	@jobid5 int,  @status5 int out,  @modtime5 int out,
	@jobid6 int,  @status6 int out,  @modtime6 int out,
	@jobid7 int,  @status7 int out,  @modtime7 int out,
	@jobid8 int,  @status8 int out,  @modtime8 int out,
	@jobid9 int,  @status9 int out,  @modtime9 int out,
	@jobid10 int, @status10 int out, @modtime10 int out,
	@jobid11 int, @status11 int out, @modtime11 int out,
	@jobid12 int, @status12 int out, @modtime12 int out,
	@jobid13 int, @status13 int out, @modtime13 int out,
	@jobid14 int, @status14 int out, @modtime14 int out,
	@jobid15 int, @status15 int out, @modtime15 int out,
	@jobid16 int, @status16 int out, @modtime16 int out,
	@jobid17 int, @status17 int out, @modtime17 int out,
	@jobid18 int, @status18 int out, @modtime18 int out,
	@jobid19 int, @status19 int out, @modtime19 int out,
	@jobid20 int, @status20 int out, @modtime20 int out
WITH ENCRYPTION
AS
DECLARE @pidx int, @stime int, @rc int
exec master..nqp_sp_try 'msGetJobStatusBatch', @pidx output, @stime output

IF (@cnt>20 OR @cnt<1) 
BEGIN
  RAISERROR('msGetJobStatusBatch: count is not valid: %d', 18, -1, @cnt)
  exec master..nqp_sp_error @pidx
  RETURN -1
END

EXEC @rc = dbo.msGetJobStatus @jobid1,@status1 out,@modtime1 out

IF (@cnt > 1) 
  EXEC @rc = dbo.msGetJobStatus @jobid2,@status2 out,@modtime2 out

IF (@cnt > 2) 
  EXEC @rc = dbo.msGetJobStatus @jobid3,@status3 out,@modtime3 out

IF (@cnt > 3) 
  EXEC @rc = dbo.msGetJobStatus @jobid4,@status4 out,@modtime4 out

IF (@cnt > 4) 
  EXEC @rc = dbo.msGetJobStatus @jobid5,@status5 out,@modtime5 out

IF (@cnt > 5) 
  EXEC @rc = dbo.msGetJobStatus @jobid6,@status6 out,@modtime6 out

IF (@cnt > 6) 
  EXEC @rc = dbo.msGetJobStatus @jobid7,@status7 out,@modtime7 out

IF (@cnt > 7) 
  EXEC @rc = dbo.msGetJobStatus @jobid8,@status8 out,@modtime8 out

IF (@cnt > 8) 
  EXEC @rc = dbo.msGetJobStatus @jobid9,@status9 out,@modtime9 out

IF (@cnt > 9) 
  EXEC @rc = dbo.msGetJobStatus @jobid10,@status10 out,@modtime10 out

IF (@cnt > 10)
  EXEC @rc = dbo.msGetJobStatus @jobid11,@status11 out,@modtime11 out

IF (@cnt > 11)
  EXEC @rc = dbo.msGetJobStatus @jobid12,@status12 out,@modtime12 out

IF (@cnt > 12)
  EXEC @rc = dbo.msGetJobStatus @jobid13,@status13 out,@modtime13 out

IF (@cnt > 13)
  EXEC @rc = dbo.msGetJobStatus @jobid14,@status14 out,@modtime14 out

IF (@cnt > 14)
  EXEC @rc = dbo.msGetJobStatus @jobid15,@status15 out,@modtime15 out

IF (@cnt > 15)
  EXEC @rc = dbo.msGetJobStatus @jobid16,@status16 out,@modtime16 out

IF (@cnt > 16)
  EXEC @rc = dbo.msGetJobStatus @jobid17,@status17 out,@modtime17 out

IF (@cnt > 17)
  EXEC @rc = dbo.msGetJobStatus @jobid18,@status18 out,@modtime18 out

IF (@cnt > 18)
  EXEC @rc = dbo.msGetJobStatus @jobid19,@status19 out,@modtime19 out

IF (@cnt > 19)
  EXEC @rc = dbo.msGetJobStatus @jobid20,@status20 out,@modtime20 out

exec master..nqp_sp_done @pidx, @stime
RETURN @rc


GO


