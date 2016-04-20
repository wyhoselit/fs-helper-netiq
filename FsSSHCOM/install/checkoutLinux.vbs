dim co
co  = msgBox("Remove LINUX Object?",4, "Do you want to remove LINUX Object")

IF co = 6 Then

	server = InputBox("DB Server","Enter DB Server ", "")
	qdb = InputBox("Netiq DB Name","Enter Netiq DB name","QDB")
	user = InputBox("DB Username","Enter DB Username","sa")
	password = InputBox("DB password", "Enter " & user &" Password", "" )

	Dim objShell
	Set objShell = CreateObject("WScript.Shell")
	AMInstallPath = objShell.RegRead ("HKEY_LOCAL_MACHINE\SOFTWARE\NetIQ\InstallPath")


	objShell.Run "%comspec% /k """& AMInstallPath &"\AppManager\bin\typeutil.exe"" delete "& server & ":" & qdb & ":" & user & ":" & password & " LINUX "
End If