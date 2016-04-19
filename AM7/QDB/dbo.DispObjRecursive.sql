IF OBJECT_ID ( 'dbo.DispObjRecursive', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[DispObjRecursive]
GO


CREATE PROCEDURE [dbo].[DispObjRecursive]
	@rootobjid int,
	@viewid int
WITH ENCRYPTION
AS

SET NOCOUNT ON
DECLARE @level int, @objid int, @line CHAR(100)
DECLARE @stime int, @pidx int
DECLARE @myerror int, @myrowcount int
exec master..nqp_sp_try 'DispObjRecursive', @pidx output, @stime output

SELECT @objid = @rootobjid
CREATE TABLE #T (objid int, lev int)
INSERT INTO #T VALUES (@objid, 1)
SELECT @level = 1
WHILE @level > 0
BEGIN
	IF EXISTS (SELECT * FROM #T WHERE lev = @level) 
	BEGIN
		SELECT @objid = objid
			FROM #T
			WHERE lev = @level
		DELETE FROM #T 
			WHERE lev = @level AND objid = @objid
		IF @objid <> @rootobjid
		BEGIN
			SELECT @line = space(@level - 1) + CONVERT(char,@objid)
			PRINT @line
		END
		INSERT #T
			SELECT ObjID, @level+1
			FROM ViewHierarchy
			WHERE ParentObjID = @objid AND ViewID = @viewid AND Status&0x08000000=0
		SELECT @myerror = @@ERROR, @myrowcount = @@ROWCOUNT
		IF (@myerror <> 0)
		BEGIN
			exec master..nqp_sp_error @pidx 
			RAISERROR('DispObjRecursive: select from ViewHierarchy failed',18,-1)
			RETURN -1
		END
		IF (@myrowcount > 0)
			SELECT @level = @level + 1
	END
	ELSE
		SELECT @level = @level -1
END

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


