IF OBJECT_ID ( 'dbo.FetchAllVirtualKS', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchAllVirtualKS]
GO




CREATE PROCEDURE [dbo].[FetchAllVirtualKS]
	@modifiedtime int
WITH ENCRYPTION
AS
DECLARE @f int
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'FetchAllVirtualKS', @pidx output, @stime output

EXEC @f = dbo.ifadmin

IF (@f = 1)
	SELECT 	VirtualKSID, Status,Platform, CreateTime, Name, IconID, 
	 VersID, ModificationTime, Comment
	  FROM 	dbo.VirtualKS  (NOLOCK)
	   WHERE ModificationTime > @modifiedtime
		AND ParentVKSID IS NULL 
		AND Status & 0x400 <> 0x400
ELSE

	
	  IF EXISTS ( SELECT A.RoleID FROM dbo.fnGetRoleID() A, dbo.SRoleKS B WHERE A.RoleID = B.RoleID)
 		SELECT 	DISTINCT VirtualKSID, V. Status,Platform, CreateTime, Name, IconID, 
		 VersID, ModificationTime, Comment
		FROM dbo.VirtualKS V (NOLOCK), SRoleKS R (NOLOCK), SUser U (NOLOCK), dbo.fnGetRoleID() fn
		WHERE ModificationTime > @modifiedtime
			AND V.Status&1 = 0
			AND ParentVKSID IS NULL
			AND V.Status & 0x400 <> 0x400 
			AND R.RoleID = U.RoleID
			AND Name like  R.KSCategory + '[_]%'
			AND fn.RoleID = R.RoleID
	  ELSE
	SELECT 	VirtualKSID, Status,Platform, CreateTime, Name, IconID, 
	 VersID, ModificationTime, Comment
	  FROM 	dbo.VirtualKS (NOLOCK)
	   WHERE ModificationTime > @modifiedtime 
		AND Status&1 = 0
		AND ParentVKSID IS NULL 
		AND Status & 0x400 <> 0x400 

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


