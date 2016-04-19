IF OBJECT_ID ( 'dbo.FindServerInView', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FindServerInView]
GO


CREATE PROCEDURE [dbo].[FindServerInView]
	@objid int output,
	@name varchar(20),
	@server varchar(128)
WITH ENCRYPTION
AS

DECLARE @viewid int, @rc int
DECLARE @stime int, @pidx int

exec master..nqp_sp_try 'FindServerInView', @pidx output, @stime output

SET NOCOUNT ON
BEGIN TRANSACTION FindServerInView
SAVE TRANSACTION FindServerInView

SELECT @viewid=ViewID 
  FROM dbo.Views
  WHERE Name = @name
IF (@@ROWCOUNT <> 1)
BEGIN
  ROLLBACK TRANSACTION FindServerInView
  COMMIT TRANSACTION FindServerInView
  exec master..nqp_sp_error @pidx
  RAISERROR('FindServerInView: source view %s does not exist',18,-1,@name)
  RETURN -1
END

SELECT @objid=O.ObjID
  FROM dbo.ViewHierarchy V, dbo.Object O, dbo.ObjectType T
  WHERE V.ViewID = @viewid AND 
	V.ObjID = O.ObjID AND 
	O.Name = @server AND 
	V.Status & 0x08000000 = 0 AND
	O.Status & 0x08000000 = 0 AND
	O.TypeID  = T.TypeID AND
	( T.VTypeID = 1001 OR T.VTypeID IN (SELECT TypeID From fnListAllMachineType(0))) 

	

    
    
    

IF (@@ROWCOUNT <> 1)
   SELECT @objid = 0

COMMIT TRANSACTION FindServerInView
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


