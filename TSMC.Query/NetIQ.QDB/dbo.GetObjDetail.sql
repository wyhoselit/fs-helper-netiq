IF OBJECT_ID ( 'dbo.GetObjDetail', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetObjDetail]
GO


CREATE PROCEDURE [dbo].[GetObjDetail]
		@objid int
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'GetObjDetail', @pidx output, @stime output

SELECT String1,String2,String3,String4,
         String5,String6,String7,String8
    FROM dbo.Object (NOLOCK)
    WHERE ObjID = @objid AND Status & 0x08000000=0
IF (@@ROWCOUNT<>1)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('GetObjDetail: invalid objid %d',18,-1,@objid)
	RETURN -1
END

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


