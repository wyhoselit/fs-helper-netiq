<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Discovery</Type>
  <Name>Discovery_AppManager</Name>
  <Desc>Discover AppManager</Desc>
  <Version>
    <AppManID>6.0</AppManID>
    <KSVerID>1.0</KSVerID>
  </Version>
  <NeedPWD>0</NeedPWD>
  <AdminOnly>0</AdminOnly>
  <UnixOnly>0</UnixOnly>
  <DataSrcID>0</DataSrcID>
  <Platform>-1</Platform>
  <OptionExplicit>1</OptionExplicit>
</KSID>

<ObjType fullpath="0" dropfolderlist="0" styleversion="3">
  <Type name="NT_MachineFolder"></Type>
</ObjType>

<Schedule>
  <Default type="runonce" runmode="sched"></Default>
  <Allowed>
    <RunOnce>1</RunOnce>
    <IntervalIter>1</IntervalIter>
    <Daily>1</Daily>
    <Weekly>1</Weekly>
    <Monthly>1</Monthly>
  </Allowed>
</Schedule>

<DataSrc></DataSrc>

<Parameter>
  <Desc>Configure the event options for this script</Desc>
  <Param name="FDR_EventNotification">
    <Desc>Event Notification</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_EventDiscoverySuccessful">
    <Desc>Event for successful discovery?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
    <Parent>FDR_EventNotification</Parent>
  </Param>
  <Param name="PRM_SeverityDiscoverySuccessful">
    <Desc>Severity - Discovery succcessful</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>25</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <Parent>PRM_EventDiscoverySuccessful</Parent>
  </Param>
  <Param name="PRM_EventDiscoveryFail">
    <Desc>Event for discovery failure?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
    <Parent>FDR_EventNotification</Parent>
  </Param>
  <Param name="PRM_SeverityDiscoveryFail">
    <Desc>Severity - Discovery failure</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>5</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <Parent>PRM_EventDiscoveryFail</Parent>
  </Param>
  <Param name="PRM_SeverityFail">
    <Desc>Severity - Job failure</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>35</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <Parent>FDR_EventNotification</Parent>
  </Param>
  <Param name="FDR_DiscoveryOptions">
    <Desc>Event Notification</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_DiscoverX">
    <Desc>Discover X?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
    <Parent>FDR_DiscoveryOptions</Parent>
  </Param>
  <Param name="AKPID">
    <Desc>Action</Desc>
    <Value>AKP_NULL</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
</Parameter>

<ActionDef></ActionDef>

<ScriptDef>
  <Script language="VBScript">
<![CDATA[
Const HKEY_CLASSES_ROOT			= &H80000000
Const HKEY_CURRENT_USER			= &H80000001
Const HKEY_LOCAL_MACHINE		= &H80000002
Const HKEY_USERS				= &H80000003
Const KEY_ALL_ACCESS			= &H3f
Const REG_SZ					= 1
Const REG_BINARY				= 3
Const REG_DWORD					= 4
Const REGKEY_AMPATH				= "SOFTWARE\NetIQ\AppManager\4.0"
Const REGKEY_INSTALL			= "InstallPath"
Const REGKEY_MC					= "SOFTWARE\NetIQ\AppManager\4.0\NetIQMC"
Const REGKEY_MCPORT				= "Port"
Const REGKEY_MC_SECURITY		= "SOFTWARE\NetIQ\AppManager\4.0\NetIQMC\Security"
Const REGKEY_ALLOWMS			= "AllowMS"
Const REGKEY_ALLOWDOS			= "AllowDosCmd"
Const REGKEY_ALLOWREBOOT		= "AllowReboot"
Const REGKEY_MS					= "SOFTWARE\NetIQ\AppManager\4.0\NetIQMS"
Const REGKEY_MSWIN_PORT			= "Port"
Const REGKEY_MSUNIX_PORT		= "Unix Port"
Const REGKEY_QDB				= "Software\NetIQ\AppManager\4.0\QDB"
Const SERVICE_LIST				= "NetIQmc|NetIQ Client Resource Monitor,NetIQccm|NetIQ Client Communication Manager,NetIQms|NetIQ Management Server"
Const KS_TYPE					= "Discovery"
Const KS_NAME					= "Discovery_AppManager"


Dim strServer
Dim objNT
Dim bInit
Dim strInstallPath


Function IIf(Byval bEval, Byval varTrue, Byval varFalse)
	If bEval Then
		IIf = varTrue
	Else
		IIf = varFalse
	End If
End Function


Sub DoEvent(Byval lngSev, Byval strShort, Byval varAction, Byval strRes, Byval strLong)
	NQEXT.CreateEvent lngSev, KS_TYPE & ": " & strShort, varAction, strRes, 0.0, _
		strLong, "", 0, 0, 0
End Sub


' Read the suplied registry key using AppManager NQWinExt (implicit COM object)
Function RegReadString(Byval strKey, Byval strValue)
	Dim lngRet
	Dim strRet
	Dim lngSize

	On Error Resume Next
	lngSize = 256
	strRet = Space(lngSize)
	lngRet = NQWinExt.nqRegQueryValue(strServer, HKEY_LOCAL_MACHINE, strKey, _
		strValue, REG_SZ, strRet, lngSize)

	RegReadString = Left(strRet, instr(strRet, Chr(0)) -1)
	On Error Goto 0
End Function


' Read a DWord value - same as RegReadString essentially
Function RegReadDWord(Byval strKey, Byval strValue)
	Dim lngRet
	Dim lngValue
	Dim lngSize

	On Error Resume Next
	lngSize = 256
	lngRet = NQWinExt.nqRegQueryValue(strServer, HKEY_LOCAL_MACHINE, strKey, _
		strValue, REG_DWORD, lngValue, lngSize)

	RegReadDWord = lngValue
	On Error goto 0
End Function


Function DoTab(Byval lngNum)
	DoTab = String(lngNum, vbTab)
End Function


' Build the xml header for discovery. This contains the object type definition
Function BuildDiscoveryHeader()
	Dim strTemp

	strTemp = DoTab(1) & "<OBJTYPE COMPONENT_NAME='AppManager'>" & vbCrlf & _
		DoTab(2) & "<AMT_SERVER OBJ_TYPE_NAME='AMT_Server' ICONID='233' HEADER1='Server Name' HEADER2='Install Path'/>" & vbCrlf & _
		DoTab(2) & "<AMT_SERVICEF OBJ_TYPE_NAME='AMT_ServiceF' ICONID='56'/>" & vbCrlf & _
		DoTab(3) & "<AMT_SERVICE OBJ_TYPE_NAME='AMT_Service' ICONID='56' HEADER1='Service' HEADER2='Image Path' HEADER3='Service Account'/>"
	strTemp = strTemp & vbCrlf & _
		DoTab(2) & "<AMT_SECURITYF OBJ_TYPE_NAME='AMT_SecurityF' ICONID='114'/>" & vbCrlf & _
		DoTab(3) & "<AMT_SECURITYSETTING OBJ_TYPE_NAME='AMT_SecuritySetting' ICONID='215' HEADER1='Registry Key' HEADER2='Setting'/>" & vbCrlf & _
		DoTab(2) & "<AMT_REPOSITORYF OBJ_TYPE_NAME='AMT_RepositoryF' IconID='31' HEADER1='Location'/>" & vbCrlf & _
		DoTab(3) & "<AMT_REPOSITORYCOMMF OBJ_TYPE_NAME='AMT_RepositoryCommF' ICONID='168'/>" & vbCrlf & _
		DoTab(4) & "<AMT_REPOSITORYCOMM OBJ_TYPE_NAME='AMT_RepositoryComm' ICONID='168' HEADER1='Site' HEADER2='MS Host' HEADER3='MS IP' HEADER4='Use IP'/>"
	strTemp = strTemp & vbCrlf & _
		DoTab(2) & "<AMT_APPF OBJ_TYPE_NAME='AMT_AppF' ICONID='227'/>" & vbCrlf & _
		DoTab(3) & "<AMT_APP OBJ_TYPE_NAME='AMT_App' ICONID='208' HEADER1='MO DLL' HEADER2='MO Version'/>" & vbCrlf & _
		DoTab(2) & "<AMT_PORTF OBJ_TYPE_NAME='AMT_PortF' ICONID='25'/>" & vbCrlf & _
		DoTab(3) & "<AMT_PORT OBJ_TYPE_NAME='AMT_Port' ICONID='83' HEADER1='Description' HEADER2='Value'/>"
	strTemp = strTemp & vbCrlf & _
		DoTab(2) & "<AMT_ROLEF OBJ_TYPE_NAME='AMT_RoleF' ICONID='227'/>" & vbCrlf & _
		DoTab(3) & "<AMT_ROLEMS OBJ_TYPE_NAME='AMT_MS' ICONID='123' HEADER1='Windows Port' HEADER2='UNIX Port'/>" & vbCrlf & _
		DoTab(3) & "<AMT_ROLEMC OBJ_TYPE_NAME='AMT_MC' ICONID='222'/>" & vbCrlf & _
		DoTab(3) & "<AMT_ROLEQDB OBJ_TYPE_NAME='AMT_QDB' ICONID='105' HEADER1 = 'Repository Server' HEADER2='Repository Name'/>" & vbCrlf & _
		DoTab(1) & "</OBJTYPE>" & vbCrlf

	BuildDiscoveryHeader = strTemp
End Function


' Build a row in XML for discovery. Indents for formatting (only really for reading it
' later. Not required for discovery to work). Uses the tag name - ie AMT_Server, then the
' object name - ie "AppManager Server: TULIP". The details are a "&" separated list of
' information matching DETAIL1 to DETAIL8. Final value True/False as to whether to add
' the end tag "/" or not. If not, the end tag is added manually later as a line in it's
' own right... ie </AMT_Server>
Function BuildXMLRow(Byval lngIndent, Byval strTag, Byval strName, Byval strDetails, Byval bEnd)
	Dim strTemp
	Dim strSplit
	Dim strDetail
	Dim I

	strTemp = String(lngIndent, vbTab)
	strTemp = strTemp & "<" & strTag & " INST_NAME='" & strName & "'"
	strSplit = split(strDetails, "&") ' Unlikely to be generic, but should work for AppManager

	If strDetails <> "" Then

		For I = Lbound(strSplit) To Ubound(strSplit)
			strDetail = strSplit(I)
			strTemp = strTemp & " DETAIL" & cstr(I+1) & "='" & strDetail & "'"
		Next

	End If

	If bEnd Then
		strTemp = strTemp & "/>"
	Else
		strTemp = strTemp & ">"
	End If

	BuildXMLRow = strTemp
End Function


' Get information about AppManager - the install path
Function GetAMInfo(byref strData, byref strError)
	Dim strTemp

	GetAMInfo = False
	strInstallPath = RegReadString(REGKEY_AMPATH, REGKEY_INSTALL)

	If strInstallPath = "" Then
		strError = "Unable to read registry key:" & vbCrlf & DoTab(1) & REGKEY_AMPATH & "\" & REGKEY_INSTALL
		Exit Function
	End If

	strTemp = BuildXMLRow(2, "AMT_SERVER", "AppManager Server: " & strServer, strServer & "&" & strInstallPath, False)
	strData = strData & vbCrlf & strTemp
	GetAMInfo = True
End Function


' Information about services
Function GetServiceInfo(byref strData, byref strError)
	Dim strSplit
	Dim strSplit1
	Dim strService
	Dim strDescription
	Dim bOK
	Dim lngValue
	Dim strUser
	Dim strPath
	Dim I
	Dim strTemp

	GetServiceInfo = False

	'Builds <AMT_SERVICEF INST_NAME='Appmanager Services'>
	strTemp = BuildXMLRow(2, "AMT_SERVICEF", "AppManager Services", "", False)
	strSplit = split(SERVICE_LIST, ",")

	For I = Lbound(strSplit) To UBound(strSplit)
		strSplit1 = split(strSplit(I), "|")
		strService = strSplit1(0)
		strDescription = strSplit1(1)
		bOK = objNT.System.ServiceExist(strService)

		If bOK Then
			bOK = objNT.System.ServiceInfo(strService, 2, lngValue, strPath) ' 2 is path to exe

			If Left(strPath, 1) = chr(34) Then
				strPath = Right(strPath, Len(strPath) -1)
			End If

			If Right(strPath, 1) = chr(34) Then
				strPath = Left(strPath, Len(strPath) -1)
			End If

			bOK = objNT.System.ServiceInfo(strService, 4, lngValue, strUser) ' 4 is user running the service

			' Builds <AMT_SERVICE INST_NAME='service' DETAIL1='path' DETAIL2='user' DETAIL3='description'/>
			strTemp = strTemp & vbCrlf & BuildXMLRow(3, "AMT_SERVICE", strDescription, strService & "&" & strPath & "&" & strUser, True)
		End If
	Next

	' Add the end tag to finish the services section
	strData = strData & vbCrlf & strTemp & DoTab(2) & "</AMT_SERVICEF>"
	GetServiceInfo = True
End Function


' Get information about security settings
Function GetSecurityInfo(byref strData, byref strError)
	Dim strTemp
	Dim strRet

	' Builds <AMT_SECURITYF INST_NAME='Security Settings'>
	strTemp = BuildXMLRow(2, "AMT_SECURITYF", "Security Settings", "", False)
	strRet = RegReadString(REGKEY_MC_SECURITY, REGKEY_ALLOWMS)

	' Builds <AMT_SECURITYSETTING INST_NAME='AllowMS' DETAIL1='Valid Management Servers' DETAIL2='server list'/>
	strTemp = strTemp & vbCrlf & BuildXMLRow(3, "AMT_SECURITYSETTING", "Valid Management Servers", REGKEY_ALLOWMS & "&" & strRet, True)
	strRet = RegReadString(REGKEY_MC_SECURITY, REGKEY_ALLOWDOS)

	' Builds <AMT_SECURITYSETTING INST_NAME='AllowDOS' DETAIL1='Allow DOS Commands' DETAIL2='setting'/>
	strTemp = strTemp & vbCrlf & BuildXMLRow(3, "AMT_SECURITYSETTING", "Allow DOS Commands", REGKEY_ALLOWDOS & "&" & strRet, True)
	strRet = RegReadString(REGKEY_MC_SECURITY, REGKEY_ALLOWREBOOT)

	' Builds <AMT_SECURITYSETTING INST_NAME='AllowReboot' DETAIL1='Allow Server Reboot' DETAIL2='setting'/>
	strTemp = strTemp & vbCrlf & BuildXMLRow(3, "AMT_SECURITYSETTING", "Allow Server Reboot", REGKEY_ALLOWREBOOT & "&" & strRet, True)

	' Build end tag for section
	strData = strData & vbCrlf & strTemp & vbCrlf & DoTab(2) & "</AMT_SECURITYF>"
	GetSecurityInfo = True
End Function


' Returns a name for an MO - ie QSQLA4.DLL returns "Microsoft SQL Server
Function GetAppName(Byval strApp)
	Dim strName

	On Error Resume Next
	strName = Left(strApp, Instr(strApp, ".") -1)
	DB "strName: " & strName

	If Isnumeric(right(strName, 1)) Then
		strName = Left(strName, Len(strName) -1)
	End If

	If Err.Number <> 0 Then
		DB "Error: " & Err.description
	End If

	Select Case strName
		Case "QACTIVEDS": GetAppName = "Microsoft Active Directory"
		Case "QACTIVEDSA": GetAppName = "Microsoft Active Directory"
		Case "QANTIGEN": GetAppName = "Sybari Antigen"
		Case "QAPPCENTERA": GetAppName = "Microsoft AppCenter"
		Case "QARCSERVEA": getappname = "BrightStor ArcServe"
		Case "QASYNCA": GetAppName = "NetIQ AppManager Async Module"
		Case "QBESA": GetAppName = "BEA WebLogic"
		Case "QBKUPEXECA": GetAppName = "Veritas Backup Exec"
		Case "QCOMMERCEA": GetAppName = "Microsoft Commerce Server"
		Case "QDELLA": GetAppName = "DELL Hardware Module (OpenManage)"
		Case "QEXCH2KA": GetAppName = "Microsoft Eachange 2000"
		Case "QEXCHA": GetAppName = "Microsoft Exchange"
		Case "QFWALL1A": GetAppName = "Checkpoint Firewall 1"
		Case "QHPNSA": GetAppName = "HP Hardware Module (NetServer)"
		Case "QIISA": GetAppName = "Microsoft Internet Information Server"
		Case "QISAA": GetAppName = "Microsoft ISA Server"
		Case "QMFXPA": GetAppName = "Citrix Metaframe"
		Case "QMFXPA_FR2": GetAppName = "Citrix Metaframe FR2"
		Case "QMSCSA": GetAppName = "Microsoft Cluster Server"
		Case "QMSMQA": GetAppName = "Microsoft Message Queue Server"
		Case "QMTSA": GetAppName = "Microsoft Transaction Server"
		Case "QNETAPPFILERA": GetAppName = "Net App Filer"
		Case "QNETBACKUPA": GetAppName = "Veritas Net Backup"
		Case "QDOTNETA": GetAppName = "Microsoft Windows 2003"
		Case "QDOTNETCSA": GetAppName = "Microsoft Windows 2003 additional support"
		Case "QSNMPA": GetAppName = "NetIQ AppManager SNMP Monitoring"
		Case "QSQLA": GetAppName = "Microsoft SQL Server"
		Case "QWMIA": GetAppName = "Microsoft WMI Services"
		Case "QWTSA": GetAppName = "Microsoft Terminal Services"
		Case Else: GetAppName = ""
	End Select
End Function


' Gets information about installed MOs - Q*.dll
Function GetMOInfo(byref strData, byref strError)
	Dim objFSO
	Dim objFolder
	Dim objFile
	Dim strName
	Dim strExt
	Dim strVersion
	Dim strPath
	Dim strApp

	On Error Resume Next
	GetMOInfo = False
	Set objFSO = CreateObject("Scripting.FileSystemObject")

	If Err.Number <> 0 Then
		strError = "Error in Scripting.FileSystemObject: " & vbCrlf & DoTab(1) & Err.description
		Exit Function
	End If

	strPath = IIf(Right(strInstallPath, 1) = "\", strInstallPath & "bin", strInstallPath & "\bin")
	Set objFolder = objFSO.GetFolder(strPath)

	If Err.Number <> 0 Then
		strError = "Unable to locate path: " & strPath & ", Error:" & vbCrlf & DoTab(1) & Err.description
		Exit Function
	End If

	' Builds <AMT_APPF INST_NAME='Registered Managed Objects'>
	strTemp = BuildXMLRow(2, "AMT_APPF", "Registered Managed Objects", "", False)

	For Each objFile In objFolder.Files
		strName = objFile.Name
		strExt = objFile.Type

		If Left(UCase(strName), 1) = "Q" And UCase(strExt) = "APPLICATION EXTENSION" Then
			strVersion = ""
			NQEXT.MCVersion strName, strVersion
			strApp = GetAppName(Ucase(strName))

			If strApp <> "" Then

				' Builds <AMT_APP INST_NAME='q...dll' DETAIL1='name of MO' DETAIL2='MO Version'/>

				strTemp = strTemp & vbCrlf & BuildXMLRow(3, "AMT_APP", strApp, strName & "&" & strVersion, True)
			End If
		End If
	Next

	' Build end tag for section
	strData = strData & vbCrlf & strTemp & vbCrlf & DoTab(2) & "</AMT_APPF>"
	GetMOInfo = True
End Function


' Get information on any QDB's installed
Function GetQDBName(Byval strKey)
	GetQDBName = RegReadString(strKey, "Database Name")
End Function


Function GetQDBInfo()
	Dim lngRes
	Dim lngHandle
	Dim lngRet
	Dim lngIndex
	Dim lngLen
	Dim lngData
	Dim strValue
	Dim lngWrite
	Dim strKey
	Dim strMsg
	Dim strName
	Dim strTemp
	Dim lngVal

	lngIndex = 0
	lngVal = 255

	lngRet = NQWinExt.RegOpenKeyEx(HKEY_LOCAL_MACHINE, REGKEY_QDB, 0, _
		KEY_ALL_ACCESS, lngHandle)

	If lngRet = 0 Then
		Do
			lngData = 255
			strValue = String(lngVal,0)
			lngret = NQWinExt.RegEnumKeyEx(lngHandle, lngIndex, strValue, lngData, "", "", "", lngWrite)
			strKey = REGKEY_QDB & "\" & strValue & "\QDB"
			strName = ""
			strName = GetQDBName(strKey)
			lngIndex = lngIndex + 1

			If Right(strValue, 1) = "$" Then
				strValue = Left(strValue, Len(strValue) -1)
			End If

			If Instr(strValue, "$") <> 0 Then
				strValue = replace(strValue, "$", "\")
			End If

			If strName <> "" Then
				strTemp = BuildXMLRow(3, "AMT_ROLEQDB", "Repository Server (" & strValue & ")", strValue & "& " & strName, True)
				strMsg = IIf(strMsg = "", strTemp, strMsg & vbCrlf & strTemp)
			End If
		Loop While lngRet = 0

		lngRet = NQWinExt.RegCloseKey(lngHandle)
	End If

	GetQDBInfo = strMsg
End Function


' Gets information about the server role
Function GetRoleInfo(byref strData, byref strError)
	Dim strName
	Dim lngPort
	Dim lngUPort
	Dim strQDB
	Dim strTemp

	'On Error Resume Next
	GetRoleInfo = False

	' Builds <AMT_ROLEF INST_NAME='AppManager Role'>
	strTemp = BuildXMLRow(2, "AMT_ROLEF", "AppManager Role", "", False)

	If objNT.System.ServiceExist("netiqms") Then
		lngPort = RegReadDWord(REGKEY_MS, REGKEY_MSWIN_PORT)
		lngUPort = RegReadDWord(REGKEY_MS, REGKEY_MSUNIX_PORT)

		' Builds <AMT_ROLEMS INST_NAME='Management Server' DETAIL1='Win Port' DETAIL2='Unix port'/>
		strTemp = strTemp & vbCrlf & BuildXMLRow(3, "AMT_ROLEMS", "Management Server", _
			cstr(lngPort) & "&" & IIf(lngUPort <> 0, Cstr(lngUPort), "Not configured"), True)
	End If

	lngPort = RegReadDWord(REGKEY_MC, REGKEY_MCPORT)

	' Builds <AMT_ROLEMC INST_NAME='Agent' DETAIL1='Port'/>
	strTemp = strTemp & vbCrlf & BuildXMLRow(3, "AMT_ROLEMC", "Agent", cstr(lngPort), True)

	strQDB = GetQDBInfo()

	If strQDB <> "" Then
		strTemp = strTemp & vbCrlf & strQDB
	End If

	' Build end tag for section
	strData = strData & vbCrlf & strTemp & vbCrlf & DoTab(2) & "</AMT_ROLEF>"
	GetRoleInfo = True
End Function


Function AppendString(strToAppend, strToString, strDelimiter)
	'If there is nothing to append, simply don't append anything...
	If Len(strToString) > 0 Then
		'Check to see whether a delimiter is appropriate, which depends on whether the strToAppend already has data in it or not...
		If Len(strToAppend) = 0 Then
			AppendString = strToString
		Else
			AppendString = strToAppend & strDelimiter & strToString
		End If
	Else
		AppendString = strToAppend
	End If
End Function


Sub Main
	Dim strPath
	Dim lngPort
	Dim strDiscovery
	Dim strMsg
	Dim strVersion

	strDiscovery = 	"<?xml version='1.0'?>" & vbCrlf & "<APPMANAGER>" & vbCrlf

	If NQEXT.IterationCount() = 1 Or Not bInit Then
		On Error Resume Next
		Set objNT = CreateObject("NetIQAgent.NT")

		If Err.Number <> 0 Then
			DoEvent PRM_SeverityFail, "Unable to use NT MO", "AKP_NULL", "", "Error using NT MO, ensure AppManager is installed. Error:" & vbCrlf & Err.description
			bInit = False
			Exit Sub
		End If

		NQEXT.MCVersion "netiqmc.exe", strVersion
		strServer = NQEXT.GetMachName()
		strDiscovery = AppendString(strDiscovery, BuildDiscoveryHeader(), "")
		bInit = True
		On Error Goto 0
	End If

	strDiscovery = AppendString(strDiscovery, vbCrlf & "<OBJECT VIEW_NAME='AppManager'>", "")

	If Not GetAMInfo(strDiscovery, strMsg) Then
		DoEvent PRM_SeverityDiscoveryFail, "AppManager discovery failed (AM)", AKPID, "", strMsg
		Exit Sub
	End If

	If Not GetServiceInfo(strDiscovery, strMsg) Then
		DoEvent PRM_SeverityDiscoveryFail, "AppManager discovery failed (Service)", AKPID, "", strMsg
		Exit Sub
	End If

	If Not GetSecurityInfo(strDiscovery, strMsg) Then
		DoEvent PRM_SeverityDiscoveryFail, "AppManager discovery failed (Security)", AKPID, "", strMsg
		Exit Sub
	End If

	If Not GetMOInfo(strDiscovery, strMsg) Then
		DoEvent PRM_SeverityDiscoveryFail, "AppManager discovery failed (MO)", AKPID, "", strMsg
		Exit Sub
	End If

	If Not GetRoleInfo(strDiscovery, strMsg) Then
		DoEvent PRM_SeverityDiscoveryFail, "AppManager discovery failed (roles)", AKPID, "", strMsg
		Exit Sub
	End If

	strDiscovery = AppendString(strDiscovery, vbCrlf & DoTab(2) & "</AMT_SERVER>" & vbCrlf & DoTab(1) & "</OBJECT>" & vbCrlf & "</APPMANAGER>", "")

	DoEvent PRM_SeverityDiscoverySuccessful, strVersion, "AKP_DISCOVERY", "AppManager", strDiscovery
End Sub
]]>
</Script>
</ScriptDef>