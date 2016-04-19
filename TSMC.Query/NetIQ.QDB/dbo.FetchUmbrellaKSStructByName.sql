IF OBJECT_ID ( 'dbo.FetchUmbrellaKSStructByName', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchUmbrellaKSStructByName]
GO


CREATE PROCEDURE [dbo].[FetchUmbrellaKSStructByName] 
	@umbrellaksname VARCHAR(256)
WITH ENCRYPTION
AS
DECLARE @f int
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'FetchUmbrellaKSStructByName', @pidx output, @stime output

EXEC @f = dbo.ifadmin

IF EXISTS(SELECT 1 FROM dbo.VirtualKS WHERE Name = @umbrellaksname)
BEGIN
	IF (@f = 1)
	  	SELECT 	VirtualKSID, Status,Platform, CreateTime, Name, IconID, VersID, Comment
			FROM 	dbo.VirtualKS (NOLOCK)
			WHERE 	Status & 0x800 <> 0x800 
			AND	Name = @umbrellaksname 
	ELSE
	  	SELECT 	VirtualKSID, Status,Platform, CreateTime, Name, IconID, VersID, Comment
			FROM 	dbo.VirtualKS (NOLOCK)
			WHERE 	Status&1 = 0
			AND 	Status & 0x800 <> 0x800 
			AND	Name = @umbrellaksname 
END
ELSE  
BEGIN
	IF (@f = 1)
	  	SELECT 	VirtualKSID, Status,Platform, CreateTime, Name, IconID, VersID, Comment
			FROM 	dbo.__VirtualKS (NOLOCK)
			WHERE 	Status & 0x800 <> 0x800 
			AND	Name = @umbrellaksname 
	ELSE
	  	SELECT 	VirtualKSID, Status,Platform, CreateTime, Name, IconID, VersID, Comment
			FROM 	dbo.__VirtualKS (NOLOCK)
			WHERE 	Status&1 = 0
			AND 	Status & 0x800 <> 0x800 
			AND	Name = @umbrellaksname 

END

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


