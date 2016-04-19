IF OBJECT_ID ( 'dbo.Discover', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[Discover]
GO


CREATE PROCEDURE [dbo].[Discover] @machinename varchar(128), @version varchar(255), @doc TEXT, @jobid int = NULL
WITH ENCRYPTION
AS

SET NOCOUNT ON
DECLARE @mt int, @pidx int, @stime int
EXEC master..nq_now @mt output
exec master..nqp_sp_try 'Discover', @pidx output, @stime output

DECLARE @componentname varchar(128)
DECLARE @viewname varchar(128)
DECLARE @hDoc int
DECLARE @new_objtype table (
	id 		int NOT NULL,
	parentid	int NULL,
	ElementName 	varchar(40) NOT NULL,
	ObjectTypeName 	varchar(40) NOT NULL,
	IconID 		int NOT NULL DEFAULT (-1),
	Header1 	varchar(20) NULL,
	Header2 	varchar(20) NULL,
	Header3 	varchar(20) NULL,
	Header4 	varchar(20) NULL,
	Header5 	varchar(20) NULL,
	Header6 	varchar(20) NULL,
	Header7 	varchar(20) NULL,
	Header8 	varchar(20) NULL,
	ComponentID 	int NULL, 	
	TypeID 		int NULL, 	
	vTypeID 	int NULL	
)
DECLARE @new_object table (
	id 		int NOT NULL ,			
	parentid 	int NULL , 			
	ElementName	varchar(40) NOT NULL,		
	InstanceName 	varchar(128) NOT NULL,  	
	TypeID 		int NULL,  			
	Platform 	int NOT NULL DEFAULT (0),				
	ParentInstanceName varchar(128) NULL, 	
	ParentElementName varchar(40) NULL, 	
	ParentTypeID 	int NULL,		
	DiscTime 	int NULL,		
	String1 	varchar(128) NULL,		
	String2 	varchar(128) NULL,
	String3 	varchar(128) NULL,
	String4 	varchar(128) NULL,
	String5 	varchar(128) NULL,
	String6 	varchar(128) NULL,
	String7 	varchar(128) NULL,
	String8 	varchar(128) NULL,
	TypeName 	varchar(40)  NULL,	
	ParentTypeName 	varchar(40)  NULL,	
	IconID 		int NOT NULL DEFAULT(-1)
)
DECLARE @machineobjid int
DECLARE	@w_componentid int, @w_typeid int, @w_vtypeid int, @w_name varchar(128), @w_iconid int, @w_h1 varchar(20), @w_h2 varchar(20), @w_h3 varchar(20), @w_h4 varchar(20), @w_h5 varchar(20), @w_h6 varchar(20), @w_h7 varchar(20), @w_h8 varchar(20)
DECLARE @rc int
DECLARE @licresult int
DECLARE @isNewDiscovery int

SELECT @machineobjid = ObjID
	FROM dbo.Object (NOLOCK) 
	WHERE Status&0x08000000 = 0
	AND TypeID IN (SELECT TypeID From dbo.fnListAllMachineType(0))
	AND Name = UPPER(@machinename)
IF (@@ERROR<>0) OR (@@ROWCOUNT <>1)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('Discover: Failed to select MachineObjID from Object table for Machine %s', 10,-1, @machinename)
	RETURN -1
END

EXEC sp_xml_preparedocument @hDoc OUTPUT, @doc
IF (@@ERROR<>0)
BEGIN
	EXEC sp_xml_removedocument @hDoc
	exec master..nqp_sp_error @pidx
	RAISERROR('Discover: problem in preparing the XML document for Machine %s, JobID %d', 10,-1, @machinename, @jobid)
	RETURN -1
END

SELECT @componentname = NULL, @viewname = NULL

SELECT @componentname = ComponentName
	FROM OPENXML(@hDoc,'/APPMANAGER/OBJTYPE',2)
	WITH (
		ComponentName varchar(20) '@COMPONENT_NAME'
	)
IF (@@ERROR<>0) OR (@componentname IS NULL) OR (@componentname = '')
BEGIN
	EXEC sp_xml_removedocument @hDoc
	exec master..nqp_sp_error @pidx
	RAISERROR('Discover: Failed select component name for Machine %s', 10,-1, @machinename)
	RETURN -1
END
SELECT @viewname = ViewName
	FROM OPENXML(@hDoc, '/APPMANAGER/OBJECT')
	WITH (
		ViewName varchar(20) '@VIEW_NAME'
	)
IF (@@ERROR <> 0) OR (@viewname IS NULL) OR (@viewname = '')
BEGIN
	EXEC sp_xml_removedocument @hDoc
	exec master..nqp_sp_error @pidx
	RAISERROR('Discover: Failed select viewname or viewname <> componentname for Machine %s', 10,-1, @machinename)
	RETURN -1
END


EXEC @rc = dbo.DiscoveryCheck @jobid, @viewname, @version, @doc, @isNewDiscovery output, @machineobjid
IF (@rc <> 0) OR (@@ERROR<>0)
BEGIN
	EXEC sp_xml_removedocument @hDoc
	exec master..nqp_sp_error @pidx
	RAISERROR('Discover: Failed poorly in DiscoveryCheck for %s, should not', 10,-1, @machinename)
	RETURN -1
END
IF (@isNewDiscovery = 0)
BEGIN 
	EXEC sp_xml_removedocument @hDoc
	exec master..nqp_sp_done @pidx, @stime
	RETURN 0
END

INSERT @new_objtype (id, parentid, ElementName, ObjectTypeName, IconID, Header1, Header2, Header3, Header4, Header5, Header6, Header7, Header8)
SELECT id, parentid, ElementName, ObjectTypeName, IconID, Header1, Header2, Header3, Header4, Header5, Header6, Header7, Header8
	FROM OPENXML (@hDoc,'/APPMANAGER/OBJTYPE//')
	WITH (
		id		int		'@mp:id' ,
		parentid 	int		'@mp:parentid' ,
		parentLocalName varchar(40) 	'@mp:parentlocalname',
		ElementName 	varchar(40) 	'@mp:localname',
		ObjectTypeName	varchar(40) 	'@OBJ_TYPE_NAME',
		IconID		int		'@IconID',
		Header1		varchar(20)	'@HEADER1',
		Header2		varchar(20)	'@HEADER2',
		Header3		varchar(20)	'@HEADER3',
		Header4		varchar(20)	'@HEADER4',
		Header5		varchar(20)	'@HEADER5',
		Header6		varchar(20)	'@HEADER6',
		Header7		varchar(20)	'@HEADER7',
		Header8		varchar(20)	'@HEADER8'
)		
WHERE parentLocalName = 'OBJTYPE'
IF (@@ROWCOUNT = 0) OR (@@ERROR<>0)
BEGIN
	EXEC sp_xml_removedocument @hDoc
	exec master..nqp_sp_error @pidx
	RAISERROR('Discover: Failed to parse out the objectype result for machine %s, viewname = %s', 10,-1, @machinename, @viewname)
	RETURN -1
END

INSERT @new_object (id, parentid, ElementName, InstanceName, ParentElementName, ParentInstanceName, String1, String2, String3, String4, String5, String6, String7, String8, DiscTime)
SELECT id, parentid, ElementName, InstanceName, ParentElementName, ParentInstanceName, String1, String2, String3, String4, String5, String6, String7, String8, @mt
	FROM OPENXML (@hDoc, '/APPMANAGER/OBJECT//')
	WITH (
		id		int		'@mp:id' ,
		parentid 	int		'@mp:parentid' ,
		ElementName 	varchar(40) 	'@mp:localname',  
		InstanceName 	varchar(128) 	'@INST_NAME',
		ParentElementName varchar(128) 	'@mp:parentlocalname', 
		ParentInstanceName varchar(128) '../@INST_NAME',
		Platform	int		'@PLATFORM',
		String1		varchar(128)	'@DETAIL1',
		String2		varchar(128)	'@DETAIL2',
		String3		varchar(128)	'@DETAIL3',
		String4		varchar(128)	'@DETAIL4',
		String5		varchar(128)	'@DETAIL5',
		String6		varchar(128)	'@DETAIL6',
		String7		varchar(128)	'@DETAIL7',
		String8		varchar(128)	'@DETAIL8'
)		
WHERE InstanceName IS NOT NULL
IF (@@ROWCOUNT = 0) OR (@@ERROR<>0)
BEGIN
	EXEC sp_xml_removedocument @hDoc
	exec master..nqp_sp_error @pidx
	RAISERROR('Discover: Failed to parse out the object result for machine %s, viewname = %s', 10,-1, @machinename, @viewname)
	RETURN -1
END

EXEC sp_xml_removedocument @hDoc
IF (@@ERROR<>0) 
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('Discover: problem in removing the XML document for Machine %s, JobID %d', 10,-1, @machinename, @jobid)
	RETURN -1
END

UPDATE A
	SET A.TypeID = B.TypeID
	FROM @new_objtype A, dbo.ObjectType B
	WHERE A.ObjectTypeName = B.Name
IF (@@ERROR<>0)
BEGIN
	exec master..nqp_sp_error @pidx
	RAISERROR('Discover: failed to update @new_objtype table for Machine %s, JobID %d', 10,-1, @machinename, @jobid)
	RETURN -1
END
IF EXISTS(SELECT 1 FROM @new_objtype WHERE TypeID IS NULL)  
BEGIN
	DECLARE objtype_curs CURSOR FOR
		SELECT ObjectTypeName, IconID, Header1, Header2, Header3, Header4, Header5, Header6, Header7, Header8 FROM @new_objtype ORDER BY id
	OPEN objtype_curs
	IF (@@ERROR<>0)
	BEGIN
		DEALLOCATE objtype_curs
		exec master..nqp_sp_error @pidx
		RAISERROR('Discover: failed to open objtype_curs for Machine %s, JobID %d', 10,-1, @machinename, @jobid)
		RETURN -1
	END
	FETCH NEXT FROM objtype_curs INTO
		@w_name, @w_iconid, @w_h1,@w_h2,@w_h3,@w_h4,@w_h5,@w_h6,@w_h7,@w_h8
	WHILE (@@FETCH_STATUS = 0)
	BEGIN
		SELECT @w_componentid = NULL, @w_typeid = NULL, @w_vtypeid = NULL
		EXEC @rc = dbo.SetObjectType 0, @componentname, @w_componentid output, @w_typeid output, @w_vtypeid output,
			@w_name, @w_iconid, @w_h1, @w_h2, @w_h3, @w_h4, @w_h5, @w_h6, @w_h7, @w_h8
		IF (@@ERROR<>0) OR (@rc <>0)
		BEGIN
			DEALLOCATE objtype_curs
			exec master..nqp_sp_error @pidx
			RAISERROR('Discover: failed to execute SetObjectType for Machine %s, JobID %d, typename %s', 10,-1, @machinename, @jobid, @w_name)
			RETURN -1
		END
		UPDATE @new_objtype
			SET ComponentID = @w_componentid,
			    TypeID = @w_typeid,
			    vTypeID = @w_vtypeid  
			WHERE ObjectTypeName = @w_name
		IF (@@ERROR<>0)
		BEGIN
			DEALLOCATE objtype_curs
			exec master..nqp_sp_error @pidx
			RAISERROR('Discover: failed to update @new_objtype for for Machine %s, JobID %d, typename %s', 10,-1, @machinename, @jobid, @w_name)
			RETURN -1
		END
		FETCH NEXT FROM objtype_curs INTO
			@w_name, @w_iconid, @w_h1,@w_h2,@w_h3,@w_h4,@w_h5,@w_h6,@w_h7,@w_h8
	END
	DEALLOCATE objtype_curs
END
UPDATE A
	SET A.TypeID = B.TypeID,
	    A.TypeName = B.ObjectTypeName,
	    A.IconID = B.IconID
	FROM @new_object A, @new_objtype B
	WHERE A.ElementName = B.ElementName
IF (@@ERROR<>0)
BEGIN	
	exec master..nqp_sp_error @pidx
	RAISERROR('Discover: failed to update @new_object with @new_objtype for Machine %s, JobID %d', 10,-1, @machinename, @jobid)
	RETURN -1
END
UPDATE A
	SET A.ParentTypeID = B.TypeID,
	    A.ParentTypeName = B.ObjectTypeName
	FROM @new_object A, @new_objtype B
	WHERE A.ParentElementName = B.ElementName
IF (@@ERROR<>0)
BEGIN	
	exec master..nqp_sp_error @pidx
	RAISERROR('Discover: failed to update @new_object with @new_objtype for parenttytpes Machine %s, JobID %d', 10,-1, @machinename, @jobid)
	RETURN -1
END



BEGIN TRANSACTION Discover
SAVE TRANSACTION Discover

EXEC @rc = dbo.ndFillObjTable_Lock  
IF (@@ERROR<>0) OR (@rc <> 0)
BEGIN
	ROLLBACK TRANSACTION Discover
	COMMIT TRANSACTION Discover
	RAISERROR('Discover: failed to update @new_object with @new_objtype for parenttytpes Machine %s, JobID %d', 10,-1, @machinename, @jobid)
	exec master..nqp_sp_error @pidx
	RETURN -1
END

INSERT dbo.ndNewObj(
	name, typeid, platform, p_name, p_typeid, disctime,
	str1, str2, str3, str4, str5, str6, str7, str8,
	typename, p_typename, iconid
)
SELECT 	InstanceName, 0 as TypeID, Platform, CASE WHEN ParentInstanceName IS NULL THEN '' ELSE ParentInstanceName END as ParentInstanceName, 0 as ParentTypeID, @mt DiscoveryTime, 
	String1, String2, String3, String4, String5, String6, String7, String8,
	TypeName, CASE WHEN ParentInstanceName IS NULL THEN '' ELSE ParentTypeName END as ParentTypeName, CASE WHEN IconID = -1 THEN NULL ELSE IconID END as IconID
	FROM @new_object
	ORDER BY id
IF (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION Discover
	COMMIT TRANSACTION Discover
	RAISERROR('Discover: failed to insert into ndNewObj for Machine %s, JobID %d', 10,-1, @machinename, @jobid)
	exec master..nqp_sp_error @pidx
	RETURN -1
END

IF (@jobid IS NOT NULL) AND (@jobid > 0)
BEGIN
	EXEC @rc = dbo.chklic @viewname, @licresult output
	IF (@licresult < 1) OR (@@ERROR<>0) OR (@rc <> 0)
	BEGIN
		ROLLBACK TRANSACTION Discover
		COMMIT TRANSACTION Discover
		RAISERROR('Discover: failed to verify license for Machine %s, JobID %d', 10,-1, @machinename, @jobid)
		exec master..nqp_sp_error @pidx
		RETURN -1
	END
END
EXEC @rc=dbo.ndFillObjTable_xml @viewname, @jobid, @version, @machineobjid
IF (@rc <> 0) or (@@ERROR<>0)
BEGIN
	ROLLBACK TRANSACTION Discover
	COMMIT TRANSACTION Discover
	RAISERROR('Discover: failed to execute ndFillObjTable_xml for Machine %s, JobID %d', 10,-1, @machinename, @jobid)
	exec master..nqp_sp_error @pidx
	RETURN -1
END

COMMIT TRANSACTION Discover

exec master..nqp_sp_done @pidx, @stime
RETURN 0


GO


