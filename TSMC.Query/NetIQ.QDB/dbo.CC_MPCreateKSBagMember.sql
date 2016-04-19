IF OBJECT_ID ( 'dbo.CC_MPCreateKSBagMember', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_MPCreateKSBagMember]
GO


CREATE PROCEDURE [dbo].[CC_MPCreateKSBagMember]
	@ksbagid int,
	@name varchar (256), 
	@versid int,
	@langid int,
	@status int, 
	@platform int,      
	@comment varchar(255),
	@iconid int,
	@sourceid int,
	@buildid varchar(20),
	@logcomment varchar(255),
	@description varchar(255),
	@help varchar(255),
	@delim varchar(10) =':',	
	@pathdelim varchar(10),
	@ksdatasourcexml text,
	@ksparameterxml text,
	@ksschedulexml text,
	@ksactionxml text,
	@ksadvancedxml text,
	@umbrellaksid int OUT,
	@ksdatasourcexmlpt int = -1,
	@ksparameterxmlpt int = -1,
	@ksschedulexmlpt int = -1,
	@ksactionxmlpt int = -1,
	@ksadvancedxmlpt int = -1	
WITH ENCRYPTION
AS


DECLARE @mt int, @now int, @rc int, @tc int
DECLARE @stime int, @pidx int
exec master..nqp_sp_try 'CC_MPCreateKSBagMember', @pidx output, @stime output

Set @tc = @@TranCount
BEGIN TRANSACTION CC_MPCreateKSBagMember
SAVE TRANSACTION CC_MPCreateKSBagMember

EXEC master..nq_time @mt output

IF NOT EXISTS (SELECT * FROM dbo.VirtualKS WHERE VirtualKSID = @ksbagid AND (Status & 0x200 = 0x200 OR Status &0x800 = 0x800) )
BEGIN
	IF @@TRANCOUNT >@tc  ROLLBACK TRANSACTION CC_MPCreateKSBagMember
	IF @@TRANCOUNT >@tc  COMMIT TRANSACTION CC_MPCreateKSBagMember
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_MPCreateKSBagMember: invalid KSBagID %d', 18, -1, @ksbagid)
	RETURN -1
END
IF (@@ERROR<>0)
BEGIN
	IF @@TRANCOUNT >@tc  ROLLBACK TRANSACTION CC_MPCreateKSBagMember
	IF @@TRANCOUNT >@tc  COMMIT TRANSACTION CC_MPCreateKSBagMember
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_MPCreateKSBagMember: failed in IF EXISTS (SELECT * FROM dbo.VirtualKS WHERE VirtualKSID = @ksbagid AND ...',
		18, -1)
	RETURN -1
END

EXEC @rc = dbo.CreateKS @name, @versid,	@status, @platform, @comment, @iconid, @sourceid,
	@buildid, @logcomment, @description, @help, @delim, @pathdelim,
	@ksdatasourcexml, @ksparameterxml, @ksschedulexml, @ksactionxml,
	@ksadvancedxml, @umbrellaksid OUT, @ksdatasourcexmlpt, @ksparameterxmlpt, @ksschedulexmlpt, @ksactionxmlpt, @ksadvancedxmlpt


IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
BEGIN
	IF @@TRANCOUNT >@tc  ROLLBACK TRANSACTION CC_MPCreateKSBagMember
	IF @@TRANCOUNT >@tc  COMMIT TRANSACTION CC_MPCreateKSBagMember
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_MPCreateKSBagMember: CreateKS failed for KSBagID = %d, @name = %s', 18, -1, @ksbagid, @name)
	RETURN -1
END
 
UPDATE dbo.KS Set OriginKSName =Right(@name,Len(@name)-((ISNULL(CHARINDEX(':', @name ), 0)) ) )
	WHERE VirtualKSID = @umbrellaksid

UPDATE dbo.VirtualKS
	SET ParentVKSID = @ksbagid,  
	Status = (Status | 0x400),
	ModificationTime = @mt
	WHERE VirtualKSID = @umbrellaksid  
IF (@@ERROR<>0)
BEGIN
	IF @@TRANCOUNT >@tc  ROLLBACK TRANSACTION CC_MPCreateKSBagMember
	IF @@TRANCOUNT >@tc  COMMIT TRANSACTION CC_MPCreateKSBagMember
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_MPCreateKSBagMember: Failed to update ParentVKSID for KSBagID=%d and Ksname=%s ', 18, -1, @ksbagid,@name)
	RETURN -1
END




UPDATE dbo.VirtualKS
	SET VersID = @versid,
	LangID = @langid,
	Platform = @platform,
	ModificationTime = @mt
	WHERE VirtualKSID = @ksbagid  
IF (@@ERROR<>0)
BEGIN
	IF @@TRANCOUNT >@tc  ROLLBACK TRANSACTION CC_MPCreateKSBagMember
	IF @@TRANCOUNT >@tc  COMMIT TRANSACTION CC_MPCreateKSBagMember
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_MPCreateKSBagMember: Failed to VersID and LangID for ksbag %d ', 18, -1, @ksbagid)
	RETURN -1
END

DELETE dbo.VirtualKS_ObjectType
	WHERE VirtualKSID = @ksbagid
IF (@@ERROR<>0)
BEGIN
	IF @@TRANCOUNT >@tc  ROLLBACK TRANSACTION CC_MPCreateKSBagMember
	IF @@TRANCOUNT >@tc  COMMIT TRANSACTION CC_MPCreateKSBagMember
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_MPCreateKSBagMember: Failed to delete VirtualKS_ObjectType, KSBag=%d', 18, -1, @ksbagid)
	RETURN -1
END

INSERT	dbo.VirtualKS_ObjectType (VirtualKSID, TypeID)
	SELECT	DISTINCT @ksbagid, A.TypeID  FROM  dbo.VirtualKS_ObjectType A, dbo.VirtualKS B 
	WHERE A.VirtualKSID = B.VirtualKSID AND B.ParentVKSID = @ksbagid
IF (@@ERROR<>0)
BEGIN
	IF @@TRANCOUNT >@tc  ROLLBACK TRANSACTION CC_MPCreateKSBagMember
	IF @@TRANCOUNT >@tc  COMMIT TRANSACTION CC_MPCreateKSBagMember
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_MPCreateKSBagMember: Failed to recreate VirtualKS_ObjectType entry for KSBag=%d', 18, -1, @ksbagid)
	RETURN -1
END

IF @@TRANCOUNT >@tc  COMMIT TRANSACTION CC_MPCreateKSBagMember
exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


