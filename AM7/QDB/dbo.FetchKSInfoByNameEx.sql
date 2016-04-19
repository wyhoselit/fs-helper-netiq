IF OBJECT_ID ( 'dbo.FetchKSInfoByNameEx', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchKSInfoByNameEx]
GO




CREATE PROCEDURE [dbo].[FetchKSInfoByNameEx]
	@ksname varchar(256),
	@versid int,
	@reqfolderlist int OUT,
	@delim varchar(10) OUT,
	@reqfullpath int OUT,
	@styleversion int OUT,
	@pathdelim varchar(10) OUT
WITH ENCRYPTION
AS
DECLARE @ksid int
SELECT 	@ksid=KSID,
        @reqfolderlist = CASE WHEN Status & 0x00200000 = 0x00200000 THEN 1 ELSE 0 END,
		@delim = Delimiter,
		@reqfullpath = CASE WHEN Status & 0x00400000 = 0x00400000 THEN 1 ELSE 0 END,
		@styleversion = CASE WHEN Status & 0x80000000 = 0x80000000 THEN 4 ELSE 3 END,
		@pathdelim = PathDelimiter
	FROM    dbo.KS 
	WHERE   Name = @ksname 
	AND   	VersID = @versid
IF (@@ROWCOUNT <> 1)
BEGIN
  RAISERROR('FetchKSObjTypeDefByNameEx: Invalid KS name %s and versid %d', 18,-1,@ksname, @versid)
  RETURN -1
END
RETURN 0


GO


