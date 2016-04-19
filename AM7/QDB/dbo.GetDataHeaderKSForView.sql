IF OBJECT_ID ( 'dbo.GetDataHeaderKSForView', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetDataHeaderKSForView]
GO


CREATE procedure [dbo].[GetDataHeaderKSForView] @viewname varchar(128)
WITH ENCRYPTION
as
declare @viewid int
select @viewid = ViewID from dbo.Views where Name = @viewname
select distinct '[All KSs]' ModKSName , 1 ord
UNION
select distinct ModKSName, 2 ord
	from dbo.fnDataHeaderForView (@viewid)
	order by ord, ModKSName


GO


