IF OBJECT_ID ( 'dbo.Up_AgentBuildIDList', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[Up_AgentBuildIDList]
GO


CREATE Procedure [dbo].[Up_AgentBuildIDList]
WITH ENCRYPTION
As
Select 'Computer'=MachineName,
       BuildID = Max(Version),
       Version = Case SubString(Max(Version),1,3)
                 When  '4.3' Then '4.3'
                 When  '4.0' Then '4.0'
                 When  '3.4' Then '3.4'
                 When  '3.0' Then '3.0'
                 When  '3.5' Then '3.5'
                 When  '4.5' Then '5.0'
                 When  '4.6' Then '5.0.1'
                 When  '6.0' Then '6.0'
		 When  '6.5' Then '6.5'
		 When  '6.7' Then '6.7'
		 When  '7.0' Then '7.0'
                 Else 'Unknown'
                 End
       From dbo. Version WHERE MachineName NOT IN (SELECT MachineName FROM Version WHERE Component = 'AppManagerAgent')
       Group By MachineName 
	UNION 
Select 'Computer'=MachineName,
       BuildID = Max(Version),
       Version = Case SubString(Max(Version),1,3)
                 When  '4.3' Then '4.3'
                 When  '4.0' Then '4.0'
                 When  '3.4' Then '3.4'
                 When  '3.0' Then '3.0'
                 When  '3.5' Then '3.5'
                 When  '4.5' Then '5.0'
                 When  '4.6' Then '5.0.1'
                 When  '6.0' Then '6.0'
		 When  '6.5' Then '6.5'
		 When  '6.7' Then '6.7'
		 When  '7.0' Then '7.0'
                 Else 'Unknown'
                 End
       From dbo. Version WHERE Component = 'AppManagerAgent'
       Group By MachineName 


GO


