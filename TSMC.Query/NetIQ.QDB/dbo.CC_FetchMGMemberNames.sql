IF OBJECT_ID ( 'dbo.CC_FetchMGMemberNames', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_FetchMGMemberNames]
GO




CREATE PROCEDURE [dbo].[CC_FetchMGMemberNames] 
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'CC_FetchMGMemberNames', @pidx output, @stime output
	

SELECT MGGUID, VSGID, [Type], dbo.CC_fnGetServerGroupPath(o.[Name], VSGID, [Type])
	FROM dbo.CC_ManagementGroup mg, dbo.CC_MGMember mb, dbo.ViewServerObject vso, dbo.Object o
	WHERE mg.LocalMGID = mb.LocalMGID
	AND mb.Type = 1
	AND mb.VSGID = vso.SrvObjID
	AND vso.MachObjID IS NULL
	AND vso.SrvObjID = o.ObjID
	AND vso.Status & 0x08000000 = 0
	AND o.Status & 0x08000000 = 0
UNION
SELECT MGGUID, VSGID, [Type], v.[Name]
	FROM dbo.CC_ManagementGroup mg, dbo.CC_MGMember mb, dbo.Views v
	WHERE mg.LocalMGID = mb.LocalMGID
	AND mb.Type = 0
	AND mb.VSGID = v.ViewID
	AND v.Status & 0x08000000 = 0
IF (@@ERROR <> 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_FetchMGMemberNames: failed to SELECT MG member names.',18,-1)
	RETURN -1
END

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


