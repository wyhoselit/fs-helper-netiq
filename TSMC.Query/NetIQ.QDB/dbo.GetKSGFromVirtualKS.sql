IF OBJECT_ID ( 'dbo.GetKSGFromVirtualKS', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetKSGFromVirtualKS]
GO


CREATE Procedure [dbo].[GetKSGFromVirtualKS]
WITH ENCRYPTION
As

SELECT * 
	FROM 
	dbo.VirtualKS (NOLOCK) 
	WHERE 
	(ParentVKSID IS NOT NULL)OR 
	(VirtualKSID IN
	(select distinct ParentVKSID From dbo.VirtualKS))  



GO


