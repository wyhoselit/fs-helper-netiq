IF OBJECT_ID ( 'dbo.UpdateObjectStatus', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateObjectStatus]
GO


CREATE Procedure [dbo].[UpdateObjectStatus]
      @objid int,
      @status int
 WITH ENCRYPTION 
 As
 DECLARE @stime int, @pidx int, @mt int
 exec master..nqp_sp_try 'UpdateObjectStatus', @pidx output, @stime output
 UPDATE dbo.Object SET Status=Status & @status
        WHERE ObjID = @objid
 IF (@@ERROR<>0)
 BEGIN
    exec master..nqp_sp_error @pidx
    RAISERROR('UpdateObjectStatus: UPDATE  Object failed; objid %d',18, -1, @objid)
    RETURN -1
 END
 exec master..nqp_sp_done @pidx, @stime
 RETURN 0


GO


