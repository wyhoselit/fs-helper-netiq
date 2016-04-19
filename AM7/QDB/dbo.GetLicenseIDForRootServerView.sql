IF OBJECT_ID ( 'dbo.GetLicenseIDForRootServerView', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetLicenseIDForRootServerView]
GO


CREATE PROCEDURE [dbo].[GetLicenseIDForRootServerView] @viewname varchar(20), @bDiscovery int, @rootsrvobjid int, @id int output
WITH ENCRYPTION
AS
BEGIN
	
	SET NOCOUNT ON
	DECLARE @rowcount int, @error int
	DECLARE @sms varchar(128)
	
	IF UPPER(@viewname) = 'SMS'
	BEGIN
		SET		@sms = NULL 
		SELECT	@sms = O.Name 
		FROM	dbo.Object O
				INNER JOIN dbo.ObjectType T 
				ON T.TypeID = O.TypeID
		WHERE	T.Name = 'SMS_SQL'
		AND		O.RootSrvObjID = @rootsrvobjid
		
		IF @sms IS NULL 
			SELECT @viewname = @viewname + '2'
	END
	

	SELECT	@id = id 
	FROM	dbo.licensesum (NOLOCK)
	WHERE	UPPER(viewname) = UPPER(@viewname)

	SELECT	@rowcount=@@ROWCOUNT, @error=@@ERROR
	IF (@error<>0)
	BEGIN
		RAISERROR('GetLicenseIDForRootServerView: error while checking licensesum for viewname: %s',18,-1, @viewname) 
		RETURN -1
	END
	IF (@rowcount<=0)
	BEGIN
		RAISERROR('GetLicenseIDForRootServerView: rowcount return is 0 while checking licensesum for viewname: %s',18,-1, @viewname) 
		RETURN -1
	END
	IF (@rowcount = 1)
		RETURN 0

	
	IF (@bDiscovery = 1)
	BEGIN 
		SELECT  @id = C.id 
		FROM 	ndNewObj A, 
				(SELECT DISTINCT id, String1, String2, String3, String4, String5, String6, String7, String8
				FROM licensemapping) B, licensesum C
		WHERE  	C.viewname = @viewname
		AND		A.ndid = 1
		AND 	B.id	=	C.id		
		AND	((	A.str1 = B.String1 AND A.str1 IS NOT NULL AND B.String1 IS NOT NULL )
			OR(	A.str2 = B.String2 AND A.str2 IS NOT NULL AND B.String2 IS NOT NULL )
			OR(	A.str3 = B.String3 AND A.str3 IS NOT NULL AND B.String3 IS NOT NULL )
			OR(	A.str4 = B.String4 AND A.str4 IS NOT NULL AND B.String4 IS NOT NULL )
			OR(	A.str5 = B.String5 AND A.str5 IS NOT NULL AND B.String5 IS NOT NULL )
			OR(	A.str6 = B.String6 AND A.str6 IS NOT NULL AND B.String6 IS NOT NULL )
			OR(	A.str7 = B.String7 AND A.str7 IS NOT NULL AND B.String7 IS NOT NULL )
			OR(	A.str8 = B.String8 AND A.str8 IS NOT NULL AND B.String8 IS NOT NULL )
			)
		SELECT @rowcount=@@ROWCOUNT, @error=@@ERROR
	END
	ELSE 
	BEGIN
		SELECT  @id = C.id 
		FROM 	Object A, 
				(SELECT DISTINCT id, String1, String2, String3, String4, String5, String6, String7, String8
				FROM licensemapping) B, licensesum C
		WHERE  	C.viewname = @viewname
		AND		A.RootSrvObjID = @rootsrvobjid
		AND 	B.id	=	C.id		
		AND	((	A.String1 IS NOT NULL AND B.String1 IS NOT NULL AND A.String1 = B.String1 )
			OR(	A.String2 IS NOT NULL AND B.String2 IS NOT NULL AND A.String2 = B.String2 )
			OR(	A.String3 IS NOT NULL AND B.String3 IS NOT NULL AND A.String3 = B.String3 )
			OR(	A.String4 IS NOT NULL AND B.String4 IS NOT NULL AND A.String4 = B.String4 )
			OR(	A.String5 IS NOT NULL AND B.String5 IS NOT NULL AND A.String5 = B.String5 )
			OR(	A.String6 IS NOT NULL AND B.String6 IS NOT NULL AND A.String6 = B.String6 )
			OR(	A.String7 IS NOT NULL AND B.String7 IS NOT NULL AND A.String7 = B.String7 )
			OR(	A.String8 IS NOT NULL AND B.String8 IS NOT NULL AND A.String8 = B.String8 )
			)
		SELECT @rowcount=@@ROWCOUNT, @error=@@ERROR
	END
	IF (@error!=0) AND (@rowcount=0)
	BEGIN	
		SELECT  @id = C.id 
		FROM 	Object A, 
				(SELECT DISTINCT id, String1 = REPLACE(String1,'#LIKE#','') + '%', String2, String3, String4, String5, String6, String7, String8
				FROM	licensemapping
				WHERE	String1 LIKE '#LIKE#') B, licensesum C
		WHERE  	C.viewname = @viewname
		AND		A.RootSrvObjID = @rootsrvobjid
		AND 	B.id	=	C.id		
		AND	((	A.String1 IS NOT NULL AND B.String1 IS NOT NULL AND A.String1 LIKE B.String1 )
			OR(	A.String2 IS NOT NULL AND B.String2 IS NOT NULL AND A.String2 LIKE B.String2 )
			OR(	A.String3 IS NOT NULL AND B.String3 IS NOT NULL AND A.String3 LIKE B.String3 )
			OR(	A.String4 IS NOT NULL AND B.String4 IS NOT NULL AND A.String4 LIKE B.String4 )
			OR(	A.String5 IS NOT NULL AND B.String5 IS NOT NULL AND A.String5 LIKE B.String5 )
			OR(	A.String6 IS NOT NULL AND B.String6 IS NOT NULL AND A.String6 LIKE B.String6 )
			OR(	A.String7 IS NOT NULL AND B.String7 IS NOT NULL AND A.String7 LIKE B.String7 )
			OR(	A.String8 IS NOT NULL AND B.String8 IS NOT NULL AND A.String8 LIKE B.String8 )
			)
		SELECT @rowcount=@@ROWCOUNT, @error=@@ERROR
		IF (@error!=0) AND (@rowcount=0)
		BEGIN
			SELECT @id = 0
			RETURN 0
		END
	END

	IF (@error!=0) OR (@rowcount>1)
	BEGIN
		RAISERROR('GetLicenseIDForRootServerView: error while getting the licenseId for View : %s , RootServerObjectId : %d',18,-1,@viewname,@rootsrvobjid) 
		RETURN -1
	END

	RETURN 0
END


GO


