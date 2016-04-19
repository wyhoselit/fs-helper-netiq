IF OBJECT_ID ( 'dbo.task_utilExt', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[task_utilExt]
GO


CREATE PROCEDURE [dbo].[task_utilExt]
	@drop int = 1,
	@add int = 1
WITH ENCRYPTION
AS

DECLARE @s varchar(255), @dbname varchar(255)
SELECT @dbname = DB_NAME()
IF (@drop = 1)
BEGIN
  SELECT @s = 'NetIQ License Audit '+@dbname

  IF EXISTS( SELECT 1 FROM msdb..sysjobs WHERE name = @s )
  BEGIN
    EXEC msdb..sp_stop_job @s
	EXEC msdb..sp_droptask @s
  END  
  
  SELECT @s = 'NetIQ AMDC daily '+@dbname

  IF EXISTS( SELECT 1 FROM msdb..sysjobs WHERE name = @s )
  BEGIN
    EXEC msdb..sp_stop_job @s
	EXEC msdb..sp_droptask @s
  END  
END
IF (@add = 1)
BEGIN


	
	SELECT @s = 'NetIQ License Audit '+@dbname  
	EXEC msdb..sp_addtask @s,   'TSQL',NULL,'',@dbname,1,16,1,1, 0,1,3,0,99991231,30000,235959,0,0,0,NULL,2,10,'EXEC dbo.LicenseAudit', 2, 0
	EXEC msdb..sp_update_job @job_name =  @s, @owner_login_name = 'netiq', @category_name = 'AMQDB'

	EXEC msdb..sp_update_jobschedule @job_name = @s, @name = '6.x schedule', @new_name = 'NetIQ QDB License Audit Schedule'

	
	SELECT @s = 'NetIQ AMDC daily '+@dbname  
	EXEC msdb..sp_addtask @s,   'TSQL',NULL,'',@dbname,1,4,1,1, 0,1,1,0,99991231,13000,235959,0,0,0,NULL,2,10,'EXEC dbo.AMDC_task_daily', 2, 0
	EXEC msdb..sp_update_job @job_name =  @s, @owner_login_name = 'netiq', @category_name = 'AMQDB'
	EXEC msdb..sp_update_jobschedule @job_name = @s, @name = '6.x schedule', @new_name = 'NetIQ QDB AMDC Daily Schedule'

END
RETURN 0


GO


