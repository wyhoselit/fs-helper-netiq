<!-- #include File="Resources.inc" -->
<!-- #include File="secrights.inc" -->
<!-- #include File="netiqole_errors.inc" -->
<!-- #include File="netiqole.inc" -->
<!-- #include File="adofunctions.inc" -->
<!-- #include File="SqlQuery.inc" -->
<!-- #include File="CachedRecordset.inc" -->
<!-- #include File="GenericFunctions.inc" -->
<!-- #include File="xml.inc" -->

<%
'-------------------------------------------------------------------------------
' NetIQ AppManager Web Console
' Copyright (c) 1995, 1996, 1997 NetIQ Corporation. 
' All rights reserved
'-------------------------------------------------------------------------------

Dim g_szMainPage

Function XRedirect(sURL)
 Response.Buffer = True
 Response.Clear
 Response.Status = "301 Moved"
 Response.AddHeader "Location", sURL
 Response.End
End Function

Dim strDFName
Dim strErrorAdditionalInfo
strDFName = "rseventEvent"

%>

<SCRIPT RUNAT=Server LANGUAGE="VBScript">

Function QuotedString(varTemp)
	If IsNull(varTemp) Then
		QuotedString = Chr(34) & Chr(34)
	Else
		QuotedString = Chr(34) & CStr(varTemp) & Chr(34)
	End If
End Function

Function GetGlobalPref(QDB)
	SQLQuery = "Select name, val from GlobalPref where name >= 'GPREF_C1SEVERITY_MAX' and name <= 'GPREF_C4SEVERITY_MIN'"
	Set recordSet = QDB.execute(SQLQuery)
	Do While Not recordSet.EOF
		Session(recordSet("name")) = recordSet("val")
		recordSet.MoveNext
	Loop
End Function

Function GetPref(QDB, ByVal keyName)
    sectionname = "Web Preferences"
    machinename = Session("QDB_RuntimeMachineName")
    username = Session("QDB_RuntimeUserName")

	SQLQuery = "SELECT Value from Preference where MachineName='"&machinename&"' and UserID=USER_ID() and SectionName='"&sectionname&"' and KeyName='"&keyname&"'"
	On Error Resume Next
	Set recordSet = QDB.execute(SQLQuery)

    GetPref = Err.Number
    vt = VarType(Session(keyName))
    If (vt = vbInteger) Then
        On Error Resume Next
        Session(keyName) = CInt(recordSet("Value"))
    Else
        On Error Resume Next
        Session(keyName) = recordSet("Value")
    End If
	recordSet.close
    Set recordSet = Nothing
End Function

' unlike the other filter settings, this one is only called during logon
' and not during repository switching
Function GetPortalFilterSettings()
	Dim nTextPointerID, recordset, szXML
	nTextPointerID = Session("PortalFilterTextPointerID")
	if Len(nTextPointerID) > 0 Then
		Set recordset = FetchTextPtTextRecordset(nTextPointerID)
		if not recordset.EOF Then
			szXML = recordset("TextField")
			Session("XMLPortalFilterList") = szXML
		End if
		recordset.Close
	End if
End Function

' the portal page should display a chart link
' only if the host repository has permission
' to create charts
Function GetHostSecurity()
	Dim recordset, nRoleID, nSpecificViewsIndex, rolesObject, rightsObject
	Dim nColRightID, nColValue
	Session("SECRIGHT_HOST_CHARTCONSOLE_RUN") = 1
	Set recordset = RoleIDRecordset()
	if recordset.EOF Then
		recordset.Close
		Exit Function
	End if
	nRoleID = recordset("RoleID")
	recordset.Close
	Set appObject = GetAppObject()
	Set rolesObject = appObject.Roles
	rolesObject.SetFilter ROLEFILTER_ROLEID, nRoleID, ""
	Set rightsObject = rolesObject.rights
	
	'ENG187363 - Unable to launch the Web Console, encounters VBS script runtime 
	'error in rig:
	
'	nColRightID = RightsObject.Fields.IndexFromName("RightID")
'	nColValue = rightsObject.Fields.IndexFromName("Value")

 	nColRightID = rolesObject.Fields.IndexFromName("RightID")
 	nColValue = rolesObject.Fields.IndexFromName("Value")	
	
	RightsObject.Search nColRightID, SECRIGHT_CHARTCONSOLE_RUN
	Session("SECRIGHT_HOST_CHARTCONSOLE_RUN") = RightsObject.GetField(nColValue)
End Function

Function GetUserProfile()
'    Set QDB=Server.CreateObject("ADODB.Connection")
'    QDB.ConnectionTimeout = Session("QDB_ConnectionTimeout")
'    QDB.CommandTimeout = Session("QDB_CommandTimeout")
'    QDB.Open Session("QDB_ConnectionString"), Session("QDB_RuntimeUserName"), Session("QDB_RuntimePassword")

	GetPreferences
	GetFilterSettings
	GetPortalFilterSettings
	if Len(Session("MainPage")) = 0 Then
		Session("MainPage") = Session("StartingPage")
		g_szMainPage = Session("StartingPage")
	End if


'   	GetPreference "machinelist_jobcount"
'	GetPreference "machinelist_eventcount"
'    GetPreference "monitor_pollrate"
'    GetPreference "monitor_severe"
'    GetPreference "monitor_warning"
'    GetPreference "monitor_informational"
'    GetPreference "monitor_diagnostic"
'    GetPreference "machinelist_pollrate"
'    GetPreference "machinelist_pagesize"
'	GetPreference "eventlist_pollrate"
'    GetPreference "eventlist_pagesize"
'	GetPreference "eventlist_open"
'	GetPreference "eventlist_acknowledged"
'	GetPreference "eventlist_closed"
'    GetPreference "graph_refreshrate"
'	GetPreference "joblist_pollrate"
'    GetPreference "joblist_pagesize"	
'	GetPreference "joblist_running"
' 	GetPreference "joblist_pending"
' 	GetPreference "joblist_stopped"
' 	GetPreference "joblist_closed"
'    GetPreference "reports_viewer"
'	GetPreference "use_cached_reports"
'	GetPreference "java_plugin"
'	GetPreference "QDB_ScriptTimeout"
'	GetPreference "QDB_ConnectionTimeout"
'	GetPreference "QDB_CommandTimeout"
'	GetPreference "QDB_SessionTimeout"

    
'    	GetPref QDB,  "machinelist_jobcount"
'	GetPref QDB, "machinelist_eventcount"	
'    GetPref QDB, "monitor_pollrate"
'    GetPref QDB, "monitor_severe"
'    GetPref QDB, "monitor_warning"
'    GetPref QDB, "monitor_informational"
'    GetPref QDB, "monitor_diagnostic"
'    GetPref QDB, "machinelist_pollrate"
'    GetPref QDB, "machinelist_pagesize"
'	GetPref QDB, "eventlist_pollrate"
'    GetPref QDB, "eventlist_pagesize"
'	GetPref QDB, "eventlist_open"
'	GetPref QDB, "eventlist_acknowledged"
'	GetPref QDB, "eventlist_closed"
'    GetPref QDB, "graph_refreshrate"
'	GetPref QDB, "joblist_pollrate"
'    GetPref QDB, "joblist_pagesize"	
'	GetPref QDB, "joblist_running"
' 	GetPref QDB, "joblist_pending"
' 	GetPref QDB, "joblist_stopped"
' 	GetPref QDB, "joblist_closed"
'    GetPref QDB, "reports_viewer"
'	GetPref QDB, "use_cached_reports"
'	GetPref QDB, "java_plugin"
'	GetPref QDB, "QDB_ScriptTimeout"
'	GetPref QDB, "QDB_ConnectionTimeout"
'	GetPref QDB, "QDB_CommandTimeout"
'	GetPref QDB, "QDB_SessionTimeout"
'	GetGlobalPref QDB
        GetGlobalPreference
		GetPublicChartSecurity
'    QDB.Close
'    Set QDB = Nothing
	if (Session("currentViewName") = "") Then
		Session("login_error") = SC_NOT_REGISTERED
		Response.redirect("avlogin.asp?DataAction=LoginError&computer="&Request("computer"))
	End if
	Server.ScriptTimeout = Session("QDB_ScriptTimeout")
	Session.Timeout = Session("QDB_SessionTimeout")
End Function


Function SetConnectionString(ByVal userName, ByVal passWord, ByVal machine, ByVal database)
	Dim bRet 
	bRet = FALSE
' trusted connections in SQL mixed mode
	bUseNTAuthenication = false
	if Len(Request.Form("use_windows_authentication")) > 0  or Len(Request("use_windows_authentication"))>0 Then
		If Request.Form("use_windows_authentication") = 1 or Request("use_windows_authentication") = 1 Then
			bUseNTAuthentication = True
		End if
	Else
		if Session("UseNTAuthentication") = "1" or CBool(Session("UseNTAuthentication")) = True Then
			bUseNTAuthentication = True
		End if
	End if
'	If Request.Form("use_windows_authentication") = 1 or Session("UseNTAuthentication") = "1" or CBool(Session("UseNTAuthentication")) = True Then
	if bUseNTAuthentication Then
		Session("NTAuthentication") = True
		userName = ""
	else
		Session("NTAuthentication") = False
	End if
	strConnection =  CreateConnectionString(userName, passWord, machine, database, Session("NTAuthentication"))
	Session("QDB_ConnectionString") = strConnection
	Session("HostQDB_ConnectionString") = Session("QDB_ConnectionString")

	Session("QDB_RuntimeUserName") = userName
	Session("QDB_RuntimePassword") = passWord
	Session("QDB_RuntimeMachineName") = machine

	' only used for display purposes
	Session("QDB_RuntimeDatabase") = database
	Session("HostQDB_RuntimeMachineName") = machine
	Session("HostQDB_RuntimeDatabase") = database

	Session("CurrentQDB_RuntimeUserName") = userName
	Session("CurrentQDB_MachineName") = machine
	Session("CurrentQDB_RuntimeDatabase") = database

	bRet = TRUE
	SetConnectionString = bRet
End Function

Function TestConnection(ByVal machine, ByVal database)

	Dim retValue, QDB
	retValue = FALSE

	'validate that the input fields have correct data
	If Len(Session("QDB_RuntimeMachineName")) = 0 Then
		Session("login_error") = SC_INVALID_MACHINE
		Response.redirect("avlogin.asp?DataAction=LoginError&computer="&Request("computer"))
	End if
	If Len(Session("QDB_RuntimeDatabase")) = 0 Then
		Session("login_error") = SC_INVALID_DATABASE
		Response.redirect("avlogin.asp?DataAction=LoginError&computer="&Request("computer"))
	End if
	If NOT Session("NTAuthentication") Then
		If Len(Session("QDB_RuntimeUserName")) = 0 Then
			Session("login_error") = SC_INVALID_USERNAME
			Response.redirect("avlogin.asp?DataAction=LoginError&computer="&Request("computer"))
		End if
	End if
	
    Set QDB = Server.CreateObject("ADODB.Connection")

'    QDB.ConnectionTimeout = Session("QDB_ConnectionTimeout")
' The SQL2000 provider seems to ignore connectiontimeout
	QDB.ConnectionTimeout = 30
    QDB.CommandTimeout = Session("QDB_CommandTimeout")
    On Error Resume Next
'    QDB.Open Session("QDB_ConnectionString"), Session("QDB_RuntimeUserName"), Session("QDB_RuntimePassword")
    QDB.Open Session("QDB_ConnectionString")

		If (QDB.Errors.Count > 0) Then
		error_message = ""
		bRealError = False
		for i = 0 to QDB.Errors.Count - 1
			if (QDB.Errors(i).Number <> 0) Then
				bRealError = True
			End if
		next
		error_message = error_message & QDB.Errors(0).Description
		If (bRealError = True) Then
			Session("login_error") = error_message
			QDB.Errors.Clear
			QDB.Close
			Set QDB = Nothing
			retValue = FALSE
'			Response.redirect("avlogin.asp?DataAction=LoginError&computer="&Request("computer"))
			XRedirect("avlogin.asp?DataAction=LoginError&computer="&Request("computer"))
		End if
    End If
'	TestQDB
' This part may not work as expected?
'Check that the specified database is a QDB
	Err.Clear
	Set oRecordset = QDB.Execute("SELECT COUNT(*) FROM blob")
'	stat = GetPref(QDB, "machinelist_jobcount")
'	If (stat < 0) Then

	If (Err.Number <> 0 and Err.Number <> -2147217911) Then
' -2147217911 means no permission
		Session("login_error") = SC_INVALID_DATABASE
		Response.redirect("avlogin.asp?DataAction=LoginError&computer="&Request("computer"))
	End If
	If Err.Number = -2147217911 Then
		Session("login_error") = SC_NO_PERMISSION
		Response.redirect("avlogin.asp?DataAction=LoginError&computer="&Request("computer"))
	End if
	QDB.Close
    Set QDB = Nothing
	retValue = TRUE
	TestConnection = retValue
End Function

Function GetSecurityInfo()	
	bSecurityEnabled = True
	Set appObject = createAppObject()
	
	if (appObject.Error) Then
		if (appObject.LastError = NETIQOLE_LICENSE_EXPIRE) Then
			Session("login_error") = SC_LICENSE_EXPIRED
						Response.redirect("avlogin.asp?DataAction=LoginError&computer="&Request("computer"))
		elseif (appObject.LastError = NETIQOLE_LICENSE_INVALID) Then
			Session("login_error") = SC_LICENSE_INVALID
			Response.redirect("avlogin.asp?DataAction=LoginError&computer="&Request("computer"))
		
		elseif (appObject.LastError = NETIQOLE_QDB_VERSION_OLD) Then
		   Session("login_error") = SC_NETIQOLE_QDB_VERSION_OLD
			Response.redirect("avlogin.asp?DataAction=LoginError&computer="&Request("computer"))
		elseif (appObject.LastError = NETIQOLE_QDB_VERSION_NEW) Then
				Session("login_error") = SC_NETIQOLE_QDB_VERSION_NEW
			Response.redirect("avlogin.asp?DataAction=LoginError&computer="&Request("computer"))
		elseif (appObject.LastError = NETIQOLE_FAILED_LOGON) Then
		   Session("login_error") = SC_LOGIN_FAILED
		   Response.redirect("avlogin.asp?DataAction=LoginError&computer="&Request("computer"))
		else
		   Session("login_error") = SC_NETIQOLE_ERROR & " " & appObject.LastError
		   Response.redirect("avlogin.asp?DataAction=LoginError&computer="&Request("computer"))
		End if		
	End if
	Session("LicenseExpiration") = appObject.LicenseExpiration

	rc = GetSecurity
	if CInt(Session("SECRIGHT_APPMANAGER_RUN")) = 0 Then
		Session("login_error") = SC_NO_PERMISSION
		Response.redirect("avlogin.asp?DataAction=LoginError&computer="&Request("computer"))
	End if
	if rc = -1 Then
		Session("login_error") = SC_NO_VIEW_PERMISSION
		Response.redirect("avlogin.asp?DataAction=LoginError&computer="&Request("computer"))
	End if
' Make sure there are some views
	Set recordset = ViewsRecordset()
	nRecordCount = recordset.RecordCount
	recordset.Close
	if nRecordCount = 0 Then
		Session("login_error") = SC_NO_VIEWS
		Response.redirect("avlogin.asp?DataAction=LoginError&computer="&Request("computer"))
	End if
'''''ENG158755 [Diwakar] - Repeated code for GetSecurity function ''''''''''''''''''''
Exit Function
''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
'	'ENG180104 [Diwakar] - Commented for Security implementation
'	'Exit Function


'	Set viewsObject = appObject.Views
'	viewCount = viewsObject.count
'	Set viewsDictionary = Server.CreateObject("Scripting.Dictionary")
'	nCount = viewsObject.Count
'	if (nCount = 0) Then
'	    Session("login_error") = SC_NO_VIEWS
'	    Response.redirect("avlogin.asp?DataAction=LoginError&computer="&Request("computer"))
'	End if
'	viewIdColIndex = viewsObject.Fields.IndexFromName("ViewID")

'	viewNameColIndex = viewsObject.Fields.IndexFromName("Name")
'	for i = 1 to viewCount
'		viewId = viewsObject.GetField(viewNameIdIndex)
'		viewName = viewsObject.GetField(viewNameColIndex)
'		viewsDictionary.Add viewId, viewName
'		viewsObject.MoveNext
'	next
'	Session("EnabledViews") = viewsDictionary.Items()
'	szSQLMode = appObject.SQLModeName
'	Session("SQLMode") = szSQLMode
''	Response.write("SQLMode: "&szSqlMode)
'	'if (szSQLMode <> "integrated" and Session("QDB_RuntimeUserName") = "sa") then
'	'ENG205362 [Diwakar]: Admin rights to NetIQ user
'	if (szSQLMode <> "integrated" and (UCase(Session("QDB_RuntimeUserName")) = "SA" or UCase(Session("QDB_RuntimeUserName")) = "NETIQ")) then
'		bSecurityEnabled = false
'	End if

'	
'    Set QDB = Server.CreateObject("ADODB.Connection")
'    QDB.ConnectionTimeout = Session("QDB_ConnectionTimeout")
'    QDB.CommandTimeout = Session("QDB_CommandTimeout")
'    QDB.Open Session("QDB_ConnectionString"), Session("QDB_RuntimeUserName"), Session("QDB_RuntimePassword")
'    Set recordSet = QDB.Execute("SELECT SUSER_NAME()")
'    szSqlUser = recordSet(0)
'    recordSet.Close
'    set recordSet = nothing
'    'if (szSqlUser = "sa") Then
'    'ENG205362 [Diwakar]: Admin rights to NetIQ user
'    if (UCase(szSqlUser) = "SA" or UCase(szSqlUser) = "NETIQ") Then
'        bSecurityEnabled = false
'    End if
''    Response.write("user: "&szSqlUser)
'    
'	
'	if (not bSecurityEnabled) then
'		'ENG180104 [Diwakar] - Changed value from true to 1
'		Session("SECRIGHT_JOBSEXISTING_STARTSTOP") = 1
'		Session("SECRIGHT_JOBSNEW_START") = 1
'		Session("SECRIGHT_EVENT_ACKCLOSE") = 1
'		Session("SECRIGHT_EVENT_COMMENTS") = 1
'		Session("SECRIGHT_GRAPH_CREATE") = 1
'		Session("SECRIGHT_RPTMGR_RUN") = 1
'		appObject.Logoff
'    QDB.Close
'    set QDB = nothing
'		
'		exit function
'	end if

'	'ENG180104 [Diwakar] - Get the Logged-in user name
'	szUser = Split(Request("AUTH_USER"), "\") 	
'	
'	'ENG180104 [Diwakar] - Pass the logged on user name instead of using Get_Name() function
'	Set recordSet = QDB.Execute("SELECT RoleID from SUser where UserName = '" & Trim(szUser(1)) & "'")
'	'Set recordSet = QDB.Execute("SELECT RoleID from SUser where UserName = USER_NAME()")

'	if (recordSet.EOF) Then
'		Session("login_error") = SC_NOT_NETIQ_USER
'		Response.redirect("avlogin.asp?DataAction=LoginError&computer="&Request("computer"))
'	End if
'	roleId = recordSet(0)
'	recordSet.Close
'	Set recordSet = nothing
'	QDB.Close
'	Set QDB = nothing
'	
'' Now determine what views the user has access to, and put that into a session variable

'	Set rolesObject = appObject.Roles
'	rolesObject.SetFilter ROLEFILTER_ROLEID, roleId, ""
'	if (rolesObject.Error) then
'		appObject.Logoff
'		Session("login_Error") = SC_INVALID_ROLE
'		Response.redirect("avlogin.asp?DataAction=LoginError&computer="&Request("computer"))
'	End if
'	specificViewsIndex = rolesObject.Fields.IndexFromName("SpecificViews")
'	specificViews = rolesObject.GetField(specificViewsIndex)
'	if (specificViews = 1) then

'			' Here we need to determine what views the user can see
'		Set viewPermissionsObject = rolesObject.ViewPermissions
'		viewCount = viewPermissionsObject.count
'		if (viewCount = 0) Then
'			Session("login_error") = SC_NO_LOGON_PERMISSION
'			Response.redirect("avlogin.asp?DataAction=LoginError&computer="&Request("computer"))
'		End if
'		viewIdColIndex = viewPermissionsObject.Fields.IndexFromName("viewid")
'		viewPermissionsObject.MoveFirst
'		viewPermissionsObject.SortIndex = viewIdColIndex
'		Set allowedViewsDictionary = Server.CreateObject("Scripting.Dictionary")	
'		for iView = 1 to viewCount
'			permissionsViewId = viewPermissionsObject.GetField(viewIdColIndex)
'			viewName = viewsDictionary.Item(permissionsViewId)
'			allowedViewsDictionary.add permissionsViewId, viewName	
'			viewPermissionsObject.MoveNext
'		next
'		keysArray = allowedViewsDictionary.Keys
'		itemsArray = allowedViewsDictionary.Items
'		Session("EnabledViews") = itemsArray
'		Session("currentViewName") = itemsArray(0)
'		Session("currentViewID") = keysArray(0)	
'	End if
'' Now determine the rights
'	colRights = rolesObject.Fields.IndexFromName("Rights")
'	rights = CInt(rolesObject.GetField(colRights))
'' This is never used anymore as of 3.01 - everything is custom
'	if (rights = SECRIGHT_ACCESS_READONLY) then
'		Session("SECRIGHT_JOBSEXISTING_STARTSTOP") = 0
'		Session("SECRIGHT_JOBSNEW_START") = 0
'		Session("SECRIGHT_EVENT_ACKCLOSE") = 0
'		Session("SECRIGHT_EVENT_COMMENTS") = 0
'		Session("SECRIGHT_GRAPH_CREATE") = 1
'		Session("SECRIGHT_RPTMGR_RUN") = 1
'	elseif (rights = SECRIGHT_ACCESS_FULL) then
'' This is still used
'		Session("SECRIGHT_JOBSEXISTING_STARTSTOP") = true
'		Session("SECRIGHT_JOBSNEW_START") = 1
'		Session("SECRIGHT_EVENT_ACKCLOSE") = 1
'		Session("SECRIGHT_EVENT_COMMENTS") = 1
'		Session("SECRIGHT_GRAPH_CREATE") = 1
'		Session("SECRIGHT_RPTMGR_RUN") = 1
'		Session("SECRIGHT_APPMANAGER_RUN") = 1
'	elseif (rights = SECRIGHT_ACCESS_CUSTOM) then
'		Set RightsObject = rolesObject.rights
'		count = RightsObject.count
'		colRightID = RightsObject.Fields.IndexFromName("RightID")
'		colValue = rightsObject.Fields.IndexFromName("Value")

'		RightsObject.MoveFirst
'		RightsObject.Search colRightId, SECRIGHT_APPMANAGER_RUN
'		Session("SECRIGHT_APPMANAGER_RUN") = RightsObject.GetField(colValue)

'		RightsObject.MoveFirst
'		RightsObject.Search colRightId, SECRIGHT_JOBSEXISTING_STARTSTOPCLOSE
'		Session("SECRIGHT_JOBSEXISTING_STARTSTOP") = RightsObject.GetField(colValue)

'		RightsObject.MoveFirst
'		RightsObject.Search colRightId, SECRIGHT_JOBSNEW_START
'		Session("SECRIGHT_JOBSNEW_START") = RightsObject.GetField(colValue)

'		RightsObject.MoveFirst
'		RightsObject.Search colRightId, SECRIGHT_EVENT_ACKCLOSE
'		Session("SECRIGHT_EVENT_ACKCLOSE") = RightsObject.GetField(colValue)

'		RightsObject.MoveFirst
'		RightsObject.Search colRightId, SECRIGHT_EVENT_COMMENTS
'		Session("SECRIGHT_EVENT_COMMENTS") = RightsObject.GetField(colValue)

'		'***********************************************************************
'		'ENG180104 [Diwakar] - Delete Event rights added
'		RightsObject.MoveFirst
'		RightsObject.Search colRightId, SECRIGHT_EVENT_DELETE
'		Session("SECRIGHT_EVENT_DELETE") = RightsObject.GetField(colValue)		
'		'***********************************************************************
'		
'		RightsObject.MoveFirst
'		RightsObject.Search colRightId, SECRIGHT_GRAPH_CREATE
'		Session("SECRIGHT_GRAPH_CREATE") = RightsObject.GetField(colValue)

'		RightsObject.MoveFirst
'		RightsObject.Search colRightId, SECRIGHT_RPTMGR_RUN
'		Session("SECRIGHT_RPTMGR_RUN") = RightsObject.GetField(colValue)

'' 		If (Session("SECRIGHT_JOBSEXISTING_STARTSTOP")) Then
''			Response.write("<p>SECRIGHT_JOBSEXISTING_STARTSTOP")
''		End if
'' 		If (Session("SECRIGHT_JOBSNEW_START")) Then
''			Response.write("<p>SECRIGHT_JOBSNEW_START")
''		End if
''		If (Session("SECRIGHT_EVENT_ACKCLOSE")) Then
'' 			Response.write("<p>SECRIGHT_EVENT_ACKCLOSE")
''		End if
'' 		If (Session("SECRIGHT_EVENT_COMMENTS")) Then
''			Response.write("<p>SECRIGHT_EVENT_COMMENTS")
''		End if
''		If (Session("SECRIGHT_GRAPH_CREATE")) Then
''			Response.write("<p>SECRIGHT_GRAPH_CREATE")
''		End if
'	End if
'	appObject.Logoff
'	if (Session("SECRIGHT_APPMANAGER_RUN")) Then
'	else
'		Session("login_error") = SC_NO_PERMISSION
'		Response.redirect("avlogin.asp?DataAction=LoginError&computer="&Request("computer"))
'	End if
End Function

Function SetCookies()
	if not IsCookieEnabled() Then
		Exit Function
	End if
	Dim szRememberMe, bExit
	szRememberMe = Request("RememberMe")
	bExit = False
	if Len(szRememberMe) = 0 Then
		bExit = True
	End if
	if szRememberMe <> 1 Then
		bExit = True
	End if
	if Session("cookielogin") = true Then
		Session("cookielogin") = false
		bExit = False
	End if
	if bExit Then
		Response.Cookies("AppManagerWebconsoleTracking") = ""
		Exit Function
	End if
	szCookie = Session("QDB_RuntimeMachineName") & Chr(11) & Session("QDB_RuntimeDatabase") & Chr(11) & Session("QDB_RuntimeUserName") & Chr(11) & Session("QDB_RuntimePassword") & Chr(11) & Session("NTAuthentication")
	szEncryptedCookie = Scramble(szCookie)
	Response.Cookies("AppManagerWebconsoleTracking").Expires = date + 31
	Response.Cookies("AppManagerWebconsoleTracking") = szEncryptedCookie
End Function

Function DecryptString(byval enc_str)	//ENG193525
	if Len(enc_str) > 0 then					
		for i=1 to Len(enc_str)
			DecryptString = DecryptString & Chr(6 xor AscW(mid(enc_str, i, 1)))
		next			
	end if 
End function

Function SetSimpleCookies()
	szCookie = Session("QDB_RuntimeMachineName") & Chr(11) & Session("QDB_RuntimeDatabase") & Chr(11) & Session("NTAuthentication")
	szEncryptedCookie = Scramble(szCookie)
	Response.Cookies("AppManagerWebconsoleTracking").Expires = date + 31
	Response.Cookies("AppManagerWebconsoleTracking") = szEncryptedCookie
End Function
</SCRIPT>  

<% 

	Session("currentViewName") = "Master"
	Session("currentViewID") = 0	' set the default view	
	Session("rootID") = 1
	Session("topLevel_currentViewID") = 0
	Session("topLevel_rootID") = 1	
	Session("viewSelectorColor") = "#FFFFCC"
	Session("tableBgColor") = "#FFFFCC"
'	Session("headingBgColor") = "#225050"		
	Session("headingBgColor") = "#6766CC"
	Session("H2BhColor") = "SILVER"
	Session("loginStatus") = 0
	Session("machineList_SortBy") = "Name"
'	Session("machineList_SortDir") = "ASC"
	Session("eventList_SortBy")	= "EventID"
'	Session("eventList_SortDir") = "ASC"
	Session("jobList_SortBy") = "JobID"
'	Session("jobList_SortDir") = "DESC"
	Session("graphList_SortBy") = "DataID"
	Session("ExpandedEventID") = -1
	Session("ExpandedJobID") = -1
	Session("Context") = 1
	Session("jobFilter") = 0		' 0=All Jobs; 1=Open Jobs
	Session("QDB_RuntimeUserName") = ""
	Session("QDB_RuntimePassword") = ""
	Session("QDB_RuntimeMachineName") = ""
'	Session("ReportBinder_Grouping") = 0

	'========================================
	' Preferences
	'========================================	
	Session("portal_pollrate") = 60
	Session("eventlist_pollrate") = 60
	Session("eventlist_pagesize") = 10
	Session("eventlist_open") = TRUE
	Session("eventlist_acknowledged") = TRUE
	Session("eventlist_closed") = TRUE

        Session("eventlist_severity_severe") = TRUE
        Session("eventlist_severity_warning") = TRUE
        Session("eventlist_severity_informational") = TRUE
        Session("eventlist_severity_diagnostic") = TRUE
	
	Session("joblist_pollrate") = 60
	Session("joblist_pagesize") = 10
	Session("joblist_running") = TRUE
	Session("joblist_pending") = TRUE
	Session("joblist_stopped") = TRUE
	Session("joblist_closed") = TRUE
	Session("joblist_error") = TRUE
	Session("joblist_hideparents") = FALSE
	Session("machinelist_pagesize") = 10
	Session("machinelist_jobcount") = TRUE
	Session("machinelist_eventcount") = TRUE
	Session("machinelist_pollrate") = 60
	Session("graph_refreshrate") = 60
	Session("monitor_pollrate") = 60
	Session("monitor_severe") = TRUE
	Session("monitor_warning") = TRUE
	Session("monitor_diagnostic") = TRUE
	Session("monitor_informational") = TRUE
	Session("reports_viewer") = "HTML_Frames"
'	Session("use_crystal_web_server") = FALSE
'	Session("prompt_for_parameters") = FALSE
	Session("use_cached_reports") = FALSE
	Session("java_plugin") = FALSE
	Session("QDB_ConnectionTimeout") = 5
	Session("QDB_CommandTimeout") = 60 * 20
	Session("QDB_ScriptTimeout") = 60 * 20
	Session("QDB_SessionTimeout") = 60
	Session("StartingPage") = "ComputerList.asp"
	Session("machineFilterObjID") = -1
	Session("EventFilterTextPointerID") = ""
	Session("JobFilterTextPointerID") = ""
	Session("ComputerFilterTextPointerID") = ""
	Session("PortalFilterTextPointerID") = ""

' retrieve values entered by user on login form
userName = Trim(Request("UserName"))
'Response.write "username: " & userName
passWord = DecryptString(Trim(Request("Password")))	//ENG193525
machine  = Trim(Request("Machine"))
database = Trim(Request("Database"))
szRememberMe = Trim(Request("RememberMe"))
Session("RememberMe") = False
if Len(szRemember) > 0 Then
	if szRememberMe = 1 Then
		Session("RememberMe") = True
	End if
End if

'Response.write("machine: "&machine)

If Session("AutoLogin") = true or Session("cookielogin") = true Then
	userName = Session("UserName")
	passWord = Session("PassWord")
	machine = Session("Machine")
	database = Session("Repository")
	if Session("AutoLogin") = True Then
		Session("AutoLogin") = false
		Session("AutoLoginError") = True
	End if
End if
' DEC support
if len(Trim(Request("machineFilterName"))) > 0 then
	Session("machineFilterName") = Trim(Request("machineFilterName"))
	Session("MainPage") = "eventlist.asp"
	g_szMainPage = "ParentEventList.asp"
End if

Function GetDhtmlStatus()
    Session("dhtml") = Request("dhtml")
End Function

Function GetVersion()
	szSql = "SELECT Version from Version where Component='Repository'"
	Set recordset = GetForwardOnlyRecordset(szSql)
	szRawVersion = recordset("Version")
	nPos = InStr(szRawVersion, ".")
	nMajorVersion = Left(szRawVersion, nPos - 1)
	nPos2 = InStr(nPos+1, szRawVersion, ".")
	nPos3 = Instr(nPos2+1, szRawVersion, ".")
	nBuildVersion = CInt(Mid(szRawVersion, nPos2 + 1, nPos3 - nPos2 - 1))
	if nMajorVersion = 4 and nBuildVersion > 1 Then
		Session("40QDB") = True
	else
		Session("40QDB") = False
	End if
End Function


If SetConnectionString(userName, passWord, machine, database) Then
	retValue = TestConnection(machine, database)
	If retValue Then

		bIsReports = false
		bIsReports = Session("bAMReports")	
		If NOT bIsReports Then		
			GetSecurityInfo()
			GetHostSecurity()
		End If
		
'	    GetVersion()
	    GetUserProfile()
	    GetDhtmlStatus()
		Session("loginStatus") = 1
		if (not isnull(Session("currentViewName"))) Then
			SetCookies()
			SetSimpleCookies()
			Session("AutoLoginError") = False
			CloseConnection
			Response.redirect "avnetiq.asp?Computer=" &  Request("Computer")

			
			If bIsReports Then
				Response.Redirect "reportbinder.asp"
			Else
				If Session("MainPage") = "Portal.asp" Then
					Response.redirect "Portal.asp"
				elseif Session("MainPage") = "Summary.asp" Then
					Response.redirect "Summary.asp"
				else
					Response.redirect "repositoryframe.asp"
				End if
			End If

	    		End if
	Else
		Response.Write "Failed to Login"	
	End If

End If
%>
