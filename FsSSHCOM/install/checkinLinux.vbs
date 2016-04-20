dim co
co  = msgBox("Create LINUX Object?",4, "Create LINUX Object")
dim ksci
ksci  = msgBox("Checkin AGENLESS KS?",4, "Checkin AGENLESS KS")

If co = 6 or ksci=6 Then

    server = InputBox("DB Server","Enter DB Server ", "")
    qdb = InputBox("Netiq DB Name","Enter Netiq DB name","QDB")
    user = InputBox("DB Username","Enter DB Username","sa")
    password = InputBox("DB password", "Enter " & user &" Password", "" )


    Dim objShell
    Set objShell = CreateObject("WScript.Shell")

    AMInstallPath = objShell.RegRead ("HKEY_LOCAL_MACHINE\SOFTWARE\NetIQ\InstallPath")
    
    ' C:\Program files\NetIQ
    typeutil = """"& AMInstallPath &"\AppManager\bin\typeutil.exe"""
    kscheckin = """"& AMInstallPath &"\AppManager\bin\kscheckin.exe"""

    IF co = 6 Then

    objShell.Run "%comspec% /c "& typeutil &" checkin "& server & ":" & qdb & ":" & user & ":" & password & " LINUX-obj.xml "

    objShell.Run "%comspec% /k "& typeutil &" display "& server & ":" & qdb & ":" & user & ":" & password & " LINUX "

    End If


    If ksci = 6 Then
        objshell.Run "%comspec% /c "& kscheckin &" -e "& server & ":" & qdb & ":" & user & ":" & password & "  -k C:\Progra~1\Common~1\FSSSH\scripts\ks\ALESSLINUX_*"
    End If


End If
