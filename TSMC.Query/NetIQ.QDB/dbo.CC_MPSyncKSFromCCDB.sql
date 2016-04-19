IF OBJECT_ID ( 'dbo.CC_MPSyncKSFromCCDB', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_MPSyncKSFromCCDB]
GO


Create Procedure [dbo].[CC_MPSyncKSFromCCDB]
	@kstype int, @ksid int, @ksname nvarchar(256), @ksgname nvarchar(256), 
	@versid int, @status int, @langmask int, @platform int, @comment nvarchar(255) ,
	@desc nvarchar(255) , @help nvarchar(255), @buildid nvarchar(20), @sourceid int,
	@delim nvarchar(10), @pathdelim nvarchar(10), @iconid int, @ksdatasourcexmlpt int, 
	@ksparameterxmlpt int, @ksschedulexmlpt int, @ksactionxmlpt int, @ksadvancedxmlpt int, @ksscriptxmlpt int
WITH ENCRYPTION
AS
Begin

SET NOCOUNT ON
SET TEXTSIZE 2147483647

DECLARE @mt int, @now int, @rc int, @tc int
DECLARE @stime int, @pidx int
Declare @vksid int, @umbrellaksid int
exec master..nqp_sp_try 'CC_MPSyncKSFromCCDB', @pidx output, @stime output

Set @tc = @@TranCount
BEGIN TRANSACTION CC_MPSyncKSFromCCDB
SAVE TRANSACTION CC_MPSyncKSFromCCDB

EXEC master..nq_time @mt output


    Set @vksid=NULL
    SELECT @vksid = VirtualKSID FROM dbo.VirtualKS  WHERE UPPER(Name) =  UPPER(@ksgname)
    IF @@ERROR <>0
    BEGIN
	IF @@TRANCOUNT >@tc  ROLLBACK TRANSACTION CC_MPSyncKSFromCCDB
	IF @@TRANCOUNT >@tc  COMMIT TRANSACTION CC_MPSyncKSFromCCDB
	exec master..nqp_sp_error @pidx
	RAISERROR('CC_MPSyncKSFromCCDB: Failed to query VirtualKS to obtain vkisid for %s', 18, -1, @ksgname)
	RETURN -1
    END

IF @kstype =1 
Begin
    IF (@vksid IS NULL)	
	Begin
		Exec @rc = dbo.CreateKSBag @ksgname , @status , @platform, @comment, @iconid, @vksid output
	
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
		BEGIN
			IF @@TRANCOUNT >@tc  ROLLBACK TRANSACTION CC_MPSyncKSFromCCDB
			IF @@TRANCOUNT >@tc  COMMIT TRANSACTION CC_MPSyncKSFromCCDB
			exec master..nqp_sp_error @pidx
			RAISERROR('CC_MPSyncKSFromCCDB: failed to create CreateKSBag for name= %s', 18, -1, @ksgname)
			RETURN -1
		END

	End
	ELSE 
	BEGIN
		Exec @rc = dbo.UpdateKS @vksid, @status , @platform, @comment
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
		BEGIN
			IF @@TRANCOUNT >@tc  ROLLBACK TRANSACTION CC_MPSyncKSFromCCDB
			IF @@TRANCOUNT >@tc  COMMIT TRANSACTION CC_MPSyncKSFromCCDB
			exec master..nqp_sp_error @pidx
			RAISERROR('CC_MPSyncKSFromCCDB: failed to create CreateKSBag for name= %s', 18, -1, @ksgname)
			RETURN -1
		END	


	End
END
ELSE
    BEGIN

	
	IF (LEFT(UPPER(@ksname), 7) <> N'ACTION_')
	BEGIN
		IF (@vksid >0)
			Set @ksname = Convert(varchar(10), @vksid)+ ':' + @ksname
		ELSE	
	        Begin
			
			
			IF @@TRANCOUNT >@tc  ROLLBACK TRANSACTION CC_MPSyncKSFromCCDB
			IF @@TRANCOUNT >@tc  COMMIT TRANSACTION CC_MPSyncKSFromCCDB
			exec master..nqp_sp_error @pidx
			RAISERROR(N'CC_MPSyncKSFromCCDB: failed to find KSG for name= %s', 18, -1, @ksgname)
			RETURN -1
		End			
	END
	
	Set @umbrellaksid=NULL
	SELECT @umbrellaksid = VirtualKSID FROM dbo.VirtualKS  WHERE UPPER(Name) =  UPPER(@ksname)


	IF (@umbrellaksid >0)
	Begin
		Exec @rc = dbo.[UpdateKS]  @umbrellaksid ,@status, @platform , @comment 
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
		BEGIN
			IF @@TRANCOUNT >@tc  ROLLBACK TRANSACTION CC_MPSyncKSFromCCDB
			IF @@TRANCOUNT >@tc  COMMIT TRANSACTION CC_MPSyncKSFromCCDB
		  	RAISERROR('CC_MPSyncKSFromCCDB: failed to UpdateKS for ks, name=%s, versid=%d',18,-1,@ksname,@versid)
			RETURN -1
		END

		Exec @rc = dbo.UpdateKSProperty @umbrellaksid , @versid ,1, NULL,1, NULL, 1, NULL, 1, NULL, 1, NULL, 
					@ksdatasourcexmlpt , @ksparameterxmlpt ,@ksschedulexmlpt ,@ksactionxmlpt ,@ksadvancedxmlpt 
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
		BEGIN
			IF @@TRANCOUNT >@tc  ROLLBACK TRANSACTION CC_MPSyncKSFromCCDB
			IF @@TRANCOUNT >@tc  COMMIT TRANSACTION CC_MPSyncKSFromCCDB
		  	RAISERROR('CC_MPSyncKSFromCCDB: failed to UpdateKSProperty for ks, name=%s, versid=%d',18,-1,@ksname,@versid)
			RETURN -1
		END
		
		

	End
	ELSE
	Begin
		IF (LEFT(UPPER(@ksname), 7)) = N'ACTION_' 	
		BEGIN
			
			Exec @rc = dbo.CreateKS @ksname , @versid , @status , @platform, @comment, 0, @sourceid , @buildid , NULL, @desc, @help, @delim, @pathdelim, NULL, NULL, NULL, NULL,NULL, 
				@umbrellaksid output, @ksdatasourcexmlpt, @ksparameterxmlpt, @ksschedulexmlpt , @ksactionxmlpt , @ksadvancedxmlpt
			IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
			BEGIN
				IF @@TRANCOUNT >@tc  ROLLBACK TRANSACTION CC_MPSyncKSFromCCDB
				IF @@TRANCOUNT >@tc  COMMIT TRANSACTION CC_MPSyncKSFromCCDB
			  	RAISERROR('CC_MPSyncKSFromCCDB: failed to CreateKS for ks, name=%s, versid=%d',18,-1,@ksname,@versid)
				RETURN -1
			END
		END
		ELSE
		BEGIN
			Exec @rc = dbo.CC_MPCreateKSBagMember @vksid,@ksname , @versid , @langmask, @status , @platform, @comment, 0, @sourceid , @buildid , NULL, @desc, @help, @delim, @pathdelim, NULL, NULL, NULL, NULL,NULL, 
				@umbrellaksid output, @ksdatasourcexmlpt, @ksparameterxmlpt, @ksschedulexmlpt , @ksactionxmlpt , @ksadvancedxmlpt
			IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
			BEGIN
				IF @@TRANCOUNT >@tc  ROLLBACK TRANSACTION CC_MPSyncKSFromCCDB
				IF @@TRANCOUNT >@tc  COMMIT TRANSACTION CC_MPSyncKSFromCCDB
			  	RAISERROR('CC_MPSyncKSFromCCDB: failed to CreateKSBagMember for ks, name=%s, versid=%d',18,-1,@ksname,@versid)
				RETURN -1
			END
		END			

	End
	

	Exec @rc = dbo.CreateKSScript @umbrellaksid , @versid,  @langmask , NULL, @ksscriptxmlpt 
	IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
	BEGIN
		IF @@TRANCOUNT >@tc  ROLLBACK TRANSACTION CC_MPSyncKSFromCCDB
		IF @@TRANCOUNT >@tc  COMMIT TRANSACTION CC_MPSyncKSFromCCDB
	  	RAISERROR('CC_MPSyncKSFromCCDB: failed to CreateKSScript for ks, name=%s, versid=%d',18,-1,@ksname,@versid)
		RETURN -1
			
	END

	
	Declare @objstatus int, @ObjName nvarchar(40)

	While Exists( Select * from dbo.CC_MPKSObjType Where KSID =@ksid)
	Begin	
		Set Rowcount 1
		Select @ObjName=Name, @objstatus=Status From dbo.CC_MPKSObjType Where  KSID =@ksid
		Delete dbo.CC_MPKSObjType Where Name =@ObjName and Status =@objstatus And  KSID =@ksid
		Set Rowcount 0

		Exec @rc = dbo.CreateKS_ObjectType @umbrellaksid , @versid,  @ObjName, @objstatus
		IF (@@ERROR<>0 OR @rc<>0 OR @rc IS NULL)
		BEGIN
			IF @@TRANCOUNT >@tc  ROLLBACK TRANSACTION CC_MPSyncKSFromCCDB
			IF @@TRANCOUNT >@tc  COMMIT TRANSACTION CC_MPSyncKSFromCCDB
			RAISERROR('CC_MPSyncKSFromCCDB: failed to CreateKS_ObjectType for ks, name=%s, versid=%d, ObjName=%s',18,-1,@ksname,@versid, @ObjName)
			RETURN -1
		END
	End

		
End



IF @@TRANCOUNT >0  COMMIT TRANSACTION CC_MPSyncKSFromCCDB
exec master..nqp_sp_done @pidx, @stime
RETURN 0

End 


GO


