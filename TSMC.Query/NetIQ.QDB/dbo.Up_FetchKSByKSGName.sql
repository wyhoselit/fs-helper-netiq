IF OBJECT_ID ( 'dbo.Up_FetchKSByKSGName', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[Up_FetchKSByKSGName]
GO


CREATE Procedure [dbo].[Up_FetchKSByKSGName]
      @ksgname varchar(256)
WITH ENCRYPTION
As
Declare @rc int
Declare @virtualksid int
Declare @virtual_str varchar(20)
Declare @pidx int, @stime int
Declare @buildid varchar(20)
Exec master..nqp_sp_try 'Up_FetchKSByKSGName', @pidx output, @stime output


EXEC @rc = dbo.ifadmin

IF (@@error<>0)
BEGIN
    RAISERROR('Up_FetchKSByKSGName: ifadmin returns error',18,-1)
    Exec master..nqp_sp_error @pidx
    RETURN -1
END

IF (@rc = 0)
BEGIN
    RAISERROR('Up_FetchKSByKSGName: non-admin user cannot perform job upgrade.',18,-1)
    Exec master..nqp_sp_error @pidx
    RETURN -1
END

Select @virtualksid = VirtualKSID
       From dbo.VirtualKS 
       Where UPPER(Name) = UPPER(@ksgname)

IF (@@error<>0 or @@rowcount<>1)
BEGIN
    RAISERROR('Up_FetchKSByKSGName: VirtualKSID for ksg %s is not found.',18,-1,@ksgname)
    Exec master..nqp_sp_error @pidx
    RETURN -1
END
Select K.KSID, 
       K.Name, 
       V.VirtualKSID,
       V.ParentVKSID, 
       K.VersID,
       K.BuildID
       From 
       dbo.VirtualKS V(NOLOCK), 
       dbo.KS K(NOLOCK)
       Where ParentVKSID = @virtualksid
       And V.VirtualKSID = K.VirtualKSID
Exec master..nqp_sp_done @pidx, @stime
Return 0


GO


