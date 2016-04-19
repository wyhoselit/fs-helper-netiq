USE [QDB]
GO

/****** 
	Object:  UserDefinedFunction [dbo].[fnGetParentObjFromName]    
	Script Date: 02/17/2013 
******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER OFF
GO

IF Object_ID('fnGetParentObjFromName') IS NOT NULL
    DROP FUNCTION fnGetParentObjFromName
GO
    

CREATE function [dbo].[fnGetParentObjFromName] (@name nvarchar(128))
RETURNS nvarchar(128)
BEGIN
	DECLARE @ParentObj nvarchar(128)

	SELECT @ParentObj = dbo.fnGetNameFromObjID(ParentObjID) 
					FROM ViewHierarchy
						Where ViewID = 0
							and ObjID = (select top 1 ObjID FROM Object WHERE Name = @name and Status & 0x08000000 = 0)
							
 
	RETURN (@ParentObj)
END

GO

