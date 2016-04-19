IF OBJECT_ID ( 'dbo.MPex_GetJobParamOverrideValue', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[MPex_GetJobParamOverrideValue]
GO


CREATE PROCEDURE [dbo].[MPex_GetJobParamOverrideValue] @jobid int,@actionkp varchar(40) = NULL
WITH ENCRYPTION
AS
BEGIN
SET NOCOUNT ON
DECLARE @stime int, @pidx int
DECLARE @t table (propname nvarchar(40),proptype nvarchar(100),paramindex int, propvalue nvarchar(3000),laststamp binary(8))

EXEC master..nqp_sp_try 'MPex_GetJobParamOverrideValue', @pidx output, @stime output
IF (@actionkp IS NULL)
	SELECT @actionkp = ''
INSERT INTO @t SELECT A.propname,A.proptype,A.paramindex,B.PropValue as propvalue,
	B.RowStamp as laststamp
	FROM
		(SELECT propname,proptype,paramindex,objid,
			dbo.MetaD_fnGetMPropertyIDFromNameEntityValue(propname,N'computer',proptype) as PropID
			FROM dbo.ParameterOverrides	
			WHERE
			entityid = @jobid AND entitytype = dbo.MPex_fnGetEntityType(N'JOB') AND 
			UPPER(proptype) = N'STRING' AND actionkp = @actionkp AND status & dbo.MPex_fnGetOverrideStatusFromName(N'OVERRIDE_STATUS_DELETED') = 0 ) AS A
		LEFT OUTER JOIN dbo.MPropertyValueString B
		ON A.PropID = B.PropID AND B.PropEntityID = A.objid 
		AND (B.Status & dbo.MetaD_fnGetMPropertyValueStatusFromName(N'PROPVALUE_STATUS_DELETED') = 0)
IF (@@ERROR <> 0)
BEGIN
	EXEC master..nqp_sp_error @pidx
	RAISERROR('MPex_GetJobParamOverrideValues: Failed to get values for string type',18,-1)
	RETURN -1
END
INSERT INTO @t SELECT A.propname,A.proptype,A.paramindex,
	CONVERT(nvarchar(3000),B.PropValue) as propvalue,B.RowStamp as laststamp
	FROM
		(SELECT propname,proptype,paramindex,objid,
			dbo.MetaD_fnGetMPropertyIDFromNameEntityValue(propname,N'computer',proptype) as PropID
			FROM dbo.ParameterOverrides	
			WHERE
			entityid = @jobid AND entitytype = dbo.MPex_fnGetEntityType(N'JOB') AND 
			UPPER(proptype) = N'INTEGER' AND actionkp = @actionkp AND status & dbo.MPex_fnGetOverrideStatusFromName(N'OVERRIDE_STATUS_DELETED') = 0) AS A
		LEFT OUTER JOIN dbo.MPropertyValueInt B
		ON A.PropID = B.PropID AND B.PropEntityID = A.objid 
		AND (B.Status & dbo.MetaD_fnGetMPropertyValueStatusFromName(N'PROPVALUE_STATUS_DELETED') = 0)
IF (@@ERROR <> 0)
BEGIN
	EXEC master..nqp_sp_error @pidx
	RAISERROR('MPex_GetJobParamOverrideValues: Failed to get values for integer type',18,-1)
	RETURN -1
END

INSERT INTO @t SELECT A.propname,A.proptype,A.paramindex,
	CONVERT(nvarchar(3000),B.PropValue) as propvalue,B.RowStamp as laststamp
	FROM
		(SELECT propname,proptype,paramindex,objid,
			dbo.MetaD_fnGetMPropertyIDFromNameEntityValue(propname,N'computer',proptype) as PropID
			FROM dbo.ParameterOverrides	
			WHERE
			entityid = @jobid AND entitytype = dbo.MPex_fnGetEntityType(N'JOB') AND 
			(UPPER(proptype) = N'FLOAT' OR UPPER(proptype) = N'DECIMAL' ) 
			AND actionkp = @actionkp AND status & dbo.MPex_fnGetOverrideStatusFromName(N'OVERRIDE_STATUS_DELETED') = 0) AS A
		LEFT OUTER JOIN dbo.MPropertyValueFloat B
		ON A.PropID = B.PropID AND B.PropEntityID = A.objid 
		AND (B.Status & dbo.MetaD_fnGetMPropertyValueStatusFromName(N'PROPVALUE_STATUS_DELETED') = 0)
IF (@@ERROR <> 0)
BEGIN
	EXEC master..nqp_sp_error @pidx
	RAISERROR('MPex_GetJobParamOverrideValues: Failed to get values for float type',18,-1)
	RETURN -1
END


UPDATE ParameterOverrides SET valuestamp = B.laststamp
FROM
dbo.ParameterOverrides AS A INNER JOIN @t	AS B
ON A.paramindex = B.paramindex
WHERE
A.entityid = @jobid AND entitytype = dbo.MPex_fnGetEntityType(N'JOB')
AND A.actionkp = ISNULL(@actionkp,actionkp)
IF (@@ERROR <> 0)
BEGIN
	EXEC master..nqp_sp_error @pidx
	RAISERROR('MPex_GetJobParamOverrideValues: Failed to update last value stamp',18,-1)
	RETURN -1
END

SELECT paramindex,propvalue,proptype
FROM @t
IF (@@ERROR <> 0)
BEGIN
	EXEC master..nqp_sp_error @pidx
	RAISERROR('MPex_GetJobParamOverrideValues: Failed to return result set',18,-1)
	RETURN -1
END
exec master..nqp_sp_done @pidx
RETURN 0
END


GO


