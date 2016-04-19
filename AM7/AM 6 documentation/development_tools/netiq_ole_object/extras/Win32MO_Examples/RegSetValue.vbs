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

Const HKEY_CLASSES_ROOT = &H80000000
Const HKEY_CURRENT_USER = &H80000001
Const HKEY_LOCAL_MACHINE = &H80000002
Const HKEY_USERS = &H80000003

Const REG_SZ = 1
Const REG_BINARY = 3
Const REG_DWORD = 4

Dim strServer
Dim strKey
Dim strValueName
Dim strReturn
Dim strNew
Dim lngSize
Dim lngReturn
Dim lngValue
dim lngNewValue

	strServer = "RINCEWIND"
	strKey = "SOFTWARE\NetIQ\AppManager\4.0"
	strValue = "InstallPath"
	lngSize = 256
	strReturn = Space(lngSize)
	lngReturn = NQWINEXT.nqRegQueryValue(strServer, HKEY_LOCAL_MACHINE, strKey, strValue, REG_SZ, strReturn, lngSize)

	strReturn = Left(strReturn, InStr(strReturn, Chr(0)) - 1)
	wo "It was: " & strReturn
	strNew = strReturn & "..."
	lngReturn = NQWINEXT.nqRegSetValue(strServer, HKEY_LOCAL_MACHINE, strKey, strValue, REG_SZ, strNew, Len(strReturn) * 2)

	If lngReturn = 0 Then 
		wo "Now it is " & strNew
		lngReturn = NQWINEXT.nqRegSetValue(strServer, HKEY_LOCAL_MACHINE, strKey, strValue, REG_SZ, strReturn, Len(strReturn) * 2)

		If lngReturn = 0 Then
			wo "Now it's back to " & strReturn
		Else
			wo "!!!Failed to reset... oops!"
		End If
	
	Else
		wo "Failed to set a new value"
	End If

	strKey = "SOFTWARE\NetIQ\AppManager\4.0\NetIQMC"
	strValue = "Port"
	lngSize = 0
	lngReturn = NQWINEXT.nqRegQueryValue(strServer, HKEY_LOCAL_MACHINE, strKey, strValue, REG_DWORD, lngValue, lngSize)

	wo "It was " & lngValue
	lngNewValue = lngValue -1
	lngReturn = NQWINEXT.nqRegSetValue(strServer, HKEY_LOCAL_MACHINE, strKey, strValue, REG_DWORD, lngNewValue, lngSize)

	If lngReturn = 0 Then
		wo "Now it's " & lngNewValue
		lngReturn = NQWINEXT.nqRegSetValue(strServer, HKEY_LOCAL_MACHINE, strKey, strValue, REG_DWORD, lngValue, lngSize)

		If lngReturn = 0 Then
			wo "Now it's back to " & lngValue
		Else
			wo "!!!Failed to reset... oops!"
		End If

	Else
		wo "Failed to set a new value"
	End If

End Sub


' ++
' Sub Main
' --

Dim strServer
Dim strQDB
Dim strUID
Dim strPWD
Dim bTrusted

	strServer = FindArgument("SERVER")
	strQDB = FindArgument("QDB")
	strUID = FindArgument("UID")
	strPWD = FindArgument("PWD")
	bTrusted = FindArgument("TRUSTED") <> "0"

	If strServer = "" Then strServer = GetHostName()
	If strQDB = "" Then strQDB = "QDB"
	If strUID = "" Then strUID = "sa"

	MainProcess