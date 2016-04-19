'++
' Template VBS Script for AppManager usage
' --

Const adVarChar = 200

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

Sub AddToArray(ByVal strText, objArray)

Dim I
Dim bFound

	If objArray.RecordCount = 0 Then
		objArray.AddNew
		objArray(0) = strText
	Else
		bFound = False

		For I = 0 To objArray.RecordCount - 1

			If objArray(0) = strText Then
				bFound = True
				Exit For
			End If
	
		Next

		If Not bFound Then
			objArray.AddNew
			objArray(0) = strText
		End If

	End If			

End Sub

Sub MainProcess()

Dim objDB
Dim strCNX
Dim strSQL
Dim objRS
Dim strError
Dim objSorted

	strCNX = BuildSQLConnectString(strServer, strQDB, strUID, strPWD, bTrusted)

	If ConnectDB(objDB, strCNX, 5, 30, strError) Then
		strSQL = "Create Table #t (VirtualKSID Int,Status Int,CreateTime Int,Name Varchar(50),IconID Int,VersionID Int,ModificationTime Int,Comment Varchar(255));"
		strSQL = strSQL & vbCrLf & "Insert Into #t Exec dbo.FetchAllVirtualKS 0;"
		strSQL = strSQL & vbCrLf & "Select Name From #t Order By Name"
		'objDB.Open
		Set objRS = objDB.Execute("Exec dbo.FetchAllVirtualKS 0")
		objRS.MoveFirst

		Set objSorted = WScript.CreateObject("ADODB.Recordset")
		objSorted.Fields.Append "Name", adVarChar, 255
		objSorted.Open
	
		Do Until objRS.EOF
			AddToArray Left(objRS("Name"), Instr(objRS("Name"), "_") -1), objSorted
			objRS.MoveNext
		Loop

		objSorted.Sort = "Name Asc"
		objSorted.MoveFirst

		Do Until objSorted.EOF
			Wo objSorted("Name")
			objSorted.MoveNext
		Loop

		wo objSorted.RecordCount
		wo objRS.RecordCount
		objDB.Close
	Else
		WO strError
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