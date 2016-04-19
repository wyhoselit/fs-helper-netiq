IF OBJECT_ID ( 'dbo.UpdateCustActionSchedule', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateCustActionSchedule]
GO


CREATE Procedure [dbo].[UpdateCustActionSchedule]
     @newname varchar(128),
     @oldname varchar(128)
 WITH ENCRYPTION 
 As
 DECLARE @stime int, @pidx int, @mt int
 exec master..nqp_sp_try 'UpdateCustActionSchedule', @pidx output, @stime output
 UPDATE dbo.CustomActionSchedule SET name=@newname 
        WHERE UPPER(name)=UPPER(@oldname)
 IF (@@ERROR<>0)
 BEGIN
    exec master..nqp_sp_error @pidx
    RAISERROR('UpdateCustActionSchedule: UPDATE  CustomActionSchedule failed.',18, -1)
    RETURN -1
 END
 exec master..nqp_sp_done @pidx, @stime
 RETURN 0


GO


