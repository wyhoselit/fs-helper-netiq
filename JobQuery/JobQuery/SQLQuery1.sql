--https://stackoverflow.com/questions/15745042/efficiently-convert-rows-to-columns-in-sql-server

Declare @SampleData table 
    ([Id] int, [Value] varchar(max), [ColumnName] varchar(max))
    
INSERT INTO @SampleData
    ([Id], [Value], [ColumnName])
VALUES
    (1, 'John', 'FirstName'),
    (2, '2.4', 'Amount'),
    (3, 'ZH1E4A', 'PostalCode'),
    (4, 'Fork', 'LastName'),
    (5, '857685', 'AccountNumber'),
	
    (6, 'John1', 'FirstName'),
    (7, '2.5', 'Amount'),
    (8, 'ZH1E4A1', 'PostalCode'),
    (9, 'Fork1', 'LastName'),
    (10, '857686', 'AccountNumber')
;


select Firstname, Amount, PostalCode, LastName, AccountNumber
from
(
  select value, columnname
  from @SampleData
) d
pivot
(
  max(value)
  for columnname in (Firstname, Amount, PostalCode, LastName, AccountNumber)
) piv;