IF OBJECT_ID ( 'dbo.GetDataHeaderKSForMachine', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[GetDataHeaderKSForMachine]
GO




CREATE procedure [dbo].[GetDataHeaderKSForMachine] @machinename varchar(128)
WITH ENCRYPTION
as
select distinct '[All KSs]' KSList
UNION
select distinct ModKSName KSList
	from dbo.fnDataHeaderForView (0)
	where MachineName = @machinename


GO


