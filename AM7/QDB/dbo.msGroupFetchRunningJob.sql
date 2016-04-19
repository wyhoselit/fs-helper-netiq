IF OBJECT_ID ( 'dbo.msGroupFetchRunningJob', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[msGroupFetchRunningJob]
GO


CREATE PROCEDURE [dbo].[msGroupFetchRunningJob]
	@cnt	   int,
	@machine1  varchar (128), 
	@machine2  varchar (128),
	@machine3  varchar (128),
	@machine4  varchar (128),
	@machine5  varchar (128),
	@machine6  varchar (128),
	@machine7  varchar (128),
	@machine8  varchar (128),
	@machine9  varchar (128),
	@machine10 varchar (128)
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @pidx int, @stime int
DECLARE @objid1 int, @objid2 int, @objid3 int, @objid4 int,
        @objid5 int, @objid6 int, @objid7 int, @objid8 int,
		@objid9 int, @objid10 int
exec master..nqp_sp_try 'msGroupFetchRunningJob', @pidx output, @stime output

IF (@cnt < 0 OR @cnt > 10)
BEGIN
  exec master..nqp_sp_error @pidx
  RAISERROR('msGroupFetchRunningJob: invalid count %d',18,-1,@cnt)
  RETURN -1
END

SELECT @objid1=0, @objid2=0, @objid3=0, @objid4=0, @objid5=0,
	   @objid6=0, @objid7=0, @objid8=0, @objid9=0, @objid10=0

if @cnt > 0
BEGIN
	SELECT @machine1=UPPER(@machine1)
	SELECT @objid1=ObjID from dbo.Object (NOLOCK) WHERE Name = @machine1 
		AND TypeID IN (SELECT TypeID From dbo.fnListAllMachineType(0))
		AND Status & 0x08000000=0
END
if @cnt > 1
BEGIN
	SELECT @machine2=UPPER(@machine2)
	SELECT @objid2=ObjID from dbo.Object (NOLOCK) WHERE Name = @machine2 
		AND TypeID IN (SELECT TypeID From dbo.fnListAllMachineType(0))
		AND Status & 0x08000000=0
END
if @cnt > 2
BEGIN
	SELECT @machine3=UPPER(@machine3)
	SELECT @objid3=ObjID from dbo.Object (NOLOCK) WHERE Name = @machine3 
		AND TypeID IN (SELECT TypeID From dbo.fnListAllMachineType(0))
		AND Status & 0x08000000=0
END
if @cnt > 3
BEGIN
	SELECT @machine4=UPPER(@machine4)
	SELECT @objid4=ObjID from dbo.Object (NOLOCK) WHERE Name = @machine4 
		AND TypeID IN (SELECT TypeID From dbo.fnListAllMachineType(0))
		AND Status & 0x08000000=0
END
if @cnt > 4
BEGIN
	SELECT @machine5=UPPER(@machine5)
	SELECT @objid5=ObjID from dbo.Object (NOLOCK) WHERE Name = @machine5 
		AND TypeID IN (SELECT TypeID From dbo.fnListAllMachineType(0))
		AND Status & 0x08000000=0
END
if @cnt > 5
BEGIN
	SELECT @machine6=UPPER(@machine6)
	SELECT @objid6=ObjID from dbo.Object (NOLOCK) WHERE Name = @machine6 
		AND TypeID IN (SELECT TypeID From dbo.fnListAllMachineType(0))
		AND Status & 0x08000000=0
END
if @cnt > 6
BEGIN
	SELECT @machine7=UPPER(@machine7)
	SELECT @objid7=ObjID from dbo.Object (NOLOCK) WHERE Name = @machine7 
		AND TypeID IN (SELECT TypeID From dbo.fnListAllMachineType(0))
		AND Status & 0x08000000=0
END
if @cnt > 7
BEGIN
	SELECT @machine8=UPPER(@machine8)
	SELECT @objid8=ObjID from dbo.Object (NOLOCK) WHERE Name = @machine8 
		AND TypeID IN (SELECT TypeID From dbo.fnListAllMachineType(0))
		AND Status & 0x08000000=0
END
if @cnt > 8
BEGIN
	SELECT @machine9=UPPER(@machine9)
	SELECT @objid9=ObjID from dbo.Object (NOLOCK) WHERE Name = @machine9 
		AND TypeID IN (SELECT TypeID From dbo.fnListAllMachineType(0))
		AND Status & 0x08000000=0
END
if @cnt > 9
BEGIN
	SELECT @machine10=UPPER(@machine10)
	SELECT @objid10=ObjID from dbo.Object (NOLOCK) WHERE Name = @machine10 
		AND TypeID IN (SELECT TypeID From dbo.fnListAllMachineType(0))
		AND Status & 0x08000000=0
END

SELECT J.JobID,O.Name,J.MachineObjID,O.Status,J.Status&0xFF,J.ModificationTime
  FROM dbo.Job J (NOLOCK),dbo.Object O (NOLOCK) 
 WHERE O.ObjID IN (@objid1, @objid2, @objid3, @objid4, @objid5, @objid6, @objid7, @objid8, @objid9, @objid10)  
   AND J.MachineObjID = O.ObjID 
   AND J.Status&0x08000001=1
   AND J.Status&0x00800000=0 
   AND J.ParentJobID IS NOT NULL

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


