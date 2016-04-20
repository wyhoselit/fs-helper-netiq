server = InputBox("DB Server","Enter DB Server ", "")
qdb = InputBox("Netiq DB Name","Enter Netiq DB name","QDB")
user = InputBox("DB Username","Enter DB Username","sa")
password = InputBox("DB password", "Enter " & user &" Password", "" )

Dim objShell
Set objShell = CreateObject("WScript.Shell")

objShell.Run "typeutil.exe delete "& server & ":" & qdb & ":" & user & ":" & password & " LINUX "
