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
Dim objKS
Dim objProp
Dim objParam
Dim lngIndex
Dim strError
Dim strParam
Dim strMsg
Dim varDefault
Dim lngJobID
Dim strSplit
Dim I
	
	If bTrusted Then
		WO "Connecting to database " & strQDB & " on " & strServer & " with trusted connection"
	Else
		WO "Connecting to database " & strQDB & " on " & strServer & " as " & strUID

	End If

	If ConnectAM(objAM, strServer, strQDB, strUID, strPWD, bTrusted, strError) Then	
		wo "Connected to AppManager, getting properties for " & strKS
		Set objKS = objAM.KS
		objKS.Search objKS.Fields.IndexFromName("Name"), strKS
	
		If Not objKS.Error Then
			objKS.CommitKS
			strSPlit = Split(strTarget, ",")

			For I = LBound(strSplit) To UBound(strSPlit)			
				objKS.AddMachName (strSplit(I))
			Next

			set objProp = objKS.ParseMultiMachs()
			lngJobID = objKS.CreateNewJob()

			If lngJobID > 0 Then
				wo "Parent Job ID is " & lngJobID
			Else
				wo "Failed to create job"
			End If
		

		Else
			wo "Cannot get the parameter list, make sure the KS " & strKS & " exists in the QDB"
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
Dim strKS
Dim strParamToSet
Dim varSetting
Dim strTarget

	strServer = FindArgument("SERVER")
	strQDB = FindArgument("QDB")
	strUID = FindArgument("UID")
	strPWD = FindArgument("PWD")
	bTrusted = FindArgument("TRUSTED") <> "0"
	strKS = FindArgument("KS")
	strTarget = FindArgument("TARGET")
	strParamToSet = FindArgument("PARAM")
	varSetting = FindArgument("SETTING")

	If strServer = "" Then strServer = GetHostName()
	If strQDB = "" Then strQDB = "QDB"
	If strUID = "" Then strUID = "sa"
	If strKS = "" Then strKS = "NT_CpuLoaded"
	If strTarget = "" Then strTarget = strServer
	
	'If strParamToSet = "" OR varSetting = "" Then
	'	wo "You must specify the PARAM and SETTING"
	'Else
		MainProcess
	'End If