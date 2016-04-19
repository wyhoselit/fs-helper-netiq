IF OBJECT_ID ( 'dbo.FetchMachine', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchMachine]
GO


CREATE PROCEDURE [dbo].[FetchMachine]
		@objid int, @name varchar(128 ) output, @typeid int output,
		@status int output, @platform int output, @proxy int output,
		@c1eventcount int output, @c2eventcount int output,
		@c3eventcount int output, @c4eventcount int output,
		@jobcount int output
WITH ENCRYPTION
AS
  SET NOCOUNT ON
  DECLARE @stime int, @pidx int
  exec master..nqp_sp_try 'FetchMachine', @pidx output, @stime output

  SELECT @name=Name, @typeid=TypeID, @status=Status, @platform=Platform, @proxy=Proxy,
	 @jobcount=JobCount, @c1eventcount=C1EventCount,
	 @c2eventcount=C2EventCount, @c3eventcount=C3EventCount,
	 @c4eventcount=C4EventCount
  FROM dbo.Object (TABLOCK) 
  WHERE ObjID = @objid
	AND TypeID in (SELECT TypeID from dbo.fnListAllMachineType(0) )
	
	AND Status&0x08000000=0
  IF (@@ROWCOUNT <> 1)
  BEGIN
    exec master..nqp_sp_error @pidx
    RAISERROR('FetchMachine: invalid objid %d', 18, -1, @objid)
    RETURN -1
  END
  exec master..nqp_sp_done @pidx, @stime
  RETURN 0


GO


