IF OBJECT_ID ( 'dbo.RETestRule', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[RETestRule]
GO


CREATE PROCEDURE dbo.[RETestRule]
(
  @viewid int    
)
WITH ENCRYPTION
AS
BEGIN

SET NOCOUNT ON



CREATE TABLE #machines ( idMachine int )
CREATE TABLE #qualifiedmachines (idMachine int)


insert into #machines
  SELECT RootMachineObjID FROM dbo.Object WHERE IsValid=1 AND IsMachine=1

  
DECLARE @textptr int
SELECT @textptr = r.SQLTextPointerID  FROM  Rules r 
JOIN Query q on r.RuleID = q.RuleID
JOIN Views v on q.ViewID=v.ViewID
WHERE v.ViewID= @viewid

PRINT ' Execute '

DECLARE @cmd NVARCHAR(4000)
SET @cmd = 'SELECT NTextField FROM dbo.ConvertTextToNText('+STR(@textptr)+')'

DECLARE @RC INT
EXEC @RC=sp_execresultset @cmd
SELECT @RC
IF @@TRANCOUNT <> 0
BEGIN
  RAISERROR('Error during calculation',18,-1)
  ROLLBACK TRANSACTION
END


SELECT idMachine, [Name] FROM dbo.Object o
JOIN  #qualifiedmachines q on o.RootMachineObjID = idMachine 
END 


GO


