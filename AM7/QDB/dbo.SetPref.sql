IF OBJECT_ID ( 'dbo.SetPref', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[SetPref]
GO


CREATE PROCEDURE [dbo].[SetPref]
	@machinename varchar(128),
	@username varchar(30),
	@sectionname varchar(128),
	@keyname varchar(255),
	@value varchar(255)
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @userid varbinary(85)
IF (@keyname IS NULL)
BEGIN
  RAISERROR('SetPref: @keyname cannot be null',18,-1)
  RETURN -1
END
SELECT @machinename=ISNULL(@machinename,'*'),
	@userid=ISNULL(SUSER_SID(ISNULL(@username,'')),0),
	@sectionname=ISNULL(@sectionname,'*')


DELETE dbo.Preference
  WHERE MachineName=@machinename AND UserID=@userid AND SectionName=@sectionname AND KeyName=@keyname
IF (@@ERROR<>0)
BEGIN
  RAISERROR('SetPref: Failed to remove entry if any, machinename %s, username %s, sectionname %s, keyname %s, value %s',18,-1,
	@machinename,@username,@sectionname,@keyname,@value)
  RETURN -1
END

INSERT dbo.Preference(MachineName,UserID,SectionName,KeyName,Value)
  VALUES(@machinename, @userid, @sectionname, @keyname, @value)
IF (@@ROWCOUNT<>1 OR @@ERROR<>0)
BEGIN
  RAISERROR('SetPref: Failed to setup the entry <machinename %s, username %s, sectionname %s, keyname %s, value %s>',18,-1,
	@machinename,@username,@sectionname,@keyname,@value)
  RETURN -1
END
RETURN 0


GO


