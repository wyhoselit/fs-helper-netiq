IF OBJECT_ID ( 'dbo.Up_MatchObjUtil', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[Up_MatchObjUtil]
GO


CREATE Procedure [dbo].[Up_MatchObjUtil]
     @objid int,
     @buildid varchar(255) output
WITH ENCRYPTION
As
Select @buildid = Max(Version) 
From dbo.Version 
Where MachineName = (Select Name 
                     From dbo.Object 
                     Where ObjID = @objid)


GO


