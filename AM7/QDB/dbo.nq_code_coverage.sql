IF OBJECT_ID ( 'dbo.nq_code_coverage', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[nq_code_coverage]
GO


CREATE PROCEDURE [dbo].[nq_code_coverage]
	@procname varchar(80),
	@index int,
	@total_code_sectors int
WITH ENCRYPTION
AS
if NOT exists (select * from sysobjects 
	where id = object_id('dbo.nq_code_coverage_table'))
BEGIN
	CREATE TABLE dbo.nq_code_coverage_table (
		ProcName	varchar(80),
		Idx		int,
		TotalCount	int)
	IF (@@ERROR <> 0)
	BEGIN
		RAISERROR('nq_code_coverage: fail to create table dbo.nq_code_coverage_table',
			18,-1)
		RETURN -1

	END
END

IF EXISTS (SELECT 1 FROM dbo.nq_code_coverage_table
	WHERE ProcName = @procname
	AND Idx = @index
	AND TotalCount = @total_code_sectors)
BEGIN
	RETURN 0
END

INSERT INTO dbo.nq_code_coverage_table 
	VALUES (@procname, @index, @total_code_sectors)
IF (@@ERROR <> 0)
BEGIN
	RAISERROR('nq_code_coverage: fail to INSERT %s, %d, %d',
		18,-1, @procname, @index, @total_code_sectors)
	RETURN -1

END

RETURN 0


GO


