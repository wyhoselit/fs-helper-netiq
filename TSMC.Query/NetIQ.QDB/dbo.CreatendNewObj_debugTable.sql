IF OBJECT_ID ( 'dbo.CreatendNewObj_debugTable', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CreatendNewObj_debugTable]
GO


CREATE Procedure [dbo].[CreatendNewObj_debugTable]
WITH ENCRYPTION
As
Declare @now int
Declare @oldestDate int
EXEC master..nq_now @now out

IF EXISTS (SELECT 1 FROM dbo.sysobjects
	WHERE id = object_id('dbo.ndNewObj_debug'))
BEGIN
	
	
	SELECT @oldestDate = MIN(disctime) FROM dbo.ndNewObj_debug
	EXEC master..nq_now @now out
	IF (@now - @oldestDate > 24*60*60)
	BEGIN 
	     RAISERROR('CreatendNewObj_debugTable: Please truncate or drop table dbo.ndNewObj_debug.',18,-1)
	     RETURN -1
	END
	ELSE
	BEGIN 
		RETURN 0
	END
END
ELSE
BEGIN
	CREATE TABLE dbo.ndNewObj_debug (
		ndid int IDENTITY (1, 1) NOT NULL ,
		objid int NULL ,
		name varchar (128) NOT NULL ,
		typeid int NOT NULL ,
		platform int NOT NULL,
		p_name varchar (128) NOT NULL ,
		p_typeid int NOT NULL ,
		disctime int NOT NULL ,
		str1 varchar (128) NULL ,
		str2 varchar (128) NULL ,
		str3 varchar (128) NULL ,
		str4 varchar (128) NULL ,
		str5 varchar (128) NULL ,
		str6 varchar (128) NULL ,
		str7 varchar (128) NULL ,
		str8 varchar (128) NULL ,
		typename varchar (40) NULL ,
		p_typename varchar (40) NULL ,
		objpath varchar (255) NULL ,
		objpath2 varchar (255) NULL ,
		iconid int NULL,
		level_no int NULL,
		CONSTRAINT PK_ndNewObj_debug_1__25 PRIMARY KEY  CLUSTERED 
		(
			ndid
		)
	)
	IF (@@ERROR <> 0)
		RETURN -1
END
RETURN 0


GO


