IF OBJECT_ID ( 'dbo.KSG_Delete', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[KSG_Delete]
GO

CREATE PROCEDURE [dbo].[KSG_Delete]
	@virtualksid int,
	@versid int = 0xFFFF,
	@langid int = 0xFFFF
	WITH ENCRYPTION
As

DECLARE @mt int, @now int, @rc int, @stime int, @virksid int, @pidx int

exec master..nqp_sp_try 'KSG_Delete', @pidx output, @stime output

EXEC master..nq_time @mt out
EXEC master..nq_now @now out

EXEC @rc = dbo.ifadmin 'currentuser'
IF (@@ERROR<>0 OR @rc = -1 OR @rc IS NULL)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('KSG_Delete: failed dbo.ifadmin currentuser',18,-1)
	RETURN -1
END

BEGIN TRANSACTION KSG_Delete
SAVE TRANSACTION KSG_Delete

DECLARE KSG_Delcursor CURSOR FOR
	SELECT VirtualKSID FROM dbo.VirtualKS WHERE ParentVKSID = @virtualksid
OPEN KSG_Delcursor
IF (@@ERROR<>0)
BEGIN
	DEALLOCATE KSG_Delcursor
	GOTO err
END
FETCH NEXT FROM KSG_Delcursor INTO @virksid
WHILE (@@FETCH_STATUS = 0)
BEGIN
	EXEC @rc = dbo.DeleteKS @virksid, @versid, @langid
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		ROLLBACK TRANSACTION KSG_Delcursor
		COMMIT TRANSACTION KSG_Delcursor
		exec master..nqp_sp_error @pidx
		RAISERROR('KSG_Delcursor: failed to Delete for VirtualKSID = %d',18,-1,@virksid)
		RETURN -1
	END
	FETCH NEXT FROM KSG_Delcursor INTO @virksid
END
DEALLOCATE KSG_Delcursor
COMMIT TRANSACTION KSG_Delete
exec master..nqp_sp_done @pidx, @stime
RETURN 0

err:
ROLLBACK TRANSACTION KSG_Delete
COMMIT TRANSACTION KSG_Delete
exec master..nqp_sp_error @pidx
RAISERROR('KSG_Delete: failed in cursor or if then', 18, -1)
RETURN -1



GO


