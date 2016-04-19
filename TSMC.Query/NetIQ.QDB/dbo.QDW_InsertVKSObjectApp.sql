IF OBJECT_ID ( 'dbo.QDW_InsertVKSObjectApp', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[QDW_InsertVKSObjectApp]
GO


CREATE PROCEDURE [dbo].[QDW_InsertVKSObjectApp] 
WITH ENCRYPTION
AS

DECLARE @sql1 VARCHAR(255), @sql2 VARCHAR(255), @sql3 VARCHAR(255), @sql4 VARCHAR(255), @sql5 VARCHAR(255)

DELETE dbo.QDW_VKSObjectType 
DELETE dbo.QDW_VKSObjectApp 

DECLARE @modtime int
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'QDW_InsertVKSObjectApp', @pidx output, @stime output
SELECT @modtime = MAX(ins_upt) FROM dbo.modtime WHERE tabid in (3,6,7)	




UPDATE dbo.QDW_DTSModTime SET EndModTime = @modtime WHERE tabid IN (881, 882)

INSERT dbo.QDW_VKSObjectType (KSName, VirtualKSID, TypeName) 
	SELECT DISTINCT A.Name, A.VirtualKSID, C.Name FROM dbo.VirtualKS A, dbo.VirtualKS_ObjectType B, dbo.ObjectType C 
	WHERE A.VirtualKSID = B.VirtualKSID AND B.TypeID = C.TypeID ORDER BY A.Name 

CREATE TABLE #tmp1 (TypeName VARCHAR(255) NULL, ParentTypeName VARCHAR(255) NULL)
DECLARE @vksid int, @counter int, @applicationlevel varchar(255), @leaflevel varchar(255), @typename VARCHAR(255)
DECLARE @ksname varchar(256)

DECLARE ks_cursor CURSOR FOR SELECT DISTINCT KSName, VirtualKSID FROM dbo.QDW_VKSObjectType
OPEN ks_cursor
FETCH NEXT FROM ks_cursor INTO @ksname, @vksid
WHILE (@@FETCH_STATUS = 0)
BEGIN
	TRUNCATE TABLE #tmp1
	INSERT #tmp1 (TypeName) SELECT DISTINCT TypeName FROM dbo.QDW_VKSObjectType WHERE KSName = @ksname
	SELECT @counter = COUNT(*) FROM #tmp1
	IF (@counter =1)	
	BEGIN

		SELECT @typename = TypeName FROM #tmp1
		IF EXISTS (SELECT * FROM dbo.QDW_Map_TypeObjectApp WHERE TypeName = @typename)
			GOTO done
		ELSE 
			BEGIN
				SELECT @typename = ParentTypeName FROM dbo.QDW_Map_TypeLeafLevel WHERE TypeName = @typename
				GOTO done
			END
	END
	ELSE
	BEGIN

		UPDATE #tmp1 SET ParentTypeName = B.TypeName FROM #tmp1 A, dbo.QDW_Map_TypeObjectApp B WHERE A.TypeName = B.TypeName
		UPDATE #tmp1 SET ParentTypeName = B.ParentTypeName FROM #tmp1 A, dbo.QDW_Map_TypeLeafLevel B WHERE A.TypeName = B.TypeName
		IF EXISTS (SELECT * FROM #tmp1 WHERE ParentTypeName IS NULL)
		BEGIN
			PRINT 'ERROR; Not all the type names have parenttype names'
			SELECT @counter = COUNT(*) FROM #tmp1 WHERE ParentTypeName IS NULL
			IF ((SELECT COUNT(*) FROM #tmp1) = @counter)	
				UPDATE #tmp1 SET ParentTypeName = 'NT_MachineFolder' 
			ELSE 
				DELETE #tmp1 WHERE ParentTypeName IS NULL
		END
		SELECT @counter = COUNT(DISTINCT ParentTypeName) FROM #tmp1
		IF (@counter = 1)	
		BEGIN
			SELECT @typename = TypeName FROM #tmp1
			GOTO done
		END
		SELECT @counter = COUNT(DISTINCT A.ParentTypeName)
			FROM dbo.QDW_Map_TypeObjectApp A, #tmp1 B
			WHERE A.TypeName = B.ParentTypeName
		IF (@counter = 1)	
		BEGIN
			SELECT @typename = A.ParentTypeName
				FROM dbo.QDW_Map_TypeObjectApp A, #tmp1 B
				WHERE A.TypeName = B.ParentTypeName
			GOTO done
		END
		ELSE
		BEGIN
			SELECT @typename = 'NT_MachineFolder'	
			GOTO done
		END
	END

done:
	BEGIN
		SELECT @applicationlevel = A.ApplicationLevel, @leaflevel = A.LeafLevel 
			FROM dbo.QDW_Map_TypeObjectApp A WHERE TypeName = @typename
		IF (@@ROWCOUNT = 0)	
			SELECT @applicationlevel = A.ApplicationLevel, @leaflevel = A.LeafLevel 
				FROM dbo.QDW_Map_TypeObjectApp A, dbo.QDW_Map_TypeLeafLevel B
				WHERE A.TypeName = B.ParentTypeName AND B.TypeName = @typename
		ELSE  IF (@applicationlevel IS NULL) 
		BEGIN
			exec master..nqp_sp_error @pidx
			PRINT 'ERROR; too many Matching Types; Map_TypeObjectApp Corrupt'
			GOTO err
		END

		IF (@applicationlevel IS NOT NULL) AND (@leaflevel IS NOT NULL)
			INSERT dbo.QDW_VKSObjectApp (KSName, VirtualKSID, ApplicationLevel, LeafLevel)
				VALUES (@ksname, @vksid, @applicationlevel, @leaflevel)
	END
err:
	FETCH NEXT FROM ks_cursor INTO @ksname, @vksid
END  
DEALLOCATE ks_cursor
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


