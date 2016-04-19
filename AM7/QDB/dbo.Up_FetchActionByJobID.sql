IF OBJECT_ID ( 'dbo.Up_FetchActionByJobID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[Up_FetchActionByJobID]
GO


CREATE Procedure [dbo].[Up_FetchActionByJobID]
       @jobid int 
WITH ENCRYPTION
As
Declare @pidx int, @stime int
Declare @rc int

EXEC master..nqp_sp_try 'Up_FetchActionByJobID', @pidx output, @stime output

EXEC @rc = dbo.ifadmin
IF (@@error<>0)
BEGIN
    RAISERROR('Up_FetchActionByJobID: ifadmin returns error',18,-1)
    Exec master..nqp_sp_error @pidx
    RETURN -1
END
IF (@rc=0)
BEGIN
    RAISERROR('Up_FetchActionByJobID: non-admin user cannot perform job upgrade.',18,-1)
    Exec master..nqp_sp_error @pidx
    RETURN -1
END
Select distinct 
       a.ActionID, 
       a.ParentActionID, 
       a.ActionName, 
       a.OwnerJobID, 
       a.PropID,
       b.VersID 
       From dbo.ActionTmpl a, 
            dbo.ActionBaseScript b
       Where a.ActionID = b.ActionID
         and a.OwnerJobID = @jobid

IF (@@error<>0) 
BEGIN
    RAISERROR('Up_FetchActionByJobID: Select distinct action id failed.',18,-1)
    Exec master..nqp_sp_error @pidx
    RETURN -1
END

Exec master..nqp_sp_done @pidx, @stime
Return 0



GO


