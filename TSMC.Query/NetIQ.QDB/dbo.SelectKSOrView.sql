IF OBJECT_ID ( 'dbo.SelectKSOrView', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[SelectKSOrView]
GO


CREATE PROCEDURE [dbo].[SelectKSOrView] @KSOrView int = 0,
        @View varchar(255)      = 'Master',
	@ShowAdmin int          = 0,
	@ShowReport int         = 0,
	@ShowAction int         = 0,
	@ShowDiscovery int      = 0,
	@KSName varchar(255)    = 'NT_CpuLoaded'
WITH ENCRYPTION
AS

IF @KSOrView = 0
BEGIN
	DECLARE @lngShowAction int
	DECLARE @lngShowReport int
	DECLARE @lngShowAdmin int
	DECLARE @lngShowDiscovery int
	DECLARE @lngShowUmbrella int
	DECLARE @lngShowKSBag int 
	DECLARE @lngShowKSBagMem int

	SELECT @lngShowAction = 0x8
	SELECT @lngShowReport = 0x8000
	SELECT @lngShowAdmin = 0x1
	SELECT @lngShowDiscovery = 0x10
	SELECT @lngShowUmbrella = 0x100
	SELECT @lngShowKSBag = 0x200
	SELECT @lngShowKSBagMem = 0x400

	IF @ShowAdmin <> 0 
	BEGIN
		SELECT @lngShowAdmin = 0xffffffff
	END

	IF @ShowDiscovery <> 0 
	BEGIN
		SELECT @lngShowDiscovery = 0xffffffff
	END

	IF @ShowReport <> 0 
	BEGIN
		SELECT @lngShowReport = 0xffffffff
	END

	IF @ShowAction <> 0 
	BEGIN
		SELECT @lngShowAction = 0xffffffff
	END

	SELECT DISTINCT 
		K.Name, 
		Comment = CASE WHEN K.Comment IS NULL THEN '' ELSE K.Comment END
	FROM dbo.VirtualKS K (NOLOCK), dbo.VirtualKS_ObjectType OT (NOLOCK), dbo.ViewHierarchy V (NOLOCK), dbo.Object O (NOLOCK)
	WHERE K.VirtualKSID = OT.VirtualKSID
	AND V.ViewID = (SELECT ViewID FROM Views WHERE Name = @View)
	AND V.ObjID = O.ObjID 
	AND OT.TypeID = O.TypeID
	AND K.Status & @lngShowAction <> @lngShowAction 
	AND K.Status & @lngShowReport <> @lngShowReport
	AND K.Status & @lngShowAdmin <> @lngShowAdmin
	AND K.Status & @lngShowDiscovery <> @lngShowDiscovery
	
	AND K.Status & @lngShowKSBag <> @lngShowKSBag
	AND K.Status & @lngShowKSBagMem<> @lngShowKSBagMem
END

IF @KSOrView = 1 
BEGIN
	SELECT Name FROM Views (NOLOCK)
END

IF @KSOrView = 3 
BEGIN
	DECLARE @Params varchar(8000)
	DECLARE @Len int
	DECLARE @Param varchar(128)
	DECLARE @Pos int
	DECLARE @StartP int
	DECLARE @EndP int
	DECLARE @StartD int
	DECLARE @EndD int
	DECLARE @Desc varchar(256)
	DECLARE @Dummy int
	DECLARE @Hidden int
	DECLARE @EndH int
	DECLARE @HiddenTxt varchar(8000)

	DECLARE @textlen int
	DECLARE @textid int

	SET NOCOUNT ON
	CREATE TABLE #tmp (Parameter varchar(128), Description varchar(256) NULL)

	SELECT @Params = T.TextField, @textlen = DATALENGTH(T.TextField), @textid = T.TextPointerID
	FROM KS K (NOLOCK), TextPt T (NOLOCK)
	WHERE K.KSParameterXMLPt = T.TextPointerID
	AND K.Name = @KSName
	AND K.VersID = 2

	IF (@textlen <= 8000)
	BEGIN
		SELECT @Len = LEN(@Params)
		SELECT @Pos = CHARINDEX('<Parameter>', @Params) + 11
		SELECT @EndP = 1
		SELECT @Dummy = CHARINDEX('<Param name="', @Params, 0) + 1
	
		WHILE @Dummy > CHARINDEX('<Param name="', @Params, 0)
		BEGIN
			SET @EndP = 0
			SET @EndD = 0
			SET @StartP = 0
			SET @EndP = 0
			SET @EndH = 0
			SET @Hidden = 0
			SET @Param = NULL
			SET @Desc = ''
			SELECT @StartP = CHARINDEX('<Param name="', @Params, @Pos) + 13
			SELECT @EndP = CHARINDEX('">', @Params, @StartP)
			SELECT @StartD = CHARINDEX('<Desc>', @Params, @EndP) + 6
			SELECT @EndD = CHARINDEX('</Desc>', @Params, @StartD)		
			IF(@EndP > @Pos)
			SELECT @Param = SUBSTRING(@Params, @StartP, @EndP - @StartP)

			IF(@EndD > @Pos)
			SELECT @Desc = SUBSTRING(@Params, @StartD, @EndD - @StartD)

			SELECT @EndH = CHARINDEX('</Param>', @Params, @StartP)
			IF(@StartP < @EndH)
			BEGIN
				SELECT @HiddenTxt = SUBSTRING(@Params,@StartP,@EndH-@StartP)
				SELECT @Hidden = CHARINDEX('<I_Type>I_HIDDEN()</I_Type>',@HiddenTxt)
			END

			IF(@Hidden = 0)			
			INSERT #tmp VALUES(@Param, @Desc)

			IF(@EndP > 0 AND @EndP > @Pos)
			BEGIN
				SELECT @Pos = @EndP
			END
			IF(@EndD > 0 AND @EndD > @Pos)
			BEGIN
				SELECT @Pos = @EndD
			END
					
			SELECT @Dummy = CHARINDEX('<Param name="', @Params, @Pos) + 13
		END
	
	END
	ELSE
	BEGIN

	DECLARE @P1 varchar(8000), @P2 varchar(8000), @P3 varchar(8000), @P4 varchar(8000), @P5 varchar(8000), @P6 varchar(8000), @P7 varchar(8000), @P8 varchar(8000), @P9 varchar(8000), @P10 varchar(8000) 
	DECLARE @P11 varchar(8000), @P12 varchar(8000), @P13 varchar(8000), @P14 varchar(8000), @P15 varchar(8000),@P16 varchar(8000), @P17 varchar(8000), @P18 varchar(8000), @P19 varchar(8000), @P20 varchar(8000) 
		SELECT 
			@P1 = REPLACE (SUBSTRING(TextField, 	1, 	8000), '''', '"'),
			@P2 = REPLACE (SUBSTRING(TextField, 	8001, 	8000), '''', '"'),
			@P3 = REPLACE (SUBSTRING(TextField, 	16001, 	8000), '''', '"'),
			@P4 = REPLACE (SUBSTRING(TextField, 	24001, 	8000), '''', '"'),
			@P5 = REPLACE (SUBSTRING(TextField, 	32001, 	8000), '''', '"'),
			@P6 = REPLACE (SUBSTRING(TextField, 	40001, 	8000), '''', '"'),
			@P7 = REPLACE (SUBSTRING(TextField, 	48001, 	8000), '''', '"'),
			@P8 = REPLACE (SUBSTRING(TextField, 	56001, 	8000), '''', '"'),
			@P9 = REPLACE (SUBSTRING(TextField, 	64001, 	8000), '''', '"'),
			@P10 = REPLACE (SUBSTRING(TextField, 	72001,	8000), '''', '"'),
			@P11 = REPLACE (SUBSTRING(TextField, 	80001,	8000), '''', '"'),
			@P12 = REPLACE (SUBSTRING(TextField, 	88001,	8000), '''', '"'),
			@P13 = REPLACE (SUBSTRING(TextField, 	96001,	8000), '''', '"'),
			@P14 = REPLACE (SUBSTRING(TextField, 	104001,	8000), '''', '"'),
			@P15 = REPLACE (SUBSTRING(TextField, 	112001,	8000), '''', '"'),
			@P16 = REPLACE (SUBSTRING(TextField, 	120001,	8000), '''', '"'),
			@P17 = REPLACE (SUBSTRING(TextField, 	128001,	8000), '''', '"'),
			@P18 = REPLACE (SUBSTRING(TextField, 	136001,	8000), '''', '"'),
			@P19 = REPLACE (SUBSTRING(TextField, 	144001,	8000), '''', '"'),
			@P20 = REPLACE (SUBSTRING(TextField, 	152001,	8000), '''', '"')
		FROM dbo.TextPt WHERE TextPointerID = @textid
		DECLARE @iDoc int

		INSERT #tmp
		exec 
		(' 
		declare @iDoc int
		exec sp_xml_preparedocument @iDoc output, ''' + 
				@P1 + @P2 + @P3 + @P4 + @P5 + @P6 + @P7 + @P8 + @P9 + @P10 +
				@P11 + @P12 + @P13 + @P14 + @P15 + @P16 + @P17 + @P18 + @P19 + @P20 +
				''' 
		SELECT    *
		FROM       OPENXML (@iDoc, ''/Parameter/Param'',1)
		            WITH (
				name varchar(100) ''@name''
				, [Desc] varchar(200) ''Desc''
		)

		exec sp_xml_removedocument @iDoc
		')
	END

	INSERT #tmp (Parameter, Description)
	VALUES ('*** CLEAR SELECTION ***', 'Choose this to clear all current selections')

	SELECT * FROM #tmp WHERE Parameter <> 'AKPID'
	DROP TABLE #tmp
END


GO


