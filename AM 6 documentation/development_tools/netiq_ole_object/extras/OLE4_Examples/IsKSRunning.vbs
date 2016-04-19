'++
' Template VBS Script for AppManager usage
' --

Const adVarChar = 200
Const JOBFILTER_OPEN = 1
Const JOBFILTER_CLOSED = 2
Const JOBFILTER_ALL = 3
Const JOBFILTER_OPEN_PARENTS = 4
Const JOBFILTER_CLOSED_PARENTS = 5
Const JOBFILTER_ALL_PARENTS = 6
Const JOBFILTER_OPEN_CHILDREN = 7
Const JOBFILTER_CLOSED_CHILDREN = 8
Const JOBFILTER_ALL_CHILDREN = 9
Const JOBFILTER_BYMACHINE = 10
Const JOBFILTER_JOBID = 11
Const JOBFILTER_RUNNING = 12
Const JOBFILTER_STOPPED = 13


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
'	On Error Resume Next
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

Dim objAM
Dim objJob
Dim strError
Dim bFound

	If bTrusted Then
		WO "Connecting to " & strQDB & " on " & strServer & "..."
	Else
		WO "Connecting to " & strQDB & " on " & strServer & " as " & strUID & "..."
	End If

	If ConnectAM(objAM, strServer, strQDB, strUID, strPWD, bTrusted, strError) Then
		WO "Checking to see if " & strKS & " is running on " & strTarget & "..."
		Set objJob = objAM.Jobs
		objJob.SetFilter JOBFILTER_BYMACHINE, strTarget, ""

		If Not objJob.Error Then
			objJob.MoveFirst
			objJob.Search objJob.Fields.IndexFromName("KPName"), strKS
			bFound = Not objJob.Error

			If bFound Then
				WO strKS & " is running on " & strTarget
			Else
				WO strKS & " is not running on " & strTarget
			End If

		Else
			WO "Error on job filter"
		End If

		objAM.Logoff
	Else
		Wo "Error connecting"
		wo vbTab & strError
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
	strKS = FindArgument("KS")
	strTarget = FindArgument("TARGET")
	

	If strServer = "" Then strServer = GetHostName()
	If strQDB = "" Then strQDB = "QDB"
	If strUID = "" Then strUID = "sa"

	MainProcess