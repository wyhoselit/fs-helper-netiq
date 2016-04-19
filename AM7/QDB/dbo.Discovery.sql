IF OBJECT_ID ( 'dbo.Discovery', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[Discovery]
GO


CREATE PROCEDURE [dbo].[Discovery]
	@viewname varchar(20),
	@jobid int,
	@version varchar(255),
	@mobjid int = NULL
WITH ENCRYPTION
AS
DECLARE @rc int, @viewid int, @rootsrvobjid int, @count int

IF (ISNULL(@jobid,-1) < 1) AND (ISNULL(@mobjid,-1) < 1)
BEGIN
	RAISERROR('Discovery: can not proceed as either jobid or mobjid must be non-null for viewname %s, jobid %d, version %s, machineobjdid %d',18,-1,@viewname,@jobid,@version,@mobjid)
	RETURN -1
END


EXEC @rc = dbo.ndFillObjTable @viewname, @jobid, @version, @rootsrvobjid output, @mobjid
IF (@rc <> 0)
BEGIN
	RAISERROR('Discovery: ndFillObjTable failed, viewname %s, jobid %d, version %s',18,-1,@viewname,@jobid,@version)
	RETURN -1
END



RETURN 0


GO


