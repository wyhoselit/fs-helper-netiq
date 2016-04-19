IF OBJECT_ID ( 'dbo.UpdateViewType', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateViewType]
GO


CREATE Procedure [dbo].[UpdateViewType]
      @viewtype varchar(40),
      @viewid   int
 WITH ENCRYPTION 
 As
 DECLARE @stime int, @pidx int, @mt int
 exec master..nqp_sp_try 'UpdateViewType', @pidx output, @stime output
 UPDATE dbo.Views SET ViewType=@viewtype 
 WHERE ViewID=@viewid
 IF (@@ERROR<>0)
 BEGIN
    exec master..nqp_sp_error @pidx
    RAISERROR('UpdateViewType: UPDATE  Views failed. viewid = %d, viewtype = %s',18, -1, @viewid, @viewtype)
    RETURN -1
 END
 exec master..nqp_sp_done @pidx, @stime
 RETURN 0
 


GO


