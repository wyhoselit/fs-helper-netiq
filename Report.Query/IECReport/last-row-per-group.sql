SELECT current_timestamp, CAST(current_timestamp AS DATE)

select DATEDIFF(second, '1970/01/01 00:00:00', '2017/01/01') AS unix_timestamp, DATEADD(second,DATEDIFF(second, '1970/01/01 00:00:00', '2017/01/01'), CAST('1970-01-01 08:00:00' AS datetime)) 


--https://sqlsunday.com/2016/04/11/last-row-per-group/
--CREATE TABLE #dense (
DECLARE @dense TABLE (
    part    int NOT NULL,
    val     int NOT NULL,
    other   varchar(100) NOT NULL
);

--CREATE CLUSTERED INDEX PK ON #dense (part, val);

--INSERT INTO #dense (part, val, other)
INSERT INTO @dense (part, val, other)
SELECT TOP (100000)
    ROW_NUMBER() OVER (ORDER BY (SELECT NULL))/10000,
    ROW_NUMBER() OVER (ORDER BY (SELECT NULL))%10000,
    REPLICATE('x', 100)
FROM sys.columns AS c1
CROSS JOIN sys.columns AS c2
CROSS JOIN sys.columns AS c3;


--CREATE TABLE #selective (
DECLARE @selective TABLE  (
    part    int NOT NULL,
    val     int NOT NULL,
    other   varchar(100) NOT NULL
);

--CREATE CLUSTERED INDEX PK ON #selective (part, val);

--INSERT INTO #selective (part, val, other)
INSERT INTO @selective (part, val, other)
SELECT TOP (100000)
    ROW_NUMBER() OVER (ORDER BY (SELECT NULL))/3,
    ROW_NUMBER() OVER (ORDER BY (SELECT NULL))%3,
    REPLICATE('x', 100)
FROM sys.columns AS c1
CROSS JOIN sys.columns AS c2
CROSS JOIN sys.columns AS c3;

SELECT *
FROM (
    SELECT DISTINCT part
    FROM @dense) AS p
CROSS APPLY (
    SELECT TOP 1 d.*
    FROM @dense AS d
    WHERE d.part=p.part
    ORDER BY d.val DESC) AS x;

/*
SELECT *
FROM (
    SELECT *, (CASE WHEN LEAD(val, 1) OVER (
            PARTITION BY part
            ORDER BY val)
        IS NULL THEN 1 ELSE 0 END) AS _last
    FROM @dense
    ) AS sub
WHERE _last=1;


SELECT *
FROM (
    SELECT *, LAST_VALUE(val) OVER (
        PARTITION BY part
        ORDER BY val
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
        ) AS _max
    FROM @dense
    ) AS sub
WHERE val=_max;


SELECT *
FROM (
    SELECT *, MAX(val) OVER (PARTITION BY part) AS _max
    FROM @dense
    ) AS sub
WHERE val=_max;

SELECT *
FROM (
    SELECT *, ROW_NUMBER() OVER (
        PARTITION BY part
        ORDER BY val DESC) AS _row_desc
    FROM @dense
    ) AS sub
WHERE _row_desc=1;

--select * from @dense;


*/