IF OBJECT_ID ( 'dbo.RESetRuleFlags', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[RESetRuleFlags]
GO


CREATE PROCEDURE dbo.[RESetRuleFlags]
(
     @idRule  uniqueidentifier,
     @flags   NVARCHAR(4000)=NULL    
)
WITH ENCRYPTION
AS
BEGIN


   SELECT * from dbo.Rules WHERE RuleID is null


END


GO


