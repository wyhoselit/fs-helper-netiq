server = InputBox("DB Server","Enter DB Server ", "")
qdb = InputBox("Netiq DB Name","Enter Netiq DB name","QDB")
user = InputBox("DB Username","Enter DB Username","sa")
password = InputBox("DB password", "Enter " & user &" Password", "" )

Dim objShell
Set objShell = CreateObject("WScript.Shell")

objShell.Run "typeutil.exe checkin "& server & ":" & qdb & ":" & user & ":" & password & " LINUX-obj.xml "
objShell.Run "typeutil.exe display "& server & ":" & qdb & ":" & user & ":" & password & " LINUX "

objshell.Run "kscheckin.exe  -e "& server & ":" & qdb & ":" & user & ":" & password & "  -k ks\ALESSLINUX_*"

