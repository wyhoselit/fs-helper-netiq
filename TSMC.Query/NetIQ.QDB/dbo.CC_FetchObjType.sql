IF OBJECT_ID ( 'dbo.CC_FetchObjType', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_FetchObjType]
GO





CREATE PROCEDURE [dbo].[CC_FetchObjType] @MGIDStr varchar(256), @rootsrvobjids varchar(8000)
WITH ENCRYPTION
AS
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'CC_FetchObjType', @pidx output, @stime output

DECLARE @rc int
CREATE TABLE #parseIntStrings (srvobjid int)
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('CC_FetchObjType: Failed to exec CC_parseIntStrings @rootsrvobjids..., for MGID=%s, @rootsrvobjids = %s.',
		18,-1,@MGIDStr, @rootsrvobjids)
	SET @rc = -1
	GOTO ERROUT
END
exec @rc = dbo.CC_parseIntStrings @rootsrvobjids
IF (@rc <> 0 OR @rc IS NULL OR @@ERROR <> 0)
BEGIN
	RAISERROR('CC_FetchObjType: Failed to exec CC_parseIntStrings @rootsrvobjids..., for MGID=%s, @rootsrvobjids = %s.',
		18,-1,@MGIDStr, @rootsrvobjids)
	SET @rc = -1
	GOTO ERROUT
END

IF EXISTS (SELECT 1 from #parseIntStrings p 
		WHERE NOT EXISTS (SELECT 1 FROM dbo.CC_MGServer s, dbo.CC_ManagementGroup m 
			WHERE m.MGID = @MGIDStr 
			AND s.LocalMGID = m.LocalMGID 
			AND s.SrvObjID = p.srvobjid))
BEGIN
	RAISERROR('CC_FetchObjType: Some srvobjid in @rootsrvobjids not belonging to the MG, for MGID=%s, @rootsrvobjids = %s.',
		18,-1,@MGIDStr, @rootsrvobjids)
	SET @rc = -1
	GOTO ERROUT
END

SELECT DISTINCT o.TypeID
	FROM #parseIntStrings p, dbo.Object o
	WHERE p.srvobjid = o.RootSrvObjID
	AND o.Status & 0x08000000 = 0
IF (@@ERROR<>0)
BEGIN
	RAISERROR('CC_FetchObjType: Failed to SELECT DISTINCT o.TypeID..., for MGID=%s, @rootsrvobjids = %s.',18,-1,
		@MGIDStr, @rootsrvobjids)
	SET @rc = -1
	GOTO ERROUT
END

exec master..nqp_sp_done @pidx, @stime
RETURN 0

ERROUT:
exec master..nqp_sp_error @pidx
RETURN @rc


GO


