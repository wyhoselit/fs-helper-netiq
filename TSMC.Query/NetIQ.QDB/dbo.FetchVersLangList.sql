IF OBJECT_ID ( 'dbo.FetchVersLangList', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchVersLangList]
GO


CREATE PROCEDURE [dbo].[FetchVersLangList] @doc text
WITH ENCRYPTION 
AS

SET NOCOUNT ON
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'FetchVersLangList', @pidx output, @stime output

DECLARE @objTable table (
	id int NOT NULL, 
	ObjID int NOT NULL, 
	VersID int NOT NULL DEFAULT (-1)
)  
DECLARE @idoc int

EXEC sp_xml_preparedocument @idoc OUTPUT, @doc  
IF (@@ERROR<>0)
BEGIN
	RAISERROR('FetchVersLangList: Preparation of XML document failed', 18, -1)
	EXEC sp_xml_removedocument @idoc  
	exec master..nqp_sp_error @pidx
	RETURN -1
END

INSERT @objTable (id, ObjID)
SELECT    k as id, i as ObjID
FROM       OPENXML (@idoc, '/ObjList/O',1)
	    WITH (
		k int,
		i int
		)
IF (@@ERROR<>0)
BEGIN
	RAISERROR('FetchVersLangList: Insertion into @objTable failed', 18, -1)
	EXEC sp_xml_removedocument @idoc  
	exec master..nqp_sp_error @pidx
	RETURN -1
END

EXEC sp_xml_removedocument @idoc  
IF (@@ERROR<>0)
BEGIN
	RAISERROR('FetchVersLangList: Removing XML document failed', 18, -1)
	exec master..nqp_sp_error @pidx
	RETURN -1
END
UPDATE A
	SET VersID = B.VersID
	FROM @objTable A, dbo.MCVersLang B (NOLOCK)
	WHERE A.ObjID = B.MCMachineObjID
IF (@@ERROR<>0)
BEGIN
	RAISERROR('FetchVersLangList: Updating of @objTable failed', 18, -1)
	exec master..nqp_sp_error @pidx
	RETURN -1
END
SELECT VersID
	FROM @objTable
	ORDER BY id
IF (@@ERROR<>0)
BEGIN
	RAISERROR('FetchVersLangList: Returning the list failed', 18, -1)
	EXEC sp_xml_removedocument @idoc  
	exec master..nqp_sp_error @pidx
	RETURN -1
END

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


