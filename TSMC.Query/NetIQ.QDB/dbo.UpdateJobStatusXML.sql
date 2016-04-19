IF OBJECT_ID ( 'dbo.UpdateJobStatusXML', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateJobStatusXML]
GO


CREATE PROCEDURE dbo.[UpdateJobStatusXML]
(
     @jobIDXML    NTEXT,
     @status      INT,
     @accountName NVARCHAR(256) = ''
)
WITH ENCRYPTION
AS
BEGIN
   DECLARE @idoc INT
   EXEC sp_xml_preparedocument @idoc OUTPUT, @jobIDXML
      SELECT [ID] INTO #JobIDTable FROM OPENXML (@idoc, '/Jobs/Job', 1) WITH ([ID] INT)
   EXEC sp_xml_removedocument @idoc

   DECLARE @jobID INT
   DECLARE @actual INT
   DECLARE jobIDCursor CURSOR FOR
   SELECT [ID] FROM #JobIDTable
   OPEN jobIDCursor
   FETCH NEXT FROM jobIDCursor INTO @jobID
   WHILE (@@FETCH_STATUS = 0)
   BEGIN
     EXEC uiChangeJobStatus @jobID, @status, -1, @actual OUTPUT, @accountName
     FETCH NEXT FROM jobIDCursor INTO @jobID
   END
   CLOSE jobIDCursor
   DEALLOCATE jobIDCursor
END


GO


