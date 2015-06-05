IF db_id('DeleteRecord') IS NOT NULL
BEGIN
    ALTER DATABASE DeleteRecord SET SINGLE_USER WITH ROLLBACK IMMEDIATE; 
    DROP DATABASE DeleteRecord; 
END

CREATE DATABASE DeleteRecord 
ON PRIMARY 
(  
    NAME = N'DelRecord',  
    FILENAME = N'D:\DB\DelRecord.mdf', 
    SIZE = 100MB, 
    MAXSIZE = 1000MB, 
    FILEGROWTH = 100MB 
)
LOG ON 
( 
    NAME = N'DelRecord_log', 
    FILENAME = N'D:\DB\DelRecord.ldf', 
    SIZE = 100MB, 
    MAXSIZE = 1GB, 
    FILEGROWTH = 100MB 
); 
GO 

-- change the recovery model to SIMPLE 
ALTER DATABASE DeleteRecord SET RECOVERY SIMPLE; 
GO

-- Now create a table with a clustered index on an Id and add 100.000 records 
USE DeleteRecord; 
GO

CREATE TABLE dbo.bigtable
(
   Id  int                      NOT NULL    IDENTITY (1, 1),
   c1  char(100)     NOT NULL    DEFAULT ('only stupid stuff'),
   c2  varchar(100)  NOT NULL    DEFAULT ('more stupid stuff'), 
   c3  date                    NOT NULL    DEFAULT (getdate()),  

    CONSTRAINT pk_bigTable PRIMARY KEY CLUSTERED (Id)
);
GO 

SET NOCOUNT ON
GO

INSERT INTO dbo.bigtable DEFAULT VALUES
GO 100000