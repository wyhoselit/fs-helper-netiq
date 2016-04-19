IF OBJECT_ID ( 'dbo.FetchKSInfoByName', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[FetchKSInfoByName]
GO




CREATE PROCEDURE [dbo].[FetchKSInfoByName]
	@ksname varchar(256),
	@versid int,
	@reqfolderlist int OUT,
	@delim varchar(10) OUT,
	@reqfullpath int OUT,
	@pathdelim varchar(10) OUT
WITH ENCRYPTION
AS

DECLARE @rc int
DECLARE @styleversion int

EXEC @rc = dbo.FetchKSInfoByNameEx
	@ksname,
	@versid,
	@reqfolderlist OUT,
	@delim OUT,
	@reqfullpath OUT,
	@styleversion OUT,
	@pathdelim OUT
RETURN @rc


GO


