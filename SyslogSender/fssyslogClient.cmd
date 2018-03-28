@echo off

set datetimef=%date:~-4%_%date:~3,2%_%date:~0,2%__%time:~0,2%_%time:~3,2%_%time:~6,2%

"C:\Program Files (x86)\NetIQ\AppManager\bin\FSsyslogClient.exe" "1" "ph89n009" "514" "TCP" "1" "[%datetimef%] myTestMessage and so on...中文-dns-ph89n009"

"C:\Program Files (x86)\NetIQ\AppManager\bin\FSsyslogClient.exe" "1" "localhost" "514" "TCP" "1" "[%datetimef%] Syslog Test"

"C:\Program Files (x86)\NetIQ\AppManager\bin\FSsyslogClient.exe" "1" "ph89n009" "515" "TCP" "1" "[%datetimef%] Syslog Test Fail"
"C:\Program Files (x86)\NetIQ\AppManager\bin\FSsyslogClient.exe" "1" "ph89n009" "514" "UDP" "1" "[%datetimef%] Syslog Test Fail"
