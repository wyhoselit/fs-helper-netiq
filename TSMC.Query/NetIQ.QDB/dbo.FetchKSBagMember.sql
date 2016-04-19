IF OBJECT_ID ( 'dbo.FetchKSBagMember', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchKSBagMember]
GO


CREATE PROCEDURE [dbo].[FetchKSBagMember]
	@ksbagid INTEGER
WITH ENCRYPTION
AS
DECLARE @f int
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'FetchKSBagMember', @pidx output, @stime output

EXEC @f = dbo.ifadmin

IF (@f = 1)
  	SELECT	VirtualKSID, Status, Platform, CreateTime, Name, IconID, VersID, Comment
		FROM 	dbo.VirtualKS (NOLOCK)
		WHERE 	ParentVKSID = @ksbagid
ELSE
  	SELECT	VirtualKSID, Status, Platform, CreateTime, Name, IconID, VersID, Comment
		FROM 	dbo.VirtualKS (NOLOCK)
		WHERE 	ParentVKSID = @ksbagid
		AND	Status&1 = 0
		AND 	ParentVKSID = @ksbagid
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


