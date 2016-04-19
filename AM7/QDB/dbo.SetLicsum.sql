IF OBJECT_ID ( 'dbo.SetLicsum', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[SetLicsum]
GO


CREATE PROCEDURE [dbo].[SetLicsum]
	@cnt int, @deltable int,
	@id1 int, @qty1 int, @exp1 int, @vname1 varchar(20), @dispname1 varchar(255),@st1 int,
	@id2 int, @qty2 int, @exp2 int, @vname2 varchar(20), @dispname2 varchar(255),@st2 int,
	@id3 int, @qty3 int, @exp3 int, @vname3 varchar(20), @dispname3 varchar(255),@st3 int,
	@id4 int, @qty4 int, @exp4 int, @vname4 varchar(20), @dispname4 varchar(255),@st4 int,
	@id5 int, @qty5 int, @exp5 int, @vname5 varchar(20), @dispname5 varchar(255),@st5 int,
	@id6 int, @qty6 int, @exp6 int, @vname6 varchar(20), @dispname6 varchar(255),@st6 int,
	@id7 int, @qty7 int, @exp7 int, @vname7 varchar(20), @dispname7 varchar(255),@st7 int,
	@id8 int, @qty8 int, @exp8 int, @vname8 varchar(20), @dispname8 varchar(255),@st8 int,
	@id9 int, @qty9 int, @exp9 int, @vname9 varchar(20), @dispname9 varchar(255),@st9 int,
	@id10 int, @qty10 int, @exp10 int, @vname10 varchar(20), @dispname10 varchar(255),@st10 int
WITH ENCRYPTION
AS

DECLARE @rc int
IF (@cnt < 1 OR @cnt > 10)
BEGIN
  RAISERROR('SetLicsum: invalid count %d',18,-1,@cnt)
  RETURN -1
END
IF (@deltable <> 0)
BEGIN
  DELETE dbo.licensesum
  IF (@@ERROR<>0)
  BEGIN
    RAISERROR('SetLicsum: failed to delete dbo.licensesum',18,-1)
    RETURN -1
  END
END
IF (@cnt > 0)
  EXEC @rc = dbo.set_licsum @id1, @qty1, @exp1, @vname1, @dispname1, @st1
IF (@cnt > 1)
  EXEC @rc = dbo.set_licsum @id2, @qty2, @exp2, @vname2, @dispname2, @st2 
IF (@cnt > 2)
  EXEC @rc = dbo.set_licsum @id3, @qty3, @exp3, @vname3, @dispname3, @st3 
IF (@cnt > 3)
  EXEC @rc = dbo.set_licsum @id4, @qty4, @exp4, @vname4, @dispname4, @st4
IF (@cnt > 4)
  EXEC @rc = dbo.set_licsum @id5, @qty5, @exp5, @vname5, @dispname5, @st5 
IF (@cnt > 5)
  EXEC @rc = dbo.set_licsum @id6, @qty6, @exp6, @vname6, @dispname6, @st6 
IF (@cnt > 6)
  EXEC @rc = dbo.set_licsum @id7, @qty7, @exp7, @vname7, @dispname7, @st7 
IF (@cnt > 7)
  EXEC @rc = dbo.set_licsum @id8, @qty8, @exp8, @vname8, @dispname8, @st8 
IF (@cnt > 8)
  EXEC @rc = dbo.set_licsum @id9, @qty9, @exp9, @vname9, @dispname9, @st9 
IF (@cnt > 9)
  EXEC @rc = dbo.set_licsum @id10, @qty10, @exp10, @vname10, @dispname10, @st10
RETURN 0


GO


