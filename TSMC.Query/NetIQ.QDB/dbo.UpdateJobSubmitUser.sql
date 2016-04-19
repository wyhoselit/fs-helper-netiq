IF OBJECT_ID ( 'dbo.UpdateJobSubmitUser', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateJobSubmitUser]
GO


CREATE PROCEDURE dbo.[UpdateJobSubmitUser]
(
     @jobIDXML    NTEXT,
     @accountName NVARCHAR(256) = ''
)
WITH ENCRYPTION
AS
BEGIN
   DECLARE @idoc INT
   EXEC sp_xml_preparedocument @idoc OUTPUT, @jobIDXML
      SELECT [ID] INTO #JobIDTable FROM OPENXML (@idoc, '/Jobs/Job', 1) WITH ([ID] INT)
   EXEC sp_xml_removedocument @idoc

   UPDATE Job SET SubmitUserID = SUSER_SID(@accountName) WHERE JobID IN (SELECT [ID] FROM #JobIDTable)
   UPDATE JobHistory SET UserID = SUSER_SID(@accountName) WHERE JobID IN (SELECT [ID] FROM #JobIDTable) AND Operation = 'Create'
END


GO


