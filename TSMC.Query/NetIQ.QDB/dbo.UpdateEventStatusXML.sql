IF OBJECT_ID ( 'dbo.UpdateEventStatusXML', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[UpdateEventStatusXML]
GO


CREATE PROCEDURE dbo.[UpdateEventStatusXML]
(
     @eventIDXML    NTEXT,
     @status      INT,
     @accountName NVARCHAR(256) = ''
)
WITH ENCRYPTION
AS
BEGIN
   DECLARE @idoc INT
   EXEC sp_xml_preparedocument @idoc OUTPUT, @eventIDXML
      SELECT [ID] INTO #EventIDTable FROM OPENXML (@idoc, '/Events/Event', 1) WITH ([ID] INT)
   EXEC sp_xml_removedocument @idoc

   DECLARE @eventID INT
   DECLARE @actual INT
   DECLARE eventIDCursor CURSOR FOR
   SELECT [ID] FROM #EventIDTable
   OPEN eventIDCursor
   FETCH NEXT FROM eventIDCursor INTO @eventID
   WHILE (@@FETCH_STATUS = 0)
   BEGIN
     EXEC UpdateEventStatus @eventID, @status, -1, @actual OUTPUT, @accountName
     FETCH NEXT FROM eventIDCursor INTO @eventID
   END
   CLOSE eventIDCursor
   DEALLOCATE eventIDCursor
END


GO


