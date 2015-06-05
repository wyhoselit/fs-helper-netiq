
-- Drop the staging table
IF OBJECT_ID('dbo.bigtable_intermediate', 'U') IS NOT NULL
    DROP TABLE dbo.bigtable_intermediate;
    GO

BEGIN TRANSACTION
    -- Bulk logged 
    SELECT  * INTO dbo.bigtable_intermediate 
    FROM dbo.bigtable 
    WHERE Id % 2 = 1;

    -- minimal logged because DDL-Operation 
    TRUNCATE TABLE dbo.bigtable;

    SET IDENTITY_INSERT dbo.bigTable ON; 
    INSERT INTO dbo.bigtable (Id, c1, c2, c3)
    SELECT Id, c1, c2, c3 FROM dbo.bigtable_intermediate ORDER BY Id;
    SET IDENTITY_INSERT dbo.bigtable OFF;

    SELECT  database_transaction_log_bytes_used
    FROM    sys.dm_tran_database_transactions
    WHERE   database_id = db_id('DeleteRecord');
ROLLBACK TRANSACTION

