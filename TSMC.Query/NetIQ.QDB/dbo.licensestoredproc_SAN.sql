IF OBJECT_ID ( 'dbo.licensestoredproc_SAN', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[licensestoredproc_SAN]
GO


CREATE Procedure [dbo].[licensestoredproc_SAN]
	@lid  	        int,  
	@lviewname      varchar(20),
	@bDiscovery 	int = 1, 
	@license 	int output	
WITH ENCRYPTION
AS

Declare @now int

EXEC master..nq_now @now out






If (@bDiscovery = 1)
BEGIN
	
	
	Declare @id int
	Declare @qty int
	Declare @expiration int
	Declare disc_lid CURSOR For
	Select id FROM dbo.licensesum
		 	WHERE viewname = @lviewname
	OPEN disc_lid
	Fetch Next From disc_lid Into @id
	WHILE (@@Fetch_Status = 0)
	BEGIN
		SELECT @qty = qty^0xAFB, @expiration = expiration^0xAFB
	 		FROM dbo.licensesum (NOLOCK)
	  		WHERE id = @id
		IF (@expiration < @now AND @expiration <> 0xFFFFFFFF)
		BEGIN
		
		  	Deallocate disc_lid
			SELECT @license = -1029
			RETURN 0
		END
		IF (@qty <= 0 AND @qty <> 0xFFFFFFFF)
		BEGIN
		
		 	Deallocate disc_lid
			SELECT @license = -1028
			RETURN 0
		END
		IF (@qty > 0 Or @qty = 0xFFFFFFFF) 
			SELECT @license = 1
		Else
		BEGIN
			Deallocate disc_lid
			SELECT @license = 0
			RETURN 0
		END
		Fetch Next From disc_lid Into @id
	END
  	Deallocate disc_lid
	Return 0

END	
Else
      
      
BEGIN
	Declare @qtydeployed int
	Declare @licqtypurchased int
	
	Declare	@licqtydeployed int
	Declare @displayname varchar(255)	
	Declare @objtypename varchar(40)
	
	
	
	
	
	
	
	SELECT @licqtypurchased = qty^0xAFB 
		From dbo.licensesum (NOLOCK)
		Where (expiration^0xAFB >=@now or expiration^0xAFB = 0xFFFFFFFF)
		And viewname = @lviewname
		And id = @lid
	If (@@rowcount <> 1 or @licqtypurchased IS NULL)
		select @licqtypurchased = 0
	
	
	
	
	
	Select @objtypename = Substring(displayname, Charindex('[',displayname) + 1 ,len(displayname)-Charindex('[',displayname)-1)
	       FROM dbo.licensesum (NOLOCK) where id = @lid 

	select @qtydeployed = count(distinct O.ObjID) 
		From dbo.Object O(NOLOCK), dbo.ObjectType T(NOLOCK) 
		Where O.TypeID = T.TypeID 
		And   T.Name = @objtypename
		And   O.Status&0x08000000 = 0

	If (@qtydeployed > @licqtypurchased)
		Select @licqtydeployed = @licqtypurchased
	Else if (@qtydeployed <= @licqtypurchased)
		Select @licqtydeployed = @qtydeployed
	Select @displayname = displayname 
		From dbo.licensesum 
		Where id = @lid		
	
	Insert #licspecial (id, viewname,displayname,qtydeployed,licqtydeployed)
	Values (@lid,@lviewname, @displayname, @qtydeployed, @licqtydeployed)
	
	
	
	Select @license = NULL	
	Return 0
END


GO


