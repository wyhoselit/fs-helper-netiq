IF OBJECT_ID ( 'dbo.getUNIXLicenseIDEx', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[getUNIXLicenseIDEx]
GO


CREATE PROCEDURE [dbo].[getUNIXLicenseIDEx]
	@licstr varchar(128),
	@licID int OUTPUT
WITH ENCRYPTION
AS
DECLARE @strTemp varchar(5), @intTemp int
SELECT	@strTemp = SUBSTRING(@licstr,
		CHARINDEX('(', @licstr) + 1,
		CHARINDEX(' CPU', @licstr) - CHARINDEX('(', @licstr))
IF (@strTemp IS NULL OR @@ERROR <>0)
BEGIN
	SELECT @licID = 0 
	RAISERROR('getUNIXLicenseIDEx: invalid UNIX lic str  %s. "CPU" or "(" misplaced.',18,-1,@licstr)
	RETURN -1
END

SELECT @intTemp = CONVERT(int, @strTemp)
IF (@intTemp IS NULL OR @@ERROR <>0)
BEGIN
	SELECT @licID = 0 
	RAISERROR('getUNIXLicenseIDEx: invalid UNIX lic str  %s. "CPU" or "(" misplaced.',18,-1,@licstr)
	RETURN -1
END

IF (@intTemp >= 40)
BEGIN	
	SELECT @licID = 84 
	RETURN 0
END

IF (@intTemp >= 28)
BEGIN	
	SELECT @licID = 83 
	RETURN 0
END

IF (@intTemp >= 17)
BEGIN	
	SELECT @licID = 75 
	RETURN 0
END

IF (@intTemp >= 9)
BEGIN	
	SELECT @licID = 74 
	RETURN 0
END

IF (@intTemp >= 3)
BEGIN	
	SELECT @licID = 73 
	RETURN 0
END

IF (@intTemp >= 1)
BEGIN	
	SELECT @licID = 72 
	RETURN 0
END




	SELECT @licID = 0 
	RAISERROR('getUNIXLicenseIDEx: CPU count (%d) for lic str (%s) should be > 0 ',18,-1, @intTemp, @licstr)
	RETURN -1





GO


