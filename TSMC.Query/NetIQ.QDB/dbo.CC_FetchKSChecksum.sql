IF OBJECT_ID ( 'dbo.CC_FetchKSChecksum', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[CC_FetchKSChecksum]
GO




CREATE PROCEDURE [dbo].[CC_FetchKSChecksum]
   @KSNAME          VARCHAR(256)  = '%',
   @VERSIONMASK     INT          = -1
WITH ENCRYPTION
AS
BEGIN   
   IF (@KSNAME = '')
      SET @KSNAME = '%'
   ELSE
      SET @KSNAME = dbo.CC_fnConvertToIntName(@KSNAME)

   CREATE TABLE #KSActionTempTable (
      KSID		   INT,
      VersID		INT,
      ActionXML	VARCHAR(4000)
   )

   CREATE TABLE #KSChecksumTempTable (
      Name		   VARCHAR(256),
      VersID		INT,
      Status		INT,
      Chksum		INT
   )

   IF (dbo.CC_fnIsKSG(@KSNAME) = 1)
   BEGIN
      INSERT INTO #KSActionTempTable
         SELECT KSID, KS.VersID, TextField FROM KS, VirtualKS VKS, TextPt T
            WHERE (VKS.Name = @KSNAME) AND (KS.Name LIKE (CAST(VKS.VirtualKSID AS VARCHAR(20)) + ':%') AND (KS.KSActionXMLPt = T.TextPointerID))
      IF (@@ERROR <> 0)
      BEGIN
         RAISERROR('CC_FetchKSChecksum: Failed to populate the Knowledge Script Group (%s) members and their action Knowledge Scripts information.',18,-1, @KSNAME)
         RETURN -1
      END
   END
   ELSE
   BEGIN
      INSERT INTO #KSActionTempTable
         SELECT KSID, VersID, TextField FROM KS, TextPt T
            WHERE (Name = @KSNAME) AND ((VersID & @VERSIONMASK) <> 0) AND (KS.KSActionXMLPt = T.TextPointerID)
      IF (@@ERROR <> 0)
      BEGIN
         RAISERROR('CC_FetchKSChecksum: Failed to populate the Knowledge Script (%s) and its action Knowledge Scripts information.',18,-1, @KSNAME)
         RETURN -1
      END
   END

   DECLARE @idoc	INT
   DECLARE @ksid	INT
   DECLARE @name	VARCHAR(256)
   DECLARE @versID	INT
   DECLARE @status	INT
   DECLARE @chksum	INT
   DECLARE @actionXML	VARCHAR(4000)
   DECLARE ksActionCursor CURSOR FOR
   SELECT * FROM #KSActionTempTable
   OPEN ksActionCursor
   FETCH NEXT FROM ksActionCursor INTO @ksid, @versID, @actionXML
   WHILE (@@FETCH_STATUS = 0)
   BEGIN
      EXEC sp_xml_preparedocument @idoc OUTPUT, @actionXML
      INSERT INTO #KSChecksumTempTable
         SELECT [Name], VersID, Status, ReservedInteger1 FROM KS WHERE KSID=@ksid OR Name IN
         (
            SELECT * FROM OPENXML (@idoc, '/ActionDef/Action/KS', 1) WITH ([name]  varchar(81))
         )
      EXEC sp_xml_removedocument @idoc
      IF (@@ERROR <> 0)
      BEGIN
         DEALLOCATE ksActionCursor
         RAISERROR('CC_FetchKSChecksum: Failed to populate the action Knowledge Scripts information.',18,-1)
         RETURN -1
      END

      FETCH NEXT FROM ksActionCursor INTO @ksid, @versID, @actionXML
   END
   DEALLOCATE ksActionCursor

   DECLARE ksChecksumCursor CURSOR FOR
      SELECT * FROM #KSChecksumTempTable
   OPEN ksChecksumCursor
   FETCH NEXT FROM ksChecksumCursor INTO @name, @versID, @status, @chksum
   WHILE (@@FETCH_STATUS = 0)
   BEGIN
      DECLARE @extName VARCHAR(256)
      SET @extName = dbo.CC_fnConvertToExtName(@name)
      SELECT @ksid = KSID FROM KS WHERE Name = @name AND VersID = @versID
      IF (@chksum is null)
         EXEC dbo.UpdateKSChkSum @ksid, @chksum output
      UPDATE #KSChecksumTempTable SET Name = @extName, Chksum = @chksum WHERE Name = @name
      IF (@@ERROR <> 0)
      BEGIN
         DEALLOCATE ksChecksumCursor
         RAISERROR('CC_FetchKSChecksum: Failed to calculate the checksum value for %s.',18,-1, @name)
         RETURN -1
      END

      FETCH NEXT FROM ksChecksumCursor INTO @name, @versID, @status, @chksum
   END
   DEALLOCATE ksChecksumCursor

   SELECT DISTINCT * FROM #KSChecksumTempTable ORDER BY Name, VersID ASC
END


GO


