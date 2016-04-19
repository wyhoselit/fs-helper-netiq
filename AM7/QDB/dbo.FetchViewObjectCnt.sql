IF OBJECT_ID ( 'dbo.FetchViewObjectCnt', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchViewObjectCnt]
GO


CREATE PROCEDURE [dbo].[FetchViewObjectCnt]
	@viewid int,
	@modifiedtime int,
	@rootsrvobjid int = NULL
WITH ENCRYPTION
AS
DECLARE @rc int, @typeid int
DECLARE @stime int, @pidx int

exec master..nqp_sp_try 'FetchViewObjectCnt', @pidx output, @stime output
IF (@@microsoftversion = 406271) SET FORCEPLAN ON

IF (@rootsrvobjid IS NOT NULL)
BEGIN
	SELECT @typeid=TypeID FROM dbo.Object WITH (NOLOCK) WHERE ObjID=@rootsrvobjid AND Status&0x08000000=0
	IF (@@ROWCOUNT<>1 OR @typeid=1)
	BEGIN
		RAISERROR('FetchViewObjectCnt: invalid rootsrvobjid %d',18,-1,@rootsrvobjid)
		exec master..nqp_sp_error @pidx
		RETURN -1
	END
END

IF (@modifiedtime < (SELECT ins_upt FROM dbo.modtime WITH (NOLOCK) WHERE tabid=3))                                                                                                                                                                 
	IF (@modifiedtime > 0)                                                                                                                                                                                                                               
	BEGIN
		IF (@rootsrvobjid IS NULL)
			SELECT @rc = COUNT(V.ObjID)
				FROM dbo.ViewHierarchy V WITH (NOLOCK) JOIN dbo.Object O WITH (NOLOCK, index=Object_ModificationTime_idx) ON V.ObjID = O.ObjID

				WHERE V.ViewID = @viewid				

				AND V.Status & 0x08000000 = 0
				AND O.Status & 0x08000000 = 0
				AND O.ModificationTime > @modifiedtime
		ELSE
		BEGIN
			IF (@typeid IN (SELECT TypeID From fnListAllMachineType(0)))
				
				SELECT @rc = COUNT(V.ObjID)
					FROM dbo.ViewHierarchy V WITH (NOLOCK) JOIN dbo.Object O WITH (NOLOCK, index=Object_ModificationTime_idx) ON V.ObjID = O.ObjID

					WHERE V.ViewID = @viewid 					
					AND O.RootMachineObjID = @rootsrvobjid

					AND V.Status & 0x08000000 = 0
					AND O.Status & 0x08000000 = 0
					AND O.ModificationTime > @modifiedtime
			ELSE
				SELECT @rc = COUNT(V.ObjID)
					FROM dbo.ViewHierarchy V WITH (NOLOCK) JOIN dbo.Object O WITH (NOLOCK, index=Object_ModificationTime_idx) ON V.ObjID = O.ObjID

					WHERE V.ViewID = @viewid 					
					AND O.RootSrvObjID = @rootsrvobjid

					AND V.Status & 0x08000000 = 0
					AND O.Status & 0x08000000 = 0
					AND O.ModificationTime > @modifiedtime

		END
	END
	ELSE
	BEGIN
		IF (@rootsrvobjid IS NULL)
			SELECT @rc = COUNT(V.ObjID)                                                                                                                                                                                                                       
				FROM dbo.ViewHierarchy V WITH (NOLOCK) JOIN dbo.Object O WITH (NOLOCK) ON V.ObjID = O.ObjID

				WHERE V.ViewID = @viewid				

				AND V.Status & 0x08000000 = 0
				AND O.Status & 0x08000000 = 0
		ELSE
		BEGIN
			IF (@typeid IN (SELECT TypeID From fnListAllMachineType(0)))
			
				SELECT @rc = COUNT(V.ObjID)                                                                                                                                                                                                                       
					FROM dbo.ViewHierarchy V WITH (NOLOCK) JOIN dbo.Object O WITH (NOLOCK) ON V.ObjID = O.ObjID

					WHERE V.ViewID = @viewid					
					AND O.RootMachineObjID = @rootsrvobjid

					AND V.Status & 0x08000000 = 0
					AND O.Status & 0x08000000 = 0
			ELSE
				SELECT @rc = COUNT(V.ObjID)                                                                                                                                                                                                                       
					FROM dbo.ViewHierarchy V WITH (NOLOCK) JOIN dbo.Object O WITH (NOLOCK) ON V.ObjID = O.ObjID

					WHERE V.ViewID = @viewid					
					AND O.RootSrvObjID = @rootsrvobjid

					AND V.Status & 0x08000000 = 0
					AND O.Status & 0x08000000 = 0
		END
	END
ELSE                                                                                                                                                                                                                                                          
  SELECT @rc = 0
exec master..nqp_sp_done @pidx, @stime
RETURN @rc


GO


