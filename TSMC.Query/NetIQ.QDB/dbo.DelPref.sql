IF OBJECT_ID ( 'dbo.DelPref', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[DelPref]
GO


CREATE PROCEDURE [dbo].[DelPref]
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
  RAISERROR('DelPref: @keyname cannot be null',18,-1)
  RETURN -1
END
SELECT @machinename=ISNULL(@machinename,'*'),
	@userid=ISNULL(SUSER_SID(ISNULL(@username,'')),0),
	@sectionname=ISNULL(@sectionname,'*')
DELETE dbo.Preference
  WHERE MachineName=@machinename AND UserID=@userid AND SectionName=@sectionname AND KeyName=@keyname
IF (@@ROWCOUNT=0 OR @@ERROR<>0)
BEGIN
  RAISERROR('DelPref: no such entry <machinename %s, username %s, sectionname %s, keyname %s>',18,-1,
	@machinename,@username,@sectionname,@keyname)
  RETURN -1
END
RETURN 0


GO


