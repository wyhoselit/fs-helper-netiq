--https://www.sqlshack.com/multiple-options-to-transposing-rows-into-columns/


create table #InsuranceClaims
(
[RecKey]         [TINYINT] IDENTITY(1, 1) NOT NULL,
 [PolID]          [TINYINT] NOT NULL,
 [PolNumber]      [VARCHAR](10) NULL,
 [PolType]        [VARCHAR](15) NULL,
 [Effective Date]  [VARCHAR](15) NULL,
 [DocID]          [SMALLINT] NULL,
 [DocName]        [VARCHAR](10) NULL,
 [Submitted]      [TINYINT] NULL,
 [Outstanding]    [TINYINT] NULL
)


INSERT INTO #InsuranceClaims
([PolID],
 [PolNumber],
 [PolType],
 [Effective Date],
 [DocID],
 [DocName],
 [Submitted],
 [Outstanding]
)
VALUES
(2,
 'Pol002',
 'Hospital Cover',
 '01-Oct-07',
 1,
 'Doc A',
 0,
 1
),
(2,
 'Pol002',
 'Hospital Cover',
 '01-Oct-07',
 4,
 'Doc B',
 0,
 1
),
(2,
 'Pol002',
 'Hospital Cover',
 '01-Oct-07',
 5,
 'Doc C',
 1,
 0
),
(2,
 'Pol002',
 'Hospital Cover',
 '01-Oct-07',
 7,
 'Doc D',
 1,
 0
),
(2,
 'Pol002',
 'Hospital Cover',
 '01-Oct-07',
 10,
 'Doc E',
 1,
 0
),
(2,
 'Pol002',
 'Hospital Cover',
 '01-Oct-07',
 11,
 'Doc F',
 1,
 0
),
(3,
 'Pol003',
 'Hospital Cover',
 '01-Nov-08',
 1,
 'Doc A',
 1,
 0
),
(3,
 'Pol003',
 'Hospital Cover',
 '01-Nov-08',
 4,
 'Doc B',
 0,
 1
),
(3,
 'Pol003',
 'Hospital Cover',
 '01-Nov-08',
 5,
 'Doc C',
 0,
 1
),
(3,
 'Pol003',
 'Hospital Cover',
 '01-Nov-08',
 7,
 'Doc D',
 0,
 1
),
(3,
 'Pol003',
 'Hospital Cover',
 '01-Nov-08',
 10,
 'Doc E',
 0,
 1
),
(3,
 'Pol003',
 'Hospital Cover',
 '01-Nov-08',
 11,
 'Doc F',
 0,
 1
),
(3,
 'Pol003',
 'Hospital Cover',
 '01-Nov-08',
 11,
 'Doc G',
 0,
 1
);


select * from  #InsuranceClaims

DECLARE @cols NVARCHAR(MAX), @query NVARCHAR(MAX);
SET @cols = STUFF(
                 (
                     SELECT DISTINCT
                            ','+QUOTENAME(c.[DocName])
                     FROM  #InsuranceClaims c FOR XML PATH(''), TYPE
                 ).value('.', 'nvarchar(max)'), 1, 1, '');
SET @query = 'SELECT [PolNumber], '+@cols+'from (SELECT [PolNumber],
           [PolType],
           [submitted] AS [amount],
           [DocName] AS [category]
    FROM  #InsuranceClaims
    )x pivot (max(amount) for category in ('+@cols+')) p';
EXECUTE (@query);



DECLARE @columns NVARCHAR(MAX), @sql NVARCHAR(MAX);
SET @columns = N'';
SELECT @columns+=N', p.'+QUOTENAME([Name])
FROM
(
    SELECT [DocName] AS [Name]
    FROM #InsuranceClaims AS p
    GROUP BY [DocName]
) AS x;
SET @sql = N'
SELECT [PolNumber], '+STUFF(@columns, 1, 2, '')+' FROM (
SELECT [PolNumber], [Submitted] AS [Quantity], [DocName] as [Name] 
    FROM  #InsuranceClaims) AS j PIVOT (SUM(Quantity) FOR [Name] in 
	   ('+STUFF(REPLACE(@columns, ', p.[', ',['), 1, 1, '')+')) AS p;';
EXEC sp_executesql @sql



DECLARE @PolNumber NVARCHAR(255), @PolNumber5 NVARCHAR(255), @PolType VARCHAR(255), @DocName 
NVARCHAR(255), @Submitted INT, @Eff nVarchar(255), @message_T NVARCHAR(MAX);
SET @message_T = '';
SET @PolNumber5 = '';
DECLARE policyDocs_csr CURSOR
FOR
    SELECT [PolNumber],
           [PolType],
           [Effective Date],
           [DocName],
           [Submitted]
    FROM #InsuranceClaims
    ORDER BY [PolNumber];
OPEN policyDocs_csr;
FETCH NEXT FROM policyDocs_csr INTO @PolNumber, @PolType, @Eff, @DocName, @Submitted;
WHILE @@FETCH_STATUS = 0
    BEGIN
        IF @PolNumber5 <> @PolNumber
            SET @message_T = @message_T+CHAR(13)+@PolNumber+' | '+@PolType+' | '+CONVERT(VARCHAR, 
@eff)+' | '+@DocName+' ( '+CONVERT(VARCHAR, isnull(@submitted, ''))+' ) | ';
            ELSE
        IF @PolNumber5 = @PolNumber
            SET @message_T = @message_T+@DocName+' ( '+CONVERT(VARCHAR, isnull(@submitted, ''))+' ) | 
';
        SET @PolNumber5 = @PolNumber;
        FETCH NEXT FROM policyDocs_csr INTO @PolNumber, @PolType, @Eff, @DocName, @Submitted;
    END;
IF @@FETCH_STATUS <> 0
    PRINT @message_T;
CLOSE policyDocs_csr;
DEALLOCATE policyDocs_csr;


SELECT *
FROM
(
    SELECT [PolNumber],
           [PolType],
           [Effective Date],
           [DocName],
           [Submitted]
    FROM #InsuranceClaims
) AS SourceTable PIVOT(AVG([Submitted]) FOR [DocName] IN([Doc A],
                                                         [Doc B],
                                                         [Doc C],
                                                         [Doc D],
                                                         [Doc E])) AS PivotTable;

Drop table #InsuranceClaims
