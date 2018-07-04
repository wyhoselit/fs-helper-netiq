sysServers = Split(nPRM_sysServer ,",")
total = Ubound(sysServers)+1

wscript.echo  nPRM_sysServer & "=" & Ubound(sysServers) & "total :" & total



nPRM_sysServer = ""
sysServers = Split(nPRM_sysServer ,",")
total = Ubound(sysServers)+1

wscript.echo  nPRM_sysServer & "=" & Ubound(sysServers) & "total :" & total



nPRM_sysServer = "sysserver"
sysServers = Split(nPRM_sysServer ,",")
total = Ubound(sysServers)+1

wscript.echo  nPRM_sysServer & "=" & Ubound(sysServers) & "total :" & total

nPRM_sysServer = "sysserver,server2"
sysServers = Split(nPRM_sysServer ,",")
wscript.echo  nPRM_sysServer & "=" & Ubound(sysServers) & "total :" & total

Wscript.quit


wscript.echo  0.5 & "=" & CLng(0.5)
wscript.echo  0.51 & "=" & CLng(0.51)
wscript.echo  0.6 & "="& CLng(0.6)
wscript.echo  0.7 & "="& CLng(0.7)
wscript.echo  0.8 & "="& CLng(0.8)
wscript.echo  0.9 & "="& CLng(0.9)
wscript.echo  0.89 & "="& CLng(0.89)

		StartTime = Timer()
		Delay 1
		
		EndTime = Timer()
		thisexecution = EndTime - Int(StartTime)
		thisexec_ms = Int(thisexecution *1000)
		
		wscript.echo thisexec_ms  & " ms"
		wscript.echo thisexecution  & "s"
		wscript.echo StartTime & " int: " & Int(StartTime)
		wscript.echo EndTime

Wscript.quit

For ascii = 65 To 90
  For i = 1 To 5

	CurrentDate =  Right("00" & Month(Now()),2) &"/"& Right("00" & Day(Now()),2) &"/"& Year(Now())
	CurrentTime = CurrentDate & " "& Right("00" & Hour(Now()), 2) &":"& Right("00" &Minute(Now()),2) &":"& Right("00" & Second(Now()),2) 
	
	msg = "["& CurrentTime & "] Logding CreateEvent Testaaa"& Chr(ascii) & "_test00"& i

	 Wscript.echo msg
  Next
Next



Wscript.quit

Wscript.echo WScript.Version
OpenTextFileTest
trace test
trace test2

Sub OpenTextFileTest
    Const ForReading = 1, ForWriting = 2, ForAppending = 8
	Const TristateUseDefault = -2, TristateTrue = -1, TristateFalse = 0

    Dim fs, f
    Set fs = CreateObject("Scripting.FileSystemObject")
    Set f = fs.OpenTextFile("c:\temp\testfile.txt", ForAppending,True, TristateFalse)
    f.Write "Hello world!"
    f.Close
End Sub


Function trace(msg)
	Const ForReading = 1, ForWriting = 2, ForAppending = 8
Const TristateUseDefault = -2, TristateTrue = -1, TristateFalse = 0

	
		Set objFSO=CreateObject("Scripting.FileSystemObject")
		logFilename = "C:\Temp\vbstest" _
						& "_" & Year(Now()) & Right("00" & Month(Now()),2) & Right("00" & Day(Now()),2) _
						& ".log"
		    Set objFile = objFSO.OpenTextFile(logFilename, ForAppending,True,TristateTrue)
			objFile.WriteLine( msg) 
			objFile.Close 
		

End Function

PrintFormat("protocol://server:port")
PrintFormat("protocol://server")

Delay 10 
Sub Delay( seconds )
	Dim wshShell, strCmd
	Set wshShell = CreateObject( "WScript.Shell" )
	strCmd = wshShell.ExpandEnvironmentStrings( "%COMSPEC% /C (TIMEOUT.EXE /T " & seconds & " /NOBREAK)" )
	wshShell.Run strCmd, 0, 1
	Set wshShell = Nothing
End Sub


PrintFormat("server:port")
PrintFormat("server")

Function PrintFormat (format)
Wscript.Echo  format
serverArray = Split(format, ":")
serverArrayBound = UBound(serverArray)
Wscript.echo serverArrayBound
	Select Case serverArrayBound

		Case 0
			
			Wscript.Echo "server: "& serverArray(0)
		Case 1
			If(InStr(format,"//")) Then
				Wscript.Echo "protocol: "& serverArray(0)
				Wscript.Echo "server: "&  Replace(serverArray(1), "//","")
			Else
				Wscript.Echo "server: "& serverArray(0)
				Wscript.Echo "port: "& serverArray(1)
			End If
			
		Case 2
			Wscript.Echo "protocol: "& serverArray(0)
			Wscript.Echo "server: "& Replace(serverArray(1), "//","")
			Wscript.Echo "port: "& serverArray(2)
	End Select
	Wscript.Echo  "==========================="
End Function


Wscript.Echo Year(Now())

Wscript.Echo Right("00" & Month(Now()),2)
Wscript.Echo Day(Now())
CurrentDate = Year(Now()) &"-"& Right("00" & Month(Now()),2) &"-"& Right("00" & Day(Now()),2)
Wscript.Echo "CurrentDate: " & CurrentDate
Wscript.Echo Hour(Now())
Wscript.Echo Minute(Now())
Wscript.Echo Second(Now())
CurrentTime = CurrentDate & " "& Right("00" & Hour(Now()), 2) &":"& Right("00" &Minute(Now()),2) &":"& Right("00" & Second(Now()),2) 
Wscript.Echo "CurrentTime: " & CurrentTime

'PRM_LogFolder
'nPRM_sysServer

Dim MyIndex
Dim MyArray (3)
MyArray(0) = "Sunday"
MyArray(1) = "Monday"
MyArray(2) = "Tuesday"
Wscript.Echo Join(MyArray)
MyIndex = Filter(MyArray, "Mon") ' MyIndex(0) contains "Monday".
Wscript.Echo Join(MyIndex)
Wscript.Echo  "Test" & Ubound(MyIndex)

Wscript.Echo  "Test" & Ubound(Filter(MyArray, "NNN"))


'PRM_ReturnCode

'PRM_MatchCodeSeverity
'PRM_NotMatchCodeSeverity
'PRM_NotMatchDataValue
