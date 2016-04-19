IF OBJECT_ID ( 'dbo.REfnMatchVersion', 'FN' ) IS NOT NULL
DROP FUNCTION [dbo].[REfnMatchVersion]
GO


CREATE FUNCTION dbo.[REfnMatchVersion] 
(
    @leftVersion  NVARCHAR(256), 
    @rightVersion NVARCHAR(256)
)
RETURNS INT
WITH ENCRYPTION
AS
BEGIN

DECLARE @result BIT

DECLARE @leftMajor INT
DECLARE @leftMinor INT
DECLARE @leftBuild INT
DECLARE @leftRev   INT

DECLARE @rightMajor INT
DECLARE @rightMinor INT
DECLARE @rightBuild INT
DECLARE @rightRev   INT

DECLARE @str1 NVARCHAR(256)
DECLARE @str2 NVARCHAR(256)
DECLARE @str3 NVARCHAR(256)
DECLARE @str4 NVARCHAR(256)


SELECT @str1 = LTRIM(PARSENAME(@leftVersion,1)),
       @str2 = LTRIM(PARSENAME(@leftVersion,2)),
       @str3 = LTRIM(PARSENAME(@leftVersion,3)),   
       @str4 = LTRIM(PARSENAME(@leftVersion,4))


IF @str1 is null and @str2 is null and @str3 is null and @str4 is null
   RETURN -10

SELECT  
@leftMajor = CASE WHEN 1=ISNUMERIC(@str4) THEN CAST( @str4 As INT) ELSE NULL END,
@leftMinor = CASE WHEN 1=ISNUMERIC(@str3) THEN CAST( @str3 As INT) ELSE NULL END,
@leftBuild = CASE WHEN 1=ISNUMERIC(@str2) THEN CAST( @str2 As INT) ELSE NULL END,
@leftRev   = CASE WHEN 1=ISNUMERIC(@str1) THEN CAST( @str1 As INT) ELSE NULL END

IF @leftRev is null
   RETURN -11


SELECT @str1 = LTRIM(PARSENAME(@rightVersion,1)),
       @str2 = LTRIM(PARSENAME(@rightVersion,2)),
       @str3 = LTRIM(PARSENAME(@rightVersion,3)),   
       @str4 = LTRIM(PARSENAME(@rightVersion,4))


IF @str1 is null and @str2 is null and @str3 is null and @str4 is null
   RETURN 10

SELECT  
@rightMajor = CASE WHEN 1 = ISNUMERIC(@str4) THEN CAST( @str4 As INT) ELSE NULL END,
@rightMinor = CASE WHEN 1 = ISNUMERIC(@str3) THEN CAST( @str3 As INT) ELSE NULL END,
@rightBuild = CASE WHEN 1 = ISNUMERIC(@str2) THEN CAST( @str2 As INT) ELSE NULL END,
@rightRev   = CASE WHEN 1 = ISNUMERIC(@str1) THEN CAST( @str1 As INT) ELSE NULL END

if @rightRev is null
  return 11



IF @leftMajor is NULL
  SELECT @leftMajor = @leftMinor, @leftMinor = @leftBuild, @leftBuild = @leftRev, @leftRev   = null

IF @leftMajor is NULL
  SELECT @leftMajor = @leftMinor, @leftMinor = @leftBuild, @leftBuild = null, @leftRev   = null

IF @leftMajor is NULL
  SELECT @leftMajor = @leftMinor, @leftMinor = null, @leftBuild = null, @leftRev   = null


IF @rightMajor is NULL
  SELECT @rightMajor = @rightMinor, @rightMinor = @rightBuild, @rightBuild = @rightRev, @rightRev   = null

IF @rightMajor is NULL
  SELECT @rightMajor = @rightMinor, @rightMinor = @rightBuild, @rightBuild = null, @rightRev   = null

IF @rightMajor is NULL
  SELECT @rightMajor = @rightMinor, @rightMinor = null, @rightBuild = null, @rightRev   = null



IF @leftMajor < @rightMajor
   RETURN -1

if @leftMajor > @rightMajor
   RETURN 1


IF @leftMinor is Null or @rightMinor is null
   return 0

IF @leftMinor < @rightMinor
   RETURN -1

if @leftMinor > @rightMinor
   RETURN 1


IF @leftBuild is NULL or @rightBuild is NULL
   return 0

IF @leftBuild < @rightBuild
   RETURN -1

if @leftBuild > @rightBuild
   RETURN 1


IF @leftRev is NULL or @rightRev is NULL
   return 0

IF @leftRev < @rightRev
   RETURN -1

if @leftRev > @rightRev
   RETURN 1   

RETURN 0
    
END 



GO


