IF OBJECT_ID ( 'dbo.FetchKSID', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchKSID]
GO


CREATE PROCEDURE [dbo].[FetchKSID]
	@virtualksid int,
	@versid int = 0xFFFF,
	@langid int = 0xFFFF
WITH ENCRYPTION
AS


SELECT KSID
	FROM dbo.KS
	WHERE VirtualKSID = @virtualksid 
	AND VersID & @versid = VersID 
	AND	(LangID & @langid = LangID OR LangID & @langid = @langid)


GO


