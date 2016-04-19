'++
' Template VBS Script for AppManager usage
' --

Sub WO (ByVal strMSG)

	WScript.Echo strMSG

End Sub

Function PadString(strString, lngLen)

	If Len(strString) > lngLen Then
		PadString = strString
	Else
		PadString = strString + String(lngLen - Len(strString), " ")
	End If

End Function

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
		objCNX.NTAuthentication = bTrusted		' It's a V4 thing!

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

DIm objAM
Dim objJob
Dim objProp
Dim objParam
Dim  I
Dim strError
Dim strParam
Dim strMsg
Dim varDefault
	
	If ConnectAM(objAM, strServer, strQDB, strUID, strPWD, bTrusted, strError) Then	
		wo "Connected to AppManager, getting properties for Job " & strJobID
		Set objJob = objAM.Jobs
		objJob.Search objJob.Fields.IndexFromName("JobID"), strJobID
	
		If Not objJOb.Error Then
			Set objProp = objJob.Parse
			Set objParam = objProp.Parameters
			wo "The parameters are:"
			wo ""
			wo "KS Name: " & objJob.GetField(objJob.Fields.IndexFromName("KPName"))
			wo "Server: " & objJob.GetField(objJob.Fields.IndexFromName("MachineName"))
			wo ""
			wo PadString("PARAMETER NAME", 20) & PadString("GUI MESSAGE", 35) & " DEFAULT SETTING"
			wo ""

			For I = 0 To objParam.Count - 1
				strParam = objParam.Name(I)
				strMsg = objParam.Message(I)
				varDefault = objParam.Value(I)

				wo PadString(strParam, 20) & PadString(strMsg, 35) & " " & varDefault
			Next

		Else
			wo "Cannot get the parameter list, make sure the Job " & strJobID & " exists"
		End If

		objAM.Logoff
	Else
		wo "Unable to connect to " & strQDB & " on server " & strServer & " as " & strUID & ", the error was"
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
Dim strJobID

	strServer = FindArgument("SERVER")
	strQDB = FindArgument("QDB")
	strUID = FindArgument("UID")
	strPWD = FindArgument("PWD")
	bTrusted = FindArgument("TRUSTED") <> "0"
	strJobID = FindArgument("JOBID")

	If strServer = "" Then strServer = GetHostName()
	If strQDB = "" Then strQDB = "QDB"
	If strUID = "" Then strUID = "sa"
	If strJobID = "" Then 
		wo "You must specify a job id"
	Else
		MainProcess
	End If