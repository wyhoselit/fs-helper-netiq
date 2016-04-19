IF OBJECT_ID ( 'dbo.MPex_SetParamOverrideKS', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[MPex_SetParamOverrideKS]
GO


CREATE PROCEDURE [dbo].[MPex_SetParamOverrideKS] @vksid int,@versid int,
		@propname nvarchar(40),	@proptype nvarchar(100),@paramindex int,
		@firstone int = 0
WITH ENCRYPTION
AS
BEGIN
SET NOCOUNT ON
DECLARE @stime int, @pidx int,@ksid int
DECLARE @etype int,@pvksid int,@rc int
DECLARE @ksname varchar(256),@ksgname varchar(256)
EXEC master..nqp_sp_try 'MPex_SetParamOverrideKS', @pidx output, @stime output
SELECT @etype = dbo.MPex_fnGetEntityType(N'KS')

IF (@vksid IS NULL)
BEGIN
	RAISERROR('MPex_SetParamOverrideKS: Need virtual ks id \n',18,-1)
	RETURN -1
END

SELECT @ksid = KSID from dbo.KS where VirtualKSID = @vksid AND VersID = @versid
IF (@@ERROR <> 0 OR (@ksid IS NULL))
BEGIN
	RAISERROR('MPex_SetParamOverride: Failed to get KSID vksid = %d',18,-1,@vksid)
	RETURN -1
END

SELECT @ksname = Name , @pvksid = ParentVKSID from dbo.VirtualKS where VirtualKSID = @vksid
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('MPex_SetParamOverride: Failed to do select on KS table vksid = %d',18,-1,@vksid)
	RETURN -1
END
IF (@ksname IS NULL)
BEGIN
	RAISERROR('MPex_SetParamOverride: Failed to get KS Name vksid = %d',18,-1,@vksid)
	RETURN -1
END
IF (@pvksid IS NOT NULL)
BEGIN
	
	SELECT @ksgname = Name from dbo.VirtualKS where VirtualKSID = @pvksid
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('MPex_SetParamOverride: Failed to get KSG Name vksid = %d',18,-1,@pvksid)
		RETURN -1
	END
END
ELSE
BEGIN
	SELECT @ksgname = NULL
END

BEGIN TRANSACTION
IF (@firstone = 1)
BEGIN
	
	EXECUTE @rc = MPex_DeleteParamOverrides @ksid,@versid,@etype
	IF (@rc <> 0)
	BEGIN
		ROLLBACK TRANSACTION
		RAISERROR('MPex_SetParamOverrideKS: Failed to delete old entries KS id %d',18,-1,
					@vksid)
		RETURN -1
	END
END
if (@propname IS NOT NULL)
BEGIN
	
	INSERT INTO dbo.ParameterOverrides(entityid,entitytype,versid,actionkp,ksname,propname,
		proptype,objid,status,valuestamp,parentjobid,paramindex,ksgname)
		VALUES (@ksid,@etype,@versid,'',@ksname,@propname,@proptype,NULL,
				0,NULL,NULL,@paramindex,@ksgname)
	IF (@@ERROR <> 0)
	BEGIN
		ROLLBACK TRANSACTION
		RAISERROR('MPex_SetParamOverrideKS: Failed to insert entry for KS id %d, parameter index %d',18,-1,
				@vksid,@paramindex)
		RETURN -1
	END
END
COMMIT TRANSACTION
exec master..nqp_sp_done @pidx
RETURN 0
END


GO


