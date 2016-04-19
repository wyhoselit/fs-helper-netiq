IF OBJECT_ID ( 'dbo.GetPref', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetPref]
GO


CREATE PROCEDURE [dbo].[GetPref]
	@machinename varchar(128),
	@username varchar(30),
	@sectionname varchar(128),
	@keyname varchar(255)
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @userid varbinary(85)
IF (@keyname IS NULL)
BEGIN
  RAISERROR('GetPref: @keyname cannot be null',18,-1)
  RETURN -1
END
SELECT @machinename=ISNULL(@machinename,'*'),
	@userid=ISNULL(SUSER_SID(ISNULL(@username,'')),0),
	@sectionname=ISNULL(@sectionname,'*')
SELECT Value
  FROM dbo.Preference WITH (index=1)
  WHERE MachineName=@machinename AND UserID=@userid AND SectionName=@sectionname AND KeyName=@keyname
IF (@@ROWCOUNT<>1)
BEGIN
  RAISERROR('GetPref: no such entry <machinename %s, username %s, sectionname %s, keyname %s>',18,-1,
	@machinename,@username,@sectionname,@keyname)
  RETURN -1
END
RETURN 0


GO


