'++
' Template VBS Script for AppManager usage
' --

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

Sub ModifyJOb(ByRef objAM)

Dim objJobs
Dim objProp
Dim objParam
Dim lngIndex

	Set objJobs = objAM.Jobs
	objJobs.Search objJobs.Fields.IndexFromName("JobID"), lngJobID

	If objJobs.Error Then
		Wo "Could not locate Job ID " & lngJobID & ", verify it exists"
	Else
		Set objProp = objJobs.Parse()
		Set objParam = objProp.Parameters
		lngIndex = objParam.SearchByName(strParam)

		If objParam.Error Then
			Wo "Unable to locate parameter " & strParam
		Else
			objParam.Value(lngIndex) = varVal
			objJobs.SetInfo
	
			If objParam.Error Then
				WO "Error updating job parameter " & objJobs.LastError
			Else
				WO "Job updated successfully"
			End If

		End If

	End If

	Set objParam = Nothing
	Set objProp = Nothing
	Set objJobs = Nothing

End Sub

Sub MainProcess()

Dim objAM
Dim strError

	If ConnectAM(objAM, strServer, strQDB, strUID, strPWD, bTrusted, strError) Then
		ModifyJob objAM
		objAM.Logoff
	Else
		Wo "Failed"
	End If



End Sub


' ++
' Sub Main
' --

Dim strServer
Dim strQDB
Dim strUID
Dim strPWD
Dim lngJobID
Dim strParam
Dim varVal
Dim bTrusted

	strServer = FindArgument("SERVER")
	strQDB = FindArgument("QDB")
	strUID = FindArgument("UID")
	strPWD = FindArgument("PWD")
	bTrusted = FindArgument("TRUSTED") <> "0"
	lngJobID = FindArgument("JOBID")
	strParam = FindArgument("PARAM")
	varVal = FindArgument("SETTING")

	If strServer = "" Then strServer = GetHostName()
	If strQDB = "" Then strQDB = "QDB"
	If strUID = "" Then strUID = "sa"

	If lngJobID = "" Or strParam = "" Or varVal = "" Then
		WO "You must specify the JobID (JOBID=), Parameter (PARAM=) and new setting (SETTING=)"
	Else
		MainProcess
	End If