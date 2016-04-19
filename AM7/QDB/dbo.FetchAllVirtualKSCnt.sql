IF OBJECT_ID ( 'dbo.FetchAllVirtualKSCnt', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchAllVirtualKSCnt]
GO




CREATE PROCEDURE [dbo].[FetchAllVirtualKSCnt]
	@modifiedtime int
WITH ENCRYPTION
AS
BEGIN
DECLARE @rc int, @f int
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'FetchAllVirtualKSCnt', @pidx output, @stime output
EXEC @f = dbo.ifadmin
IF (@modifiedtime < (SELECT ins_upt FROM dbo.modtime (NOLOCK) WHERE tabid=7 )) 
BEGIN
  IF (@f = 1)
	SELECT @rc = COUNT(*)
		FROM dbo.VirtualKS (NOLOCK)
		WHERE ModificationTime > @modifiedtime
			AND ParentVKSID IS NULL
			AND Status & 0x400 <> 0x400 
  ELSE
	BEGIN	
	
	  IF EXISTS ( SELECT A.RoleID FROM dbo.fnGetRoleID() A, dbo.SRoleKS B WHERE A.RoleID = B.RoleID)
		SELECT @rc = COUNT(DISTINCT VirtualKSID)
		FROM dbo.VirtualKS V (NOLOCK), SRoleKS R (NOLOCK), SUser U (NOLOCK), dbo.fnGetRoleID () fn
		WHERE ModificationTime > @modifiedtime
			AND V.Status&1 = 0
			AND ParentVKSID IS NULL
			AND V.Status & 0x400 <> 0x400 
			AND R.RoleID = U.RoleID
			AND Name like  R.KSCategory + '[_]%'
			AND fn.RoleID = R.RoleID
	  ELSE
	SELECT @rc = COUNT(*)
		FROM dbo.VirtualKS (NOLOCK)
		WHERE ModificationTime > @modifiedtime
			AND Status&1 = 0
			AND ParentVKSID IS NULL
			AND Status & 0x400 <> 0x400 
        END
END
ELSE
  SELECT @rc=0

exec master..nqp_sp_done @pidx, @stime
RETURN @rc
END


GO


