IF OBJECT_ID ( 'dbo.CreateSystemEvent', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreateSystemEvent]
GO


CREATE PROCEDURE [dbo].[CreateSystemEvent] 
	@eventmsg varchar(255) = 'NQ System generic Event Message', 
	@agtmsg varchar(255) = 'NQ System generic Agent Message', 
	@severity int = 1
WITH ENCRYPTION
AS
SET NOCOUNT ON

DECLARE @machobjid int, @objname varchar(128),@typename varchar(40)
DECLARE @eventid int, @parenteventid int, @now int, @occurrence int




SELECT @machobjid = O.ObjID, @objname = Name, @typename= f.TypeName
 FROM dbo.Object O(NOLOCK), fnListAllMachineType(0) f
  WHERE Status&0x08000002=2	
	AND O.TypeID = f.TypeID

IF (@@ROWCOUNT = 0 OR @@ERROR <> 0)
BEGIN
	SET ROWCOUNT 1
	SELECT @machobjid = RootSrvObjID, @objname = Name, @typename= f.TypeName

	 FROM dbo.Object O(NOLOCK), fnListAllMachineType(0) f
	  WHERE ObjID = RootMachineObjID
	  AND RootMachineObjID IS NOT NULL
	  AND Status&0x08000000=0
	  AND O.TypeID = f.TypeID			 
	SET ROWCOUNT 0
END 
EXEC master..nq_now @now out
SET @occurrence = 1
EXEC dbo.CreateEvent @eventid output, @parenteventid output,
				  NULL , @machobjid, 
				  @now, NULL,@typename,
				  @objname,':', @severity,
				  @eventmsg, NULL , @occurrence output,
				  @agtmsg,NULL,NULL
RETURN 0


GO


