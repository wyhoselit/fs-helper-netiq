IF OBJECT_ID ( 'dbo.GetRoleKSCategory', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetRoleKSCategory]
GO


CREATE PROCEDURE [dbo].[GetRoleKSCategory]
	@role int =0
WITH ENCRYPTION
AS 
DECLARE @maxid int, @i int, @Name varchar(255)


IF NOT EXISTS (Select * from SRoleKS Where RoleID = @role)
BEGIN
	
	
	
	

	Create Table #temp (id int IDENTITY(1,1), Name varchar(255))
	Create Table #temp2 (Name varchar(255))
	INSERT #temp (Name)
	SELECT  DISTINCT LEFT(Name, CharIndex('_', Name)-1)
		FROM VirtualKS WHERE Name NOT LIKE '%:%' AND CharIndex('_', Name) > 0 
	SELECT @maxid = MAX(id), @i = 1 FROM #temp
	WHILE(@i <= @maxid)
	BEGIN
		SELECT @Name = Name FROM #temp WHERE id = @i
		IF NOT EXISTS(SELECT 1 FROM #temp2 WHERE UPPER(Name) = UPPER(@Name))
		BEGIN
			INSERT INTO #temp2 ([Name]) Values (@Name)
		END
		SELECT @i = @i + 1  
	END
	SELECT Name FROM #temp2
	DROP TABLE #temp
	DROP TABle #temp2 
END
ELSE		
	Select KSCategory from SRoleKS Where RoleID = @role

IF (@@ERROR<>0)
BEGIN
  RAISERROR('GetRoleKSCategory: failed to retrieve roleKS for roleid %d',18,-1,@role)
  RETURN -1
END
RETURN 0



GO


