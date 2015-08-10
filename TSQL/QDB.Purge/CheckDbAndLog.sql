
SELECT
      RTRIM(pc.[instance_name])  AS [instance_name]
    , RTRIM(pc.[counter_name])   AS [counter_name]
    , pc.[cntr_value]            AS [cntr_value]
FROM sys.dm_os_performance_counters AS [pc]
WHERE (pc.[counter_name] = 'Log File(s) Size (KB)' AND pc.[instance_name] IN (DB_NAME(), 'tempdb'))
OR (pc.[counter_name] = 'Log Bytes Flushed/sec' AND pc.[instance_name] IN (DB_NAME(), 'tempdb'))
OR (pc.[counter_name] = 'Log File(s) Used Size (KB)' AND pc.[instance_name] IN (DB_NAME(), 'tempdb'))
OR (pc.[counter_name] = 'Log Growths' AND pc.[instance_name] IN (DB_NAME(), 'tempdb'))
OR (pc.[counter_name] = 'Percent Log Used' AND pc.[instance_name] IN (DB_NAME(), 'tempdb'))
ORDER BY pc.[instance_name], pc.[counter_name]


--http://dbadiaries.com/how-to-delete-millions-of-rows-using-t-sql-with-reduced-impact
--http://craftydba.com/?p=3079
--http://datacentricity.net/2012/04/how-to-delete-from-large-tables-in-batches-without-growing-the-transaction-log/
