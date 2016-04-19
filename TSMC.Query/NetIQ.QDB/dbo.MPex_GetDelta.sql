IF OBJECT_ID ( 'dbo.MPex_GetDelta', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[MPex_GetDelta]
GO


CREATE PROCEDURE [dbo].[MPex_GetDelta] @tablename nvarchar(100)
WITH ENCRYPTION
AS
BEGIN
	DECLARE @pidx int,@stime int
	DECLARE @mark binary(8)
	DECLARE @smsg varchar(100)
	SET NOCOUNT ON
	
	EXEC master..nqp_sp_try 'MPex_GetDelta', @pidx output, @stime output
	IF (@tablename is NULL)
	BEGIN
		RAISERROR('MPex_GetDelta: Table name is null',18,-1)
		RETURN -1
	END
	SELECT @mark = LastMarkQDB FROM dbo.MPropertyLastSync WHERE UPPER(TableName) = UPPER(@tablename)
	IF (@@ERROR <> 0)
	BEGIN
		SELECT @smsg = CONVERT(VARCHAR(100),@tablename)
		RAISERROR('MPex_GetDelta: Failed to get last mark for table: %s',18,-1,@tablename)
		RETURN -2
	END
	IF (@mark IS NULL)
	BEGIN
		SELECT @mark = 0x0000000000000000	
	END
	IF (UPPER(@tablename) = N'PARAMETEROVERRIDES')
	BEGIN
		SELECT overrideid,entityid,entitytype,versid,actionkp,ksname,propname,proptype,objid,status,
					parentjobid,paramindex,ksgname,rowstamp
		FROM dbo.ParameterOverrides
		WHERE
			rowstamp > @mark AND 
			(((entitytype = dbo.MPex_fnGetEntityType(N'JOB')) AND 
					parentjobid IS NOT NULL) 
			OR ((entitytype = dbo.MPex_fnGetEntityType(N'KS')) AND 
				parentjobid IS NULL))
	END
	RETURN 0
END


GO


