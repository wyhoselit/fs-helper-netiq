declare @name nvarchar(128)

select @name = 'BL20A1'
select @name = 'DL380P1'
select ObjID, dbo.fnGetNameFromObjID(ObjID) as Name, * FROM Object WHERE Name = @name and Status & 0x08000000 = 0

	SELECT dbo.fnGetNameFromObjID(ParentObjID) 
					FROM ViewHierarchy
						Where ViewID = 0
		
							and ObjID = (select top 1 ObjID  FROM Object WHERE Name = @name and Status & 0x08000000 = 0 )
							

