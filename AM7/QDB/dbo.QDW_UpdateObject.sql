IF OBJECT_ID ( 'dbo.QDW_UpdateObject', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[QDW_UpdateObject]
GO


CREATE PROCEDURE [dbo].[QDW_UpdateObject]
WITH ENCRYPTION
AS

SET NOCOUNT ON
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'QDW_UpdateObject', @pidx output, @stime output
DELETE dbo.QDW_Object
DELETE dbo.QDW_ObjectProperty

DECLARE @objid int, @typeid int, @string1 varchar(128), @string2 varchar(128), @string3 varchar(128), @string4 varchar(128), 
	@string5 varchar(128), @string6 varchar(128), @string7 varchar(128), @string8  varchar(128),
	@header1 varchar(20), @header2 varchar(20), @header3 varchar(20), @header4 varchar(20), @header5 varchar(20), 
	@header6 varchar(20), @header7 varchar(20), @header8 varchar(20)
DECLARE @mt int

INSERT dbo.QDW_Object (NQObjID, Name, TypeID, DiscoveryTime, Status, RootMachineObjID, ModificationTime, RootSrvObjID,
	String1, String2, String3, String4, String5, String6, String7, String8)
	SELECT ObjID, Name, TypeID, DiscoveryTime, Status, RootMachineObjID, ModificationTime, RootSrvObjID,
	String1, String2, String3, String4, String5, String6, String7, String8
	FROM dbo.Object (NOLOCK)
	WHERE QDW_Flag IS NULL

SELECT @mt = MAX(ModificationTime)
	FROM dbo.QDW_Object
IF (@mt IS NOT NULL)
	EXEC dbo.QDW_UpdateEndModTime 'Object', @mt

UPDATE dbo.QDW_Object
	SET RootMachineName = B.Name
	FROM dbo.QDW_Object A, dbo.Object B (NOLOCK)
	WHERE A.RootMachineObjID= B.ObjID 

UPDATE dbo.QDW_Object
	SET RootSrvName = B.Name
	FROM dbo.QDW_Object A, dbo.Object B (NOLOCK)
	WHERE A.RootSrvObjID = B.ObjID

UPDATE dbo.QDW_Object
	SET TypeName = B.Name
	FROM dbo.QDW_Object A, dbo.ObjectType B (NOLOCK)
	WHERE A.TypeID = B.TypeID

UPDATE dbo.QDW_Object
	SET ApplicationLevel = B.ApplicationLevel,
	LeafLevel = B.LeafLevel
	FROM dbo.QDW_Object A, dbo.QDW_Map_TypeObjectApp B
	WHERE A.TypeName = B.TypeName

UPDATE dbo.QDW_Object
	SET ApplicationLevel = C.ApplicationLevel,
	LeafLevel = C.LeafLevel
	FROM dbo.QDW_Object A, dbo.QDW_Map_TypeLeafLevel B, dbo.QDW_Map_TypeObjectApp C
	WHERE A.TypeName = B.TypeName
	AND B.ParentTypeName = C.TypeName
	AND A.ApplicationLevel IS NULL

DECLARE obj_cursor CURSOR FOR 
	SELECT NQObjID, TypeID, String1, String2, String3, String4, String5, String6, String7, String8 
		FROM dbo.QDW_Object
OPEN obj_cursor
FETCH NEXT FROM obj_cursor INTO @objid, @typeid, @string1, @string2, @string3, @string4, @string5, @string6, @string7, @string8
WHILE (@@FETCH_STATUS = 0)
BEGIN
	
	IF (@string1 IS NOT NULL)
	BEGIN
		EXEC dbo.QDW_UpdateObjectSub @objid, @header1 out, @header2 out, @header3 out, @header4 out, @header5 out, 
			@header6 out, @header7 out, @header8 out
		IF @header1 IS NOT NULL
		BEGIN
			INSERT dbo.QDW_ObjectProperty (NQObjID, Property, Entry)
				VALUES (@objid, @header1, @string1)
			IF @header2 IS NOT NULL
			BEGIN
				INSERT dbo.QDW_ObjectProperty (NQObjID, Property, Entry)
					VALUES (@objid, @header2, @string2)
				IF @header3 IS NOT NULL
				BEGIN
					INSERT dbo.QDW_ObjectProperty (NQObjID, Property, Entry)
						VALUES (@objid, @header3, @string3)
					IF @header4 IS NOT NULL
					BEGIN
						INSERT dbo.QDW_ObjectProperty (NQObjID, Property, Entry)
							VALUES (@objid, @header4, @string4)
						IF @header5 IS NOT NULL
						BEGIN
							INSERT dbo.QDW_ObjectProperty (NQObjID, Property, Entry)
								VALUES (@objid, @header5, @string5)
							IF @header6 IS NOT NULL
							BEGIN
								INSERT dbo.QDW_ObjectProperty (NQObjID, Property, Entry)
									VALUES (@objid, @header6, @string6)
								IF @header7 IS NOT NULL
								BEGIN
									INSERT dbo.QDW_ObjectProperty (NQObjID, Property, Entry)
										VALUES (@objid, @header7, @string7)
									IF @header8 IS NOT NULL
									BEGIN
										INSERT dbo.QDW_ObjectProperty (NQObjID, Property, Entry)
											VALUES (@objid, @header8, @string8)
									END
								END
							END
						END
					END
				END
			END
		END
	END
	FETCH NEXT FROM obj_cursor INTO @objid, @typeid, @string1, @string2, @string3, @string4, @string5, @string6, @string7, @string8
END
DEALLOCATE obj_cursor
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


