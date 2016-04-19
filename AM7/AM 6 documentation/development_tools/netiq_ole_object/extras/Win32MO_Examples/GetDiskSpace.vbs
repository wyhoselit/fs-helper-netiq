'++
' Template VBS Script for AppManager usage
' --

Dim NQWINEXT
Set NQWINEXT = WScript.CreateObject("NetIQAgent.NQWINExt")

Sub WO (ByVal strMSG)

	WScript.Echo strMSG

End Sub

Function FindArgument(ByVal strArg)

Dim strReturn
Dim objArgs
Dim I
Dim strVal
Dim lngPos
Dim strTemp

	strReturn = ""
	Set objArgs = WScript.Arguments

	For I = 0 To objArgs.Count  - 1
		strVal = objArgs.Item(I)

		If (Left(strVal, 1) = "/") Or (Left(strVal, 1) = "-") Then
			lngPos = InStr(1, strVal, "=")

			If lngPos > 0 Then
				strTemp = Mid(strVal, 2, lngPos - 2)

				If UCase(strTemp) = UCase(strArg) Then
					strReturn = Mid(strVal, lngPos + 1, Len(strVal))
				End If

			End If

		End If

	Next

	FindArgument = strReturn

End Function

Function BuildSQLConnectString(ByVal strServer, ByVal strDB, ByVal strUID, ByVal strPWD, ByVal bTrusted)

Dim strCNX

	strCNX = "Driver={SQL Server};Server=" & strServer & ";Database=" & strDB & ";UID=" & strUID & ";PWD=" & strPWD
	If bTrusted Then strCNX = strCNX & ";Trusted_connection=yes"
	BuildSQLConnectString = strCNX

End Function

Function ConnectDB(ByRef objCNX, ByVal strCNX, ByVal lngCNX, ByVal lngCMD, ByRef strERRMSG)

	ConnectDB = False
	On Error Resume Next
	Set objCNX = WScript.CreateObject("ADODB.Connection")

	If Err.Number <> 0 Then
		strERRMSG = Err.Description
	Else
		objCNX.ConnectionString = strCNX
		objCNX.ConnectionTimeout = lngCNX
		objCNX.CommandTimeout = lngCMD
		objCNX.Open

		If Err.Number <> 0 Then
			strERRMSG = Err.Description
		Else
			ConnectDB = True
		End If

	End If

	On Error Goto 0

End Function

Function ConnectAM(ByRef objCNX, ByVal strServer, ByVal strDB, ByVal strUID, ByVal strPWD, ByVal bTrusted, ByRef strERRMSG)

	ConnectAM = False
	On Error Resume Next
	Set objCNX = WScript.CreateObject("NetIQOLE.AppManager")

	If Err.Number <> 0 Then
		strERRMSG = Err.Description
	Else
		objCNX.NTAuthentication = bTrusted
		
		If Err.Number <> 0 Then
			strERRMSG = Err.Description
		Else
			objCNX.Logon strServer, strDB, strUID, strPWD
	
			If Not objCNX.Error Then
				ConnectAM = True
			Else
				strERRMSG = "Error returned from NetIQOLE Logon: " & CStr(objCNX.LastError)
			End If

		End If

	End If

	On Error Goto 0

End Function

Function GetHostName()

Dim WShell

	On Error Resume Next
	Set WShell = WScript.CreateObject("WScript.Shell")
	
	If Err.Number = 0 Then
		 GetHostName = WShell.ExpandEnvironmentStrings("%COMPUTERNAME%")
	End If

	On Error Goto 0

End Function

Sub MainProcess()

Dim lngReturn
Dim strPath
Dim dblSectorsPerCluster
Dim dblBytePerSector
Dim dblFreeClusters
Dim dblTotalClusters
Dim dblFreeSpace
Dim dblTotalSpace
Dim dblFreeMB
Dim dblTotalMB
Dim dblMB

	dblMB = 1024.0 * 1024.0
	strPath = strDisk
	lngReturn = NQWINEXT.GetDiskFreeSpace(strPath, dblSectorsPerCluster, dblBytePerSector, dblFreeClusters, dblTotalClusters)
	
	dblFreeSpace = (dblSectorsPerCluster * dblBytePerSector) * dblFreeClusters
	dblFreeMB = dblFreeSpace / dblMB

	dblTotalSpace = (dblSectorsPerCluster * dblBytePerSector) * dblTotalClusters
	dblTotalMB = dblTotalSpace / dblMB

	wo "Drive " & vbTab & strPath & " according to GetDiskFreeSpace"
	wo "Free space " & vbTab & dblFreeMB & "Mb" & vbTab & "(" & dblFreeSpace & " bytes)"
	wo "Total space " & vbTab & dblTotalMB & "Mb" & vbTab & "(" & dblTotalSpace & " bytes)"

Dim dblFreeBytesToCaller
Dim dblTotalBytes
Dim dblTotalFreeBytes
Dim dblFreeToCallerMB

	lngReturn = NQWINEXT.GetDiskFreeSpaceEx(strPath, dblFreeBytesToCaller, dblTotalBytes, dblTotalFreeBytes)

	dblFreeToCallerMB = dblFreeBytesToCaller / dblMB
	dblTotalMB = dblTotalBytes / dblMB
	dblFreeMB = dblTotalFreeBytes / dblMB
	
	wo ""

	wo "Drive " & strPath & " according to GetDiskFreeSpaceEx"
	wo "Free space " & vbTab & dblFreeMB & "Mb" & vbTab & "(" & dblTotalFreeBytes & " bytes)"
	wo "Total space " & vbTab & dblTotalMB & "Mb" & vbTab & "(" & dblTotalBytes & " bytes)"
	wo "Free to caller " & vbTab & dblFreeToCallerMB & "Mb" & vbTab & "(" & dblFreeBytesToCaller & " bytes)"
	
End Sub


' ++
' Sub Main
' --

Dim strServer
Dim strQDB
Dim strUID
Dim strPWD
Dim bTrusted
Dim strDisk

	strServer = FindArgument("SERVER")
	strQDB = FindArgument("QDB")
	strUID = FindArgument("UID")
	strPWD = FindArgument("PWD")
	bTrusted = FindArgument("TRUSTED") <> "0"
	strDisk = FindArgument("DISK")

	If strDisk = "" Then strDisk = "C:"
	If strServer = "" Then strServer = GetHostName()
	If strQDB = "" Then strQDB = "QDB"
	If strUID = "" Then strUID = "sa"

	MainProcess