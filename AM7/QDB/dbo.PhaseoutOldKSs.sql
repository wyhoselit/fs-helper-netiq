IF OBJECT_ID ( 'dbo.PhaseoutOldKSs', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[PhaseoutOldKSs]
GO


CREATE PROCEDURE [dbo].[PhaseoutOldKSs] @versid int = 0x1
WITH ENCRYPTION
AS
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'PhaseoutOldKSs', @pidx output, @stime output
SET NOCOUNT ON
IF (@versid IS NULL) OR (@versid <> 1) 
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('PhaseoutOldKSs: Error in executing as @versid is NULL',18,-1)
	RETURN -1
END
IF (dbo.IsSingleVersID(@versid) = 0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('PhaseoutOldKSs: Error in executing as @versid = %d is not a single VersID (i.e. is a mask)',18,-1, @versid)
	RETURN -1
END
DECLARE @OldKS TABLE (
	VirtualKSID int NOT NULL,
	ParentVKSID int NULL,
	KSName varchar(256) NOT NULL,
	Status int NOT NULL
)
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('PhaseoutOldKSs: Error in creating @OldKS table', 18, -1)
	RETURN -1
END

INSERT @OldKS (VirtualKSID, ParentVKSID, KSName, Status) 
	SELECT VirtualKSID, ParentVKSID, Name, Status
	FROM dbo.VirtualKS
	WHERE VersID & @versid = @versid
	AND Status&0x00000008 = 0 
	AND VirtualKSID NOT IN (SELECT VirtualKSID FROM dbo.__VirtualKS)
	ORDER BY VirtualKSID
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('PhaseoutOldKSs: Error in inserting rows into @OldKS', 18, -1)
	RETURN -1
END



DELETE @OldKS 
	WHERE VirtualKSID IN (SELECT DISTINCT VirtualKSID FROM dbo.MonitoringPolicy (NOLOCK))
	OR ParentVKSID IN (SELECT DISTINCT VirtualKSID FROM dbo.MonitoringPolicy (NOLOCK))
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('PhaseoutOldKSs: Error in deleting rows from @OldKS', 18, -1)
	RETURN -1
END

BEGIN TRANSACTION PhaseoutOldKSs
SAVE TRANSACTION PhaseoutOldKSs

INSERT dbo.__KS (KSID, Name, OriginKSName, VersID, LangID, Status, Platform, CreateTime, CreateUserID, Comment, ModificationTime, SourceID, BuildID, VirtualKSID, Description, Help, Delimiter, PathDelimiter, KSDataSourceXMLPt, KSParameterXMLPt, KSScheduleXMLPt, KSActionXMLPt, KSAdvancedXMLPt, KSObjListXMLPt, ReservedInteger1, ReservedInteger2, ReservedVarchar)
	SELECT A.KSID, A.Name, A.OriginKSName, A.VersID, A.LangID, A.Status, A.Platform, A.CreateTime, A.CreateUserID, A.Comment, A.ModificationTime, A.SourceID, A.BuildID, A.VirtualKSID, A.Description, A.Help, A.Delimiter, A.PathDelimiter, A.KSDataSourceXMLPt, A.KSParameterXMLPt, A.KSScheduleXMLPt, A.KSActionXMLPt, A.KSAdvancedXMLPt, A.KSObjListXMLPt, A.ReservedInteger1, A.ReservedInteger2, A.ReservedVarchar
	FROM dbo.KS A (NOLOCK), @OldKS B
	WHERE A.VirtualKSID = B.VirtualKSID
	AND A.VersID = @versid
	AND A.Status & 0x00000008 = 0 
IF (@@ERROR<>0)
BEGIN	
	ROLLBACK TRANSACTION PhaseoutOldKSs
	COMMIT TRANSACTION PhaseoutOldKSs
	exec master..nqp_sp_error @pidx
	RAISERROR('PhaseoutOldKSs: Error in inserting into dbo.__KS', 18, -1)
	RETURN -1
END
INSERT dbo.__KS_ObjectType (KSID, TypeID, Status)
	SELECT A.KSID, A.TypeID, A.Status
	FROM dbo.KS_ObjectType A (NOLOCK), dbo.__KS B, @OldKS C
	WHERE A.KSID = B.KSID
	AND B.VirtualKSID = C.VirtualKSID
IF (@@ERROR<>0)
BEGIN	
	ROLLBACK TRANSACTION PhaseoutOldKSs
	COMMIT TRANSACTION PhaseoutOldKSs
	exec master..nqp_sp_error @pidx
	RAISERROR('PhaseoutOldKSs: Error in inserting into dbo.__KS_ObjectType', 18, -1)
	RETURN -1
END
INSERT dbo.__VirtualKS (VirtualKSID, Name, ParentVKSID, VersID, LangID, Status, Platform, CreateTime, CreateUserID, Comment, IconID, ModificationTime, IsDeleted)
	SELECT A.VirtualKSID, A.Name, A.ParentVKSID, A.VersID, A.LangID, A.Status, A.Platform, A.CreateTime, A.CreateUserID, A.Comment, A.IconID, A.ModificationTime, 0
	FROM dbo.VirtualKS A (NOLOCK), @OldKS B
	WHERE A.VirtualKSID = B.VirtualKSID
IF (@@ERROR<>0)
BEGIN	
	ROLLBACK TRANSACTION PhaseoutOldKSs
	COMMIT TRANSACTION PhaseoutOldKSs
	exec master..nqp_sp_error @pidx
	RAISERROR('PhaseoutOldKSs: Error in inserting into dbo.__VirtualKS', 18, -1)
	RETURN -1
END
INSERT dbo.__VirtualKS_ObjectType (VirtualKSID, TypeID)
	SELECT A.VirtualKSID, A.TypeID
	FROM dbo.VirtualKS_ObjectType A (NOLOCK), @OldKS B
	WHERE A.VirtualKSID = B.VirtualKSID
IF (@@ERROR<>0)
BEGIN	
	ROLLBACK TRANSACTION PhaseoutOldKSs
	COMMIT TRANSACTION PhaseoutOldKSs
	exec master..nqp_sp_error @pidx
	RAISERROR('PhaseoutOldKSs: Error in inserting into dbo.__VirtualKS_ObjectType', 18, -1)
	RETURN -1
END
COMMIT TRANSACTION PhaseoutOldKSs



DECLARE @vksid int, @isBag int
DECLARE ksCursor CURSOR FOR
	SELECT VirtualKSID, CASE WHEN Status&0x200 = 0x200 THEN 1 ELSE 0 END as IsBag
	FROM dbo.__VirtualKS
	WHERE Status & 0x00000400 <> 0x00000400  
	AND VersID & @versid = @versid
IF (@@ERROR<>0)
BEGIN	
	exec master..nqp_sp_error @pidx
	RAISERROR('PhaseoutOldKSs: Error while declaring ksCursor', 18, -1)
	RETURN -1
END
OPEN ksCursor
IF (@@ERROR<>0)
BEGIN	
	DEALLOCATE ksCursor
	exec master..nqp_sp_error @pidx
	RAISERROR('PhaseoutOldKSs: Error while opening ksCursor', 18, -1)
	RETURN -1
END

FETCH NEXT FROM ksCursor INTO @vksid, @isBag
IF (@@ERROR<>0)
BEGIN	
	DEALLOCATE ksCursor
	exec master..nqp_sp_error @pidx
	RAISERROR('PhaseoutOldKSs: Error while fetching from ksCursor', 18, -1)
	RETURN -1
END

WHILE (@@FETCH_STATUS = 0)
BEGIN
	EXEC dbo.DeleteKS @vksid, @versid
	IF (@@ERROR<>0)
	BEGIN	
		DEALLOCATE ksCursor
		exec master..nqp_sp_error @pidx
		RAISERROR('PhaseoutOldKSs: Error while executing DeleteKS with @vksid = %d and @versid = %d', 18, -1, @vksid, @versid)
		RETURN -1
	END

	IF (@isBag = 1) AND 
		NOT EXISTS (SELECT 1 FROM dbo.VirtualKS WHERE ParentVKSID = @vksid) AND  
		EXISTS (SELECT 1 FROM dbo.VirtualKS WHERE VirtualKSID = @vksid) 
	BEGIN
		
		EXEC dbo.DeleteKS @vksid
		IF (@@ERROR<>0)
		BEGIN	
			DEALLOCATE ksCursor
			exec master..nqp_sp_error @pidx
			RAISERROR('PhaseoutOldKSs: Error while delete KSBag @vksid = %d', 18, -1, @vksid)
			RETURN -1
		END
	END
	FETCH NEXT FROM ksCursor INTO @vksid, @isBag
	IF (@@ERROR<>0)
	BEGIN	
		DEALLOCATE ksCursor
		exec master..nqp_sp_error @pidx
		RAISERROR('PhaseoutOldKSs: Error while fetching loop from ksCursor', 18, -1)
		RETURN -1
	END
END
DEALLOCATE ksCursor

RETURN 0


GO


