IF OBJECT_ID ( 'dbo.LicenseAudit', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[LicenseAudit]
GO


CREATE PROCEDURE [dbo].[LicenseAudit]
  @bForEmail int = 0 
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @qty int,@numserver int,@rootsrvobjid int,
        @eventid int,@now int,@occurrence int,@parenteventid int,
		@machobjid int, @stime int,@pidx int,@agtmsg varchar(4000),
		@viewname varchar(40),@typename varchar(40),@displayname varchar(255),
		@eventmsg varchar(255),@objname varchar(128),@rc int, @severity int,
		@prev_displayname varchar(255)
DECLARE @unixLicID int
DECLARE @error int, @rowcount int, @id int
DECLARE @w_id int, @w_viewname varchar(128), @w_qty int
DECLARE @w_id2 int, @w_qty2 int

DELETE dbo.LicenseDeployed
IF (@@ERROR<>0)
BEGIN
	RAISERROR('LicenseAudit: failed to delete LicenseDeployed', 18,-1)
	RETURN -1
END

IF @bForEmail = 0 AND EXISTS (SELECT lid FROM dbo.licensekey (NOLOCK) WHERE status & 0x1 = 0 AND status & 0x2 = 2)
	RETURN 0
exec master..nqp_sp_try 'LicenseAudit', @pidx output, @stime output


	declare @qty1 int, @expires int, @machines int
	DECLARE @s varchar(255), @dbname varchar(255)
	Select @machines = count(*) From dbo.Object (NOLOCK) WHERE TypeID = 2 
			AND Status & 0x08000000 <> 0x08000000
	IF (@bForEmail = 0 ) 
	BEGIN
	if not Exists (SELECT * FROM dbo.licensesum (NOLOCK) WHERE id = 163 
			AND (expiration^0xAFB  = 0xFFFFFFFF 
			OR expiration^0xAFB  > @now ) 
			AND qty^0xAFB <> 0 ) 
	BEGIN	
	     if EXISTS( SELECT * FROM dbo.licensesum (NOLOCK)
		WHERE id = 155 
			AND (expiration^0xAFB  = 0xFFFFFFFF 
			OR expiration^0xAFB  > @now ) )
			
	     BEGIN 
		SELECT @qty1 = sum(qty^0xAFB)-5 FROM dbo.licensesum (NOLOCK)
		   WHERE id = 155 
			AND (expiration^0xAFB  = 0xFFFFFFFF 
			OR expiration^0xAFB  > @now )
		IF @qty1 > 30 
			Set @qty1 = 30
		IF (@qty1 < @machines) 
		BEGIN
			SELECT @agtmsg = 'Number of NT machines '+ Convert(varchar(2), @machines ) + ' exceeds number of NT Limited Edition license ' + Convert(varchar(2), @qty1)			
			EXEC dbo.GetGlobalPref 8 , @severity out
			SELECT @dbname = DB_NAME()
			SELECT @s = 'NetIQ License Audit '+ @dbname 
			
			
			
			EXEC msdb..sp_update_jobschedule @job_name =  @s,@name ='NetIQ QDB License Audit Schedule',  @freq_type =4,  @freq_interval = 1
			GOTO GEN_EVENT
		END		
	     END
	END	
	
	SELECT @s = 'NetIQ License Audit '+ DB_NAME()
	
	
	
	EXEC msdb..sp_update_jobschedule @job_name =  @s,@name ='NetIQ QDB License Audit Schedule',   @freq_type =16, @freq_interval = 1, 
		@freq_subday_type = 1, @freq_subday_interval = 0, @freq_relative_interval = 1, @active_start_time = 30000,
		@freq_recurrence_factor = 3
	END	





CREATE TABLE #ServerByComponent (
	RootSrvObjID int NULL,
	ViewName varchar(40) NULL,
	DisplayName varchar(255) NULL,
	LicenseID int NULL,
	ProductType varchar(128) NULL,
	NumServer int NULL,
	Status int NOT NULL DEFAULT (0),
	MachineObjID int NULL
)
CREATE TABLE #LicenseUsed (
	ViewName varchar(40) NULL,
	LicenseID int NULL,
	LicenseUsed int NOT NULL DEFAULT (0),
	RegularLicense int NOT NULL DEFAULT(0),
	BundledLicense int NOT NULL DEFAULT(0),
	LicenseNeed int NOT NULL DEFAULT(0)
)



INSERT INTO #ServerByComponent (RootSrvObjID, ViewName, MachineObjID)
 SELECT DISTINCT O.RootSrvObjID,
	CASE WHEN T.ComponentID = 0 THEN
		(CASE WHEN T.Name = 'UNIX_MachineFolder'
			THEN 'UNIX'
			ELSE 'NT'
		END)
	ELSE C.Name END	as ViewName
	, O.RootMachineObjID
  FROM dbo.Object O (NOLOCK), dbo.ObjectType T (NOLOCK),
       dbo.Component C (NOLOCK)
   WHERE  O.TypeID = T.TypeID
    AND   T.ComponentID = C.ComponentID
    AND   O.Status & 0x08000000 = 0
    AND   O.RootMachineObjID IS NOT NULL
    AND   O.RootSrvObjID IS NOT NULL


SELECT @rowcount = @@ROWCOUNT, @error = @@ERROR
IF (@rowcount = 0) 
BEGIN
	
	If NOT Exists (SELECT s.id, s.viewname FROM dbo.licensesum s, dbo.licensesql q where UPPER(s.viewname)=UPPER(q.viewname))
	BEGIN 
		exec master..nqp_sp_done @pidx, @stime
		RETURN 0
	END
	ELSE
	BEGIN
		GOTO licspc
	END
END
IF (@error<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('LicenseAudit: failed retrieve servers that are running jobs', 18,-1)
	RETURN -1
END




DELETE #ServerByComponent 
	WHERE RootSrvObjID IN 
	(SELECT MachineObjID FROM #ServerByComponent 
		WHERE ViewName IN (
			'CiscoCallMgr',
			'CiscoUnity',
			'CiscoICM',
			'CiscoIVR',
			'CiscoUnityBridge',
			'CiscoPersonalAsst',
			'CiscoICD',
			'NortelCC'
			)
	)




	DELETE A
	FROM #ServerByComponent A, dbo.Object B
	WHERE A.MachineObjID = B.ObjID
	AND B.Name NOT IN (SELECT DISTINCT MachineName FROM dbo.Version WHERE Component = A.ViewName)

UPDATE #ServerByComponent
	SET ViewName = 'BackupExec'
	WHERE ViewName = 'BKUPEXEC'
UPDATE #ServerByComponent
	SET ViewName = 'Netfinity'
	WHERE ViewName = 'NETFIN'
UPDATE #ServerByComponent
	SET ViewName = 'ServerView'
	WHERE ViewName = 'SIEMENS'



DELETE #ServerByComponent
 WHERE UPPER(ViewName) NOT IN (SELECT UPPER(viewname) FROM dbo.licensesum  (NOLOCK) WHERE viewname IS NOT NULL)
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('LicenseAudit: failed to delete unlicenseable Server views from #ServerByComponent', 18,-1)
	RETURN -1
END




DECLARE licid_cursor CURSOR FOR 
	SELECT RootSrvObjID, ViewName FROM #ServerByComponent
OPEN licid_cursor
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('LicenseAudit: failed to open licid_cursor', 18,-1)
	RETURN -1
END
FETCH NEXT FROM licid_cursor INTO @rootsrvobjid, @viewname
WHILE (@@FETCH_STATUS=0)
BEGIN
	SET @id = -1
	EXEC @rc = dbo.GetLicenseIDForRootServerView @viewname, 0 , @rootsrvobjid, @id output
	IF (@@ERROR<>0) OR (@rc<>0) OR (@id= -1)
	BEGIN
		exec master..nqp_sp_error @pidx
		DEALLOCATE licid_cursor	
		RAISERROR('LicenseAudit: error executing GetLicenseIDFromRootServerObjID for rootserverobjid : %d',18,-1, @rootsrvobjid) 
		RETURN -1
	END
	UPDATE #ServerByComponent
	 SET LicenseID = @id
	  WHERE ViewName = @viewname
	  AND RootSrvObjID = @rootsrvobjid 
	IF (@@ERROR<>0)
	BEGIN
		exec master..nqp_sp_error @pidx
		DEALLOCATE licid_cursor	
		RAISERROR('LicenseAudit: error updating #ServerByComponent for rootserverobjid : %d',18,-1, @rootsrvobjid) 
		RETURN -1
	END
	FETCH NEXT FROM licid_cursor INTO @rootsrvobjid, @viewname
END
DEALLOCATE licid_cursor

UPDATE #ServerByComponent
 SET DisplayName = B.displayname
  FROM #ServerByComponent A, dbo.licensesum B (NOLOCK)
   WHERE A.LicenseID = B.id
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('LicenseAudit: error updating #ServerByComponent with DisplayName ',18,-1) 
	RETURN -1
END



EXEC master..nq_now @now out




INSERT #LicenseUsed (ViewName, LicenseID, LicenseUsed)
 SELECT ViewName, LicenseID, COUNT(DISTINCT MachineObjID)
  FROM #ServerByComponent
   GROUP BY ViewName, LicenseID
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('LicenseAudit: error inserting into #LicenseUsed',18,-1) 
	RETURN -1
END









licspc:
Create Table #licspecial
(id int,
 viewname varchar(40) NOT NULL,
 displayname varchar(255) NOT NULL,
 qtydeployed int NOT NULL,
 licqtydeployed int NOT NULL)
Declare @lid 		int
Declare @lviewname 	varchar(20)
Declare @licensestoredproc nvarchar(1000)
Declare	@bDiscovery 	int
Declare @license        int 
DECLARE lic_special CURSOR FOR 
SELECT s.id, s.viewname FROM dbo.licensesum s, dbo.licensesql q where UPPER(s.viewname)=UPPER(q.viewname) order by s.id 
OPEN lic_special 
FETCH NEXT FROM lic_special INTO @lid, @lviewname 
WHILE(@@FETCH_STATUS = 0)  
BEGIN 
	SELECT @licensestoredproc = sql From dbo.licensesql WHERE UPPER(viewname) = UPPER(@lviewname)
	SELECT @bDiscovery = 0
	EXEC sp_executesql @licensestoredproc, N'@lid int, @lviewname Varchar(20), @bDiscovery INT, @license int output',
				@lid, @lviewname, @bDiscovery, @license output

	IF (@@ERROR<>0)
	BEGIN
		DEALLOCATE lic_special
		exec master..nqp_sp_error @pidx
		Raiserror('LicenseAudit : exec sp_executesql failed . @licensestoredproc= %s @lid = %d',18,-1, 	@licensestoredproc,@lid)
		Return -1
	END
	
	IF EXISTS (SELECT * FROM #LicenseUsed WHERE UPPER(ViewName) = UPPER(@lviewname) AND LicenseID = @lid)
		Update #LicenseUsed Set LicenseUsed = qtydeployed FROM #licspecial l, #LicenseUsed U
			WHERE UPPER(l.viewname) = UPPER(@lviewname) AND l.id = @lid
			AND UPPER(U.ViewName) = UPPER(@lviewname) AND U.LicenseID = @lid
	ELSE
		Insert into #LicenseUsed SELECT viewname, id, qtydeployed, 0, 0, 0 From #licspecial 
			WHERE UPPER(viewname) = UPPER(@lviewname) AND id = @lid

	FETCH NEXT FROM lic_special INTO @lid, @lviewname
END
DEALLOCATE lic_special







CREATE TABLE #totalLicense (
	id int NOT NULL,
	viewname varchar(128) NOT NULL,
	qty int NOT NULL
)
CREATE TABLE #totalRegularLicense (
	id int NOT NULL,
	viewname varchar(128) NOT NULL,
	qty int NOT NULL
)
CREATE TABLE #totalBundleLicense (
	id int NOT NULL,
	licenseid int NOT NULL,
	qty int NOT NULL,
	maxlid int NULL
)

CREATE TABLE #LicenseUsedEvaluation (
	ViewName varchar(40) NULL,
	LicenseID int NULL,
	LicenseUsed int NOT NULL DEFAULT (0)
)


INSERT #totalLicense (id, viewname, qty) 
 SELECT id, viewname, qty^0xAFB
  FROM dbo.licensesum  (NOLOCK)
   WHERE (expiration^0xAFB >= @now  OR expiration^0xAFB = 0xFFFFFFFF)
   AND viewname IS NOT NULL
   AND id IN (SELECT LicenseID FROM #LicenseUsed)


IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('LicenseAudit: error inserting into #totalLicense',18,-1) 
	RETURN -1
END

INSERT #LicenseUsedEvaluation (ViewName, LicenseID, LicenseUsed)
 SELECT A.ViewName, A.LicenseID, A.LicenseUsed
  FROM #LicenseUsed A, #totalLicense B
   WHERE A.LicenseID = B.id
   AND B.qty = 0




DELETE #LicenseUsed
 FROM #LicenseUsed A, #totalLicense B
  WHERE A.LicenseID = B.id
  AND B.qty = 0
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('LicenseAudit: error deleting from #LicenseUsed',18,-1) 
	RETURN -1
END
UPDATE #totalLicense  
 SET qty = 20000000  
  WHERE qty <0
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('LicenseAudit: error inserting #totalLicense',18,-1) 
	RETURN -1
END
INSERT #totalBundleLicense (id, licenseid, qty)
 SELECT A.id, A.licenseid, B.qty^0xAFB totQty
  FROM dbo.licensesumBundle A (NOLOCK), dbo.licensesum B (NOLOCK)
   WHERE A.id = B.id
   AND (B.expiration^0xAFB >=@now OR B.expiration^0xAFB = 0xFFFFFFFF)
   AND B.qty^0xAFB <> 0
   AND A.licenseid IN (SELECT LicenseID FROM #LicenseUsed)
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('LicenseAudit: error inserting #totalBundleLicense',18,-1) 
	RETURN -1
END
UPDATE #totalBundleLicense 
 SET qty = 20000000  
  WHERE qty <0
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('LicenseAudit: error updating #totalBundleLicense',18,-1) 
	RETURN -1
END

INSERT #totalRegularLicense (id, viewname, qty)
 SELECT A.id, A.viewname, A.qty - ISNULL(B.qty,0)
  FROM #totalLicense A LEFT JOIN 
		(SELECT licenseid, sum(qty) qty 
		  FROM #totalBundleLicense 
		   GROUP BY licenseid) B
   ON A.id = B.licenseid
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('LicenseAudit: error updating #totalRegularLicense',18,-1) 
	RETURN -1
END

DELETE #totalRegularLicense	
 WHERE qty <= 0  
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('LicenseAudit: error deleting #totalRegularLicense',18,-1) 
	RETURN -1
END

UPDATE #totalBundleLicense	
 SET maxlid = B.maxlid
  FROM #totalBundleLicense A, 
		(SELECT id, SUM(1) maxlid
		  FROM #totalBundleLicense
		   GROUP BY id) B
   WHERE A.id = B.id
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('LicenseAudit: error updating #totalBundleLicense',18,-1) 
	RETURN -1
END





UPDATE #LicenseUsed
 SET LicenseNeed = LicenseUsed
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('LicenseAudit: error updating #LicenseUsed',18,-1) 
	RETURN -1
END

DECLARE regular_cursor CURSOR FOR
	SELECT id, viewname, qty FROM #totalRegularLicense
OPEN regular_cursor
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('LicenseAudit: error opening regular_cursor',18,-1) 
	RETURN -1
END
FETCH NEXT FROM regular_cursor INTO @w_id, @w_viewname, @w_qty
WHILE (@@FETCH_STATUS=0)
BEGIN
	UPDATE #LicenseUsed 
	 SET RegularLicense = RegularLicense + @w_qty,
	     LicenseNeed = LicenseNeed - @w_qty
	  WHERE LicenseID = @w_id
	IF (@@ERROR<>0)
	BEGIN
		DEALLOCATE regular_cursor
		exec master..nqp_sp_error @pidx
		RAISERROR('LicenseAudit: error updating #totalRegularLicense',18,-1) 
		RETURN -1
	END
	FETCH NEXT FROM regular_cursor INTO @w_id, @w_viewname, @w_qty
END
DEALLOCATE regular_cursor





DECLARE @licenseid int
DECLARE @b_id int, @b_lid int, @b_qty int

DECLARE bundle_cursor CURSOR FOR
	SELECT LicenseID, LicenseNeed FROM #LicenseUsed WHERE LicenseNeed > 0
OPEN bundle_cursor
FETCH NEXT FROM bundle_cursor INTO @w_id, @w_qty
WHILE (@@FETCH_STATUS=0)
BEGIN
rerun:
	SET ROWCOUNT 1
	SELECT @b_id = id, @b_lid = licenseid, @b_qty = qty FROM #totalBundleLicense WHERE licenseid = @w_id ORDER BY maxlid
	SELECT @rowcount = @@ROWCOUNT, @error = @@ERROR
	SET ROWCOUNT 0
	IF (@rowcount = 0)
	BEGIN
		
		GOTO nextLic
	END
	IF (@error<>0)
	BEGIN
		DEALLOCATE bundle_cursor
		exec master..nqp_sp_error @pidx
		RAISERROR('LicenseAudit: error getting value from #totalRegularLicense',18,-1) 
		RETURN -1
	END
	IF (@w_qty<=@b_qty)
	BEGIN
		
		UPDATE #totalBundleLicense
		 SET qty = qty - @w_qty
		  WHERE id = @b_id
		IF (@@ERROR<>0)
		BEGIN
			DEALLOCATE bundle_cursor
			exec master..nqp_sp_error @pidx
			RAISERROR('LicenseAudit: error updating #totalBundleLicense',18,-1) 
			RETURN -1
		END
		DELETE #totalBundleLicense
		 WHERE qty = 0
		IF (@@ERROR<>0)
		BEGIN
			DEALLOCATE bundle_cursor
			exec master..nqp_sp_error @pidx
			RAISERROR('LicenseAudit: error deleting #totalBundleLicense',18,-1) 
			RETURN -1
		END
		UPDATE #LicenseUsed
		 SET BundledLicense = BundledLicense + @w_qty
		  WHERE LicenseID = @w_id
		IF (@@ERROR<>0)
		BEGIN
			DEALLOCATE bundle_cursor
			exec master..nqp_sp_error @pidx
			RAISERROR('LicenseAudit: error updating #LicenseUsed',18,-1) 
			RETURN -1
		END
	END
	ELSE
	BEGIN
		
		DELETE #totalBundleLicense
		 WHERE id = @b_id
		IF (@@ERROR<>0)
		BEGIN
			DEALLOCATE bundle_cursor
			exec master..nqp_sp_error @pidx
			RAISERROR('LicenseAudit: error deleting #totalBundleLicense',18,-1) 
			RETURN -1
		END
		UPDATE #LicenseUsed
		 SET BundledLicense = BundledLicense + @b_qty
		  WHERE LicenseID = @w_id
		IF (@@ERROR<>0)
		BEGIN
			DEALLOCATE bundle_cursor
			exec master..nqp_sp_error @pidx
			RAISERROR('LicenseAudit: error updating #LicenseUsed',18,-1) 
			RETURN -1
		END
		SET @w_qty = @w_qty - @b_qty
		SET @b_qty = 0
		SET @b_id = 0
		SET @b_lid = 0
		GOTO rerun
	END
nextLic:
	SET @b_qty = 0
	SET @b_id = 0
	SET @b_lid = 0
	FETCH NEXT FROM bundle_cursor INTO @w_id, @w_qty
END
DEALLOCATE bundle_cursor

UPDATE #LicenseUsed
 SET LicenseNeed = LicenseNeed - BundledLicense
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('LicenseAudit: error updating #LicenseUsed',18,-1) 
	RETURN -1
END
UPDATE #LicenseUsed
 SET LicenseNeed = LicenseNeed - B.qty
  FROM #LicenseUsed A, (select C.licenseid, sum(C.qty) as qty
			 from 	(
				select max(licenseid) licenseid, min(qty) as qty
				 from #totalBundleLicense
				  group by id
				) C
			  group by C.licenseid) B
   WHERE A.LicenseID = B.licenseid
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('LicenseAudit: error updating #LicenseUsed',18,-1) 
	RETURN -1
END

INSERT dbo.LicenseDeployed (id, viewname, displayname, qty, licqty)
 SELECT A.LicenseID, A.ViewName, B.displayname, A.LicenseUsed, A.BundledLicense + A.RegularLicense
  FROM #LicenseUsed A, dbo.licensesum B (NOLOCK)
   WHERE A.LicenseID = B.id
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('LicenseAudit: error inserting into LicenseDeployed',18,-1) 
	RETURN -1
END


INSERT dbo.LicenseDeployed (id, viewname, displayname, qty, licqty)
	SELECT A.LicenseID, A.ViewName, B.displayname, A.LicenseUsed, -89898989
	FROM #LicenseUsedEvaluation A, dbo.licensesum B
	WHERE A.LicenseID = B.id


IF (@bForEmail = 1)
BEGIN
	exec master..nqp_sp_done @pidx, @stime
	RETURN 0
END


DECLARE @used int, @need int, @have int
EXEC dbo.GetGlobalPref 8 , @severity out
SET CONCAT_NULL_YIELDS_NULL OFF 
SET @agtmsg = ''

DECLARE needlicense_cursor CURSOR FOR
	 SELECT A.LicenseUsed, A.LicenseNeed, B.displayname
	  FROM #LicenseUsed A, dbo.licensesum B (NOLOCK)
	   WHERE A.LicenseID = B.id
	   AND A.LicenseNeed > 0
OPEN needlicense_cursor 
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('LicenseAudit: error opening needlicense_cursor',18,-1) 
	RETURN -1
END
FETCH NEXT FROM needlicense_cursor INTO @used, @need, @displayname
WHILE (@@FETCH_STATUS = 0)
BEGIN
	SET @have = ISNULL(@used,0)-ISNULL(@need,0)
	IF (@used = @need)
		SELECT @agtmsg = @agtmsg+'You have 0 AppManager agent license(s) for '+@displayname+'.'
	ELSE
		SELECT @agtmsg = @agtmsg+'You only have '+convert(varchar(10), @have) + ' AppManager agent license(s) for '+@displayname+'.'
	SELECT @agtmsg = @agtmsg+CHAR(10)+'However there are '+convert(varchar(10),@used)+' agent(s) currently running '+@displayname
	IF (@used = @need)
    		SELECT @agtmsg = @agtmsg+CHAR(10)+'You need to purchase '+convert(varchar(10),@need)+' AppManager agent license(s) for '+@displayname+ '.'
	ELSE
		SELECT @agtmsg = @agtmsg+CHAR(10)+'You need to purchase '+convert(varchar(10),@need)+' additional AppManager agent license(s) for '+@displayname+ '.'
	SELECT @agtmsg = @agtmsg+CHAR(10)+CHAR(10)
	FETCH NEXT FROM needlicense_cursor INTO @used, @need, @displayname
END
DEALLOCATE needlicense_cursor

GEN_EVENT:
SELECT @eventmsg = 'AppManager License Audit Failed'



SELECT @machobjid = ObjID, @objname = Name, @typename=f.TypeName

 FROM dbo.Object O(NOLOCK), dbo.fnListAllMachineType(0) f 
  WHERE Status&0x08000002=2	
	AND O.TypeID = f.TypeID

IF (@@ROWCOUNT = 0 OR @@ERROR <> 0)
BEGIN
	SELECT @machobjid = RootSrvObjID, @objname = Name
	 FROM dbo.Object (NOLOCK)
	  WHERE ObjID = @rootsrvobjid
	  AND Status&0x08000000=0			 
	IF (@@ROWCOUNT <> 1 OR @@ERROR <> 0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('LicenseAudit: failed to get the object name for objid %d', 18,-1, @machobjid)
		RETURN -1
	END
END 

EXEC master..nq_now @now out

IF (@agtmsg <> '')
BEGIN
	EXEC @rc = dbo.CreateEvent @eventid output, @parenteventid output,
					  NULL , @machobjid, 
					  @now, NULL,@typename,
					  @objname,':', @severity,
					  @eventmsg, NULL , @occurrence output,
					  @agtmsg,NULL,NULL
	IF (@rc <> 0) OR (@@ERROR<>0)
	BEGIN
		exec master..nqp_sp_error @pidx
		RAISERROR('LicenseAudit: failed to create system event for license audit', 18,-1)
		RETURN -1
	END
END
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


