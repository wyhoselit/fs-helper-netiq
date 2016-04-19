IF OBJECT_ID ( 'dbo.GetPrefBySection', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetPrefBySection]
GO


CREATE PROCEDURE [dbo].[GetPrefBySection]
	@machinename varchar(128),
	@username varchar(30),
	@sectionname varchar(128)
WITH ENCRYPTION
AS
SET NOCOUNT ON
DECLARE @userid varbinary(85)
SELECT @machinename=ISNULL(@machinename,'*'),
	@userid=ISNULL(SUSER_SID(ISNULL(@username,'')),0),
	@sectionname=ISNULL(@sectionname,'*')
SELECT KeyName, Value
  FROM dbo.Preference WITH (index=1)
  WHERE MachineName=@machinename AND UserID=@userid AND SectionName=@sectionname
IF (@@ERROR<>0)
BEGIN
  RAISERROR('GetPrefBySection: failed to get entry <machinename %s, username %s, sectionname %s>',18,-1,
	@machinename,@username,@sectionname)
  RETURN -1
END
RETURN 0


GO


