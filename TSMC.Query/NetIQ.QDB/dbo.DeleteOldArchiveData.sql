IF OBJECT_ID ( 'dbo.DeleteOldArchiveData', 'P' ) IS NOT NULL
DROP PROCEDURE [dbo].[DeleteOldArchiveData]
GO











CREATE PROCEDURE [dbo].[DeleteOldArchiveData] 
    @days int, 
    @DataID int = 0
WITH ENCRYPTION
AS
BEGIN
DECLARE @time int, @now int, @purgetime int
DECLARE @stime int, @pidx int

exec master..nqp_sp_try 'DeleteOldArchiveData', @pidx output, @stime output

SELECT @time = @days * 24 * 60 *60 
EXEC master..nq_now @now out
SET @purgetime = @now - @time 


DECLARE @val int
SELECT @val = val FROM dbo.GlobalPref WHERE name = 'ArchiveDataMonthsKept'
IF (@val <> 0)
BEGIN
    RAISERROR('DeleteOldArchiveData:Data is set to be transferred to Aggregate tables, Cannot delete ArchiveData',18,-1)
    exec master..nqp_sp_error @pidx
    RETURN -1
END

IF (@DataID = 0) 
BEGIN
    CREATE TABLE #t (DataID int)
    
    INSERT INTO #t
        SELECT DISTINCT DataID 
        FROM dbo.ArchiveData WHERE Time < @purgetime 

    SELECT TOP 1 @DataID = DataID
        FROM #t 

    WHILE @DataID IS NOT NULL
    BEGIN
        
        DELETE dbo.ArchiveData WHERE DataID = @DataID AND Time < @purgetime 
        IF NOT EXISTS ( SELECT DataID FROM DataHeader WHERE DataID = @DataID AND Status & 0x08000000 = 0)
        BEGIN
            
            DELETE dbo.ArchiveDataHeader WHERE DataID = @DataID
        END
	DELETE dbo.ArchiveDataPreserveList WHERE DataID = @DataID
	    AND NOT EXISTS (SELECT 1 FROM dbo.DataHeader WHERE DataID = @DataID AND Status & 0x08000000 = 0)

        DELETE FROM #t
            WHERE DataID = @DataID
        SET @DataID = NULL
        SELECT TOP 1 @DataID = DataID FROM #t
    END
END
ELSE
BEGIN 
    
    
    IF NOT EXISTS (SELECT DataID FROM DataHeader WHERE DataID = @DataID AND Status & 0x08000000 = 0) 
    BEGIN
        DELETE dbo.ArchiveDataHeader WHERE DataID = @DataID
        DELETE dbo.ArchiveDataPreserveList WHERE DataID = @DataID
	    AND NOT EXISTS (SELECT 1 FROM dbo.DataHeader WHERE DataID = @DataID AND Status & 0x08000000 = 0)
    END

    
    
    IF @days IS NULL 
        DELETE dbo.ArchiveData WHERE DataID = @DataID
    Else
        DELETE dbo.ArchiveData WHERE @now-Time > @time AND DataID = @DataID
END

exec master..nqp_sp_done @pidx, @stime
RETURN 0
END


GO


