IF OBJECT_ID ( 'dbo.FetchServerCntByViewID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchServerCntByViewID]
GO


CREATE PROCEDURE [dbo].[FetchServerCntByViewID]
	@viewid int
WITH ENCRYPTION
AS
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'FetchServerCntByViewID', @pidx output, @stime output
IF (@viewid = 0) 
	select 'TotServer' = count(distinct MachObjID) from dbo.ViewServerObject WHERE (ViewID <> 0 AND Status&0x08000000=0)
ELSE
	select 'TotServer'= count(distinct MachObjID) from dbo.ViewServerObject WHERE (ViewID=@viewid AND Status&0x08000000=0)
IF (@@ERROR<>0)
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR('FetchServerCntByViewID: invalid viewid %d',18,-1,@viewid)
  RETURN -1 
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


