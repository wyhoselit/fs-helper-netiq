<KSID>
  <Type>Regular</Type>
  <Name>SQL_LogSpace</Name>
  <Desc>Monitors disk space and log space available for SQL Server databases.</Desc>
  <Version>
    <AppManID>7.5.17.0</AppManID>
    <KSVerID>1.1</KSVerID>
  </Version>
  <NeedPWD>1</NeedPWD>
  <AdminOnly>0</AdminOnly>
  <UnixOnly>0</UnixOnly>
  <DataSrcID>0</DataSrcID>
  <Platform>-1</Platform>
  <OptionExplicit>0</OptionExplicit>
  <OriginKSName></OriginKSName>
</KSID>

<ObjType fullpath="1" dropfolderlist="0" delim="~" styleversion="3">
  <Type name="SQLT_DatabaseF"></Type>
  <Type name="SQLT_DatabaseObj"></Type>
</ObjType>

<Schedule>
  <Default type="interval" runmode="sched">
    <Interval>
      <Hour>0</Hour>
      <Minute>0</Minute>
      <Second>3600</Second>
    </Interval>
  </Default>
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
  <Desc>Monitors the available disk space and log data space in a SQL Server database. If the available space of a database falls below the minimum threshold, or if the log space usage exceeds the maximum threshold, an event is raised.</Desc>
  <Param name="DYNAMIC">
    <Desc>Dynamically observe databases at each interval? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="EXCLUDE">
    <Desc>Exclude these objects (comma-separated, no spaces)</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>32000</Size>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DO_EVENT">
    <Desc>Raise event if threshold exceeded or not met? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DO_OFFLINEEVENT">
    <Desc>Raise an event if database is offline? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DO_DATA">
    <Desc>Collect data for space available and space used? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="UName">
    <Desc>SQL Server login</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>128</Size>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="TH_FREE">
    <Desc>Threshold -- Minimum disk space available</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Value>0</Value>
    <Unit>MB</Unit>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="TH_UTIL">
    <Desc>Threshold -- Maximum percentage of log space used</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>100</Max>
    <Value>90</Value>
    <Unit>%</Unit>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Severity">
    <Desc>Event severity when threshold exceeded or not met</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>5</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="AKPID">
    <Desc>Action taken</Desc>
    <Value>AKP_NULL</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
</Parameter>

<ActionDef></ActionDef>

<AdvanceConfig>
  <EventOp>
    <SupprTime uselast="1">1200</SupprTime>
    <OccurCnt nCount="1" nInterval="1">0</OccurCnt>
  </EventOp>
  <DataOp>
    <CollectIter>1</CollectIter>
    <CollectUponEvt pauseonevtstop="0">0</CollectUponEvt>
    <CollectDetail>1</CollectDetail>
    <NoArchiveDetail>0</NoArchiveDetail>
    <ReportArchive>0</ReportArchive>
  </DataOp>
</AdvanceConfig>

<ScriptDef>
  <Script language="BasicScript">
<![CDATA[
'### Please do not remove the following comments.
'### Version string added by setQMLVersion.exe during build process.
'### Copyright (c) 2013 NetIQ Corporation. All rights reserved.
'### VERSION: 7.5.17.0

'###
'### Filename:  SQL_LogSpace.qml
'### Branch:    main
'### $Revision: #2 $
'###
'### SQL_LogSpace.ebs
'###
'### This KS can be dropped on the database folder or any database.
'###
'### If user specifies "y" for "Dynamically observe databases at each interval? (y/n)",   
'### new objects will always be observed at every interval.  A user can choose to 
'### exclude any items, for example, specifying "master,model,mdb". Events will always 
'### cause the folder to blink.  If set to "n", it's static, so the list of objects 
'### under that folder will be used. 
'###
'### If the KS is dropped on an object under the folder, even if "Dynamically observe at 
'### each interval?" is set to "y", we'll treat it like "n", namely static. When 
'### an event occurs, that particular object, not the folder, will blink. 
'### 
'### The value is the available LOG size in MB or the used LOG space
'### in %.
'###
'### Note: Dynamic only applies to Version 3.0 and above. 
'###

Const PRM_KSERR = 35	' Needs to be a user setting, but for now...
Const DB_MIRROR = -6
Const DB_WITNESS = -7
Const MIN_MO_VER_FOR_FAILOVER = "7.5.1.0"
Const cstKSShortName = "LogSpace"

Private SQL                As Object
Private Space              As Object
Private version            As String
Private ExcludeItems       As Long
Private dynamicDb          As Boolean
Private fullobj            As String
Private strDynamicFullObj  As String
Private bLowSpaceEvent	As Boolean 
Private bHighSpaceEvent As Boolean
Private UserName As String
Private IsError  As Boolean
Const FAILURE_EVENT_SEVERITY    = 5     ' event severity for complete failure

Type OBJS_STRUCT
	ServName   As String
	ObjName    As String
	ObjId      As String
	FullObj    As String
End Type

Private g_objs()          As OBJS_STRUCT
Private g_objcnt              As Long
Private g_DynamicObjs()   As OBJS_STRUCT
Private g_DynamicObjCnt       As Long
Private objDynamicLegend  As Object
Private g_blnUseFailoverAPI As Boolean
Private g_strResname As String

Function BuildDynamicLegend( _
Byval strStaticDescription   As String, _
Byval strDynamicDescription  As String, _
Byval strOriginKsName        As String, _
Byval strApplication         As String, _
Byval strObjectTypeAndName   As String, _
Byval strUnits               As string, _
Byval strFullPath            As string, _
Byval strFullPathDelimiter   As string _    
) As String

Dim strDynamicLegendXML  As String
Dim strVersion           As String

strDynamicLegendXML = ""  
MCVersion "NQACUtil.dll", strVersion

If (strVersion <> "") Then
		On error Resume Next
		
		If iterationCount() = 1 Then
		    Set objDynamicLegend = CreateObject("NQACUtil.NQDynamicLegend")
		End If
	    
	    If (Err.Number = 0) Then
	        objDynamicLegend.Initialize _
	            strStaticDescription, _
	            strDynamicDescription, _
	            strOriginKsName, _
	            strApplication, _
	            strObjectTypeAndName, _
	            strUnits, _
	            strFullPath, _
	            strFullPathDelimiter
	            
	        strDynamicLegendXML = objDynamicLegend.AsXML()
	    End If
End If

End Function

' Extract server name, object name and object id
Sub ParseObj( _
  ServNum   As Long, _
  ObjNum    As Long, _
  ObjIdNum  As Long, _
  Objtype   As String)
  
	Dim ix As Long
	
	fullobj = Item$(Objtype, ix,, "~")

	For ix = 1 To g_objcnt
		g_objs(ix).FullObj = Item$(Objtype, ix,, "~")
		g_objs(ix).ServName = Item$(g_objs(ix).FullObj, ServNum,, ":")
		g_objs(ix).ObjName = Item$(g_objs(ix).FullObj, ObjNum,, ":")
		g_objs(ix).ObjId = Item$(g_objs(ix).FullObj, ObjIdNum,, ":")
	Next ix
End Sub

' Extract server name, object name and object id
Sub DynamicParseObj( _
	ServNum   As Long, _
	ObjNum    As Long, _
	ObjIdNum  As Long, _ 
	Objtype   As String)

	Dim ix    As Long
	
	g_DynamicObjCnt = ItemCount(SQLT_DatabaseObj, "~")

	Redim Preserve g_DynamicObjs(g_DynamicObjCnt)

	strDynamicFullObj = Objtype
	
	For ix = 1 To g_DynamicObjCnt
		g_DynamicObjs(ix).FullObj  = Item$(Objtype, ix,, "~")		
		g_DynamicObjs(ix).ServName = Item$(g_DynamicObjs(ix).FullObj, ServNum,, ":")
		g_DynamicObjs(ix).ObjName = Item$(g_DynamicObjs(ix).FullObj, ObjNum,, ":")
		g_DynamicObjs(ix).ObjId = Item$(g_DynamicObjs(ix).FullObj, ObjIdNum,, ":")
	Next ix
	
End Sub

Function CompVal( _
  Str1, _
  Str2)

	Dim item1
	Dim item2
	Dim nCount1
	Dim nCount2
	Dim i
	nCount1 = ItemCount(Str1, ".")
	nCount2 = ItemCount(Str2, ".")

	CompVal = 0
	i = 1
	While (i <= nCount1 Or i <= nCount2)
		If (i > nCount1) Then
			item1 = "0"
		Else
			item1 = Item$(Str1,i,,".")
		End If
		If (i > nCount2) Then
			item2 = "0"
		Else
			item2 = Item$(Str2,i,,".")
		End If
		If CLng(item1) > Clng(item2) Then
			CompVal = 1
			Exit Function
		Elseif clng(item1) < clng(item2) Then			
			CompVal = 2
			Exit Function
		End If
		i = i+1
	Wend

End Function

Sub GetOSDetails(ByRef nOSMajor As Integer, _
               Byref nOSMinor As Integer)                 
           
  Dim strShortMsg As String
  Dim strDetailMessage As String
  Dim strProgID As String
  Dim objNT As Object
  Dim longmsg$
  Dim rc&, OSMajorVer&, OSMinorVer&, BuildNum&, PlatformId&, CSDVer$, SPMajorVer&, SPMinorVer&, SuiteMask&, ProductType&, Reserved&
       
  On Error Resume Next
  Err.Clear
  strProgID = MyGetProgID("NetIQAgent.NT")
	Set objNT = CreateObject(strProgID) 
	If Err.Number <> 0 Then
			strShortMsg = "Unable to initiate NT object"
			strDetailMessage = "Unable to use COM object NetIQAgent.NT. Error was:" & eblf & eblf & Err.Description
			MSActions PRM_KSERR, _
         			  strShortMsg, _
         			  AKPID, _
         			  g_strResname, _
         			  strDetailMessage	  	 
			Err.Clear
			On Error Goto 0			
			Exit Sub
	End If
	
  rc = objNT.OSVersionInfo(OSMajorVer, OSMinorVer, BuildNum, PlatformId, CSDVer, SPMajorVer, SPMinorVer, SuiteMask, ProductType, Reserved, longmsg)
  If rc <> 0 Or Err.Number <> 0 Then             
         strShortMsg = "Error - Failed to get OS version information"          
         strDetailMessage = "An error occurred while attempting to get OS version information on this Windows computer." & eblf & _
                            "Agent computer " & GetMachName() & " is not running a supported version of Microsoft " & eblf & _
                            "Windows, or the AppManager for Windows managed object is not installed on this " & eblf & _
                            "agent computer." & eblf & eblf & Err.Description    
         MSActions PRM_KSERR, _
         			 strShortMsg, _
         			 AKPID, _
         			 g_strResname, _
         			 strDetailMessage 
         Err.Clear
		   On Error Goto 0
		   Set objNT = Nothing			
		   Exit Sub                                                          
  End If
  On Error Goto 0
                       
  ' Set values to return
  nOSMajor = CInt(OSMajorVer)
  nOSMinor = CInt(OSMinorVer)  
  Set objNT = Nothing
                             
End Sub

Function UseClusterFailoverAPI()

    Dim osmajorVer As Integer
    Dim osminorVer As Integer      
    Dim strShortMsg As String 
    Dim strDetailMessage As String
    
    UseClusterFailoverAPI = False
    
    GetOSDetails osmajorVer, osminorVer     
    
    If (osmajorVer > 6 Or (osmajorVer  = 6 And osminorVer >= 2)) Then 
        If (CompVal(version, MIN_MO_VER_FOR_FAILOVER) = 2) Then                             
        	  strShortMsg = "Backlevel managed object not supported for this knowledge script."         
            strDetailMessage = "This version of " & cstKSShortName & " job cannot be run against a " & eblf & _
                      "SQL virtual server on Microsoft Windows Server 2012 and above unless the agent computer is running " & eblf & _
                      "version " & MIN_MO_VER_FOR_FAILOVER & " or later of AppManager for Microsoft SQL Server. Agent computer " & eblf & _
                      GetMachName() & " is running version " & version & "."                  
            MSActions PRM_KSERR, _
                      strShortMsg, _
                      AKPID, _
                      g_strResname, _
                      strDetailMessage
            MCAbort g_strResname, strDetailMessage                                                 
        Else
            UseClusterFailoverAPI = True
        End If  
    End If                      

End Function

Function IAmCluster()
	If g_blnUseFailoverAPI Then 
		IAmCluster = SQL.IsClusterMachine
	Else 
		Dim objDummy
		On Error Resume Next
		Set objDummy = CreateObject("MSCluster.Cluster")
		IAmCluster = Err.Number = 0
		Set objDummy = Nothing
		Err.clear
		On Error Goto 0	
	End If			
End Function
	
Function GetOwnerNode( _
	Byval objCluster, _
	strGroup)

	Dim objGroup
	Dim strName
	
	On Error Resume Next
	Set objGroup = objCluster.ResourceGroups.Item(strGroup).OwnerNode
	strName = objGroup.Name
	'QT "Checked Group: " & strGroup & ", Owner: " & strName
	GetOwnerNode = CStr(strName)
	Set objGroup = Nothing
	On Error goto 0
End Function

Sub GetVirtualServers( _
	Byval strMe,  _
	byref strNodes)

	Dim objCluster
	Dim objGroup
	Dim strGroup
	Dim strOwner
	Dim objRes
	Dim objProp
	Dim objResource
	Dim ix
	Dim ix1
	Dim ix2
		
	On Error Resume Next
	
	Set objCluster = CreateObject("MSCluster.Cluster")
	
	If Err.Number <> 0 Then
		Err.Clear
		Set objCluster = Nothing
		On Error goto 0
		Exit Sub
	End If
	
	objCluster.Open ""
	
	If Err.Number <> 0 Then
		Err.Clear
		Set objCluster = Nothing
		On Error goto 0
		Exit Sub
	End If
	
	For ix = 1 To objCluster.ResourceGroups.count 
		Set objGroup = objCluster.ResourceGroups.item(ix)
		strGroup = objGroup.Name
		strOwner = GetOwnerNode(objCluster, strGroup)
		Set objResources = objGroup.Resources
		If UCase(strOwner) = UCase(strMe) Then	' If this nodes owns the group...		
			For ix1 = 1 To objResources.count 
				Set objRes = objResources.item(ix1)
				If UCase(objRes.TypeName) = "NETWORK NAME" Then
					For ix2 = 1 To objRes.PrivateProperties.count 
						Set objProp = objRes.PrivateProperties.item(ix2)
						If UCase(objProp.Name) = "NAME" Then
							strNodes = strNodes & "," & objProp.Value
						End If
						Set objProp = Nothing
					Next
				End If	
				Set objRes = Nothing
			Next
		End If
		Set objResource	= Nothing
		Set objGroup = Nothing
	Next

	Set objCluster = Nothing
End Sub

Function GetVSNodes()
	Dim bRet
	Dim strNodes
	Dim strMe
	Dim prodType As String
 	Dim agentVer As String
	Dim installDir As String

	GetAgentInfo prodType, agentVer, installDir
	If CompVal(agentVer, "7.0.25142") = 2 Then
		strMe = GetMachName()
	Else
		strMe = GetFullMachName()
	End If
	strNodes = strMe
	
	If IAmCluster Then
		If g_blnUseFailoverAPI Then 
			Dim strErrorMsg As String
			Dim strSQLServers As String
			strErrorMsg = SQL.GetSQLVirtualServers(strMe, strSQLServers)
			If strErrorMsg <> "" Then 
				Dim strShortMsg	As String			
				strShortMsg = "Failed to retrieve list of SQL virtual servers details"
				MSActions PRM_KSERR, _
                        strShortMsg, _
                        AKPID, _
                        g_strResname, _
                        strErrorMsg
			End If
			strNodes = strMe & strSQLServers					
		Else	
			GetVirtualServers strMe, strNodes
		End If
	End If
	
	GetVSNodes = strNodes		
End Function

Function IOwnNode( _
	Byval strNode As String) As Boolean

	Dim strServer As String
	Dim strNodes As String
	Dim I As Long
	Dim bFound As Boolean
	Dim strSrv As String
	Dim lngRet As Long
	Dim strIP As String
	Dim varIP As Variant
	Dim NQWinExt As Object

	Set NQWinExt = CreateObject("NetIQAgent.NQWinExt")
	bFound = False
	
	If Instr(strNode, "\") > 0 Then
		strServer = Item$(strNode, 1,, "\")
	Else
		strServer = strNode
	End If
	
	strNodes = GetVSNodes()
	'QT "Checking VSNode: " & strServer & " against: " & strNodes
	
	If strNodes = "" Then
		Set NQWinExt = Nothing
		Exit Function
	End If	
	For I = 1 To ItemCount(strNodes, ",")
		strSrv = UCase$(Item$(strNodes, I,, ","))
		
		If IsNumeric( Item$(strSrv, 1,,".") ) Then  'IP Address
			lngRet = NQWinExt.nqGetIPAddr(strSrv, varIP)
			strIP = Cstr(varIP)
			
			If instr(strIP, strServer) > 0 Then
				bFound = True
				Exit For
			End If

		Else  ' Qualified domain like machine.something.domain.com

			strServer = Item$(strServer, 1,,".")

			If strSrv = UCase$(strServer) Then
				bFound = True
				Exit For
			End If
		
		End If
		
	Next
	
	Set NQWinExt = Nothing
	IOwnNode = bFound
End Function

Sub GetLogSpaceAvailValue3( _
  ServNameIn    As string, _
  PasswdIn      As string, _
  ObjNameIn     As string, _
  TotalOut      As Double, _
  UtilOut       As Double, _
  AgtMsgOut     As string, _
  ErrorCodeOut  As Long,   _
  ErrorMsgOut   As string, _
  FreeOut       As Double)
  
  On error Resume Next
  IsError=false
	If (CompVal(version, "4.6.0") = 2) Then
      Dim dblFree       As Double
      Dim dblUtil       As Double
      Dim dblTotal      As Double
      Dim strAgtMsg     As string
      Dim lngErrorCode  As Long
      Dim strErrorMsg   As string
		
		dblFree = Space.LogSpaceAvailValue3(ServNameIn, UserName, PasswdIn, ObjNameIn, dblTotal, dblUtil, strAgtMsg, lngErrorCode, strErrorMsg)
		
		FreeOut = dblFree
		TotalOut = dblTotal
		UtilOut = dblUtil
		AgtMsgOut = strAgtMsg
		ErrorCodeOut = lngErrorCode
		ErrorMsgOut = strErrorMsg

	Else
      Dim vtFree       As Variant
      Dim vtUtil       As Variant
      Dim vtTotal      As Variant
      Dim vtAgtMsg     As Variant
      Dim vtErrorCode  As Variant
      Dim vtErrorMsg   As Variant

		vtFree = Space.LogSpaceAvailValue3(ServNameIn, UserName, PasswdIn, ObjNameIn, vtTotal, vtUtil, vtAgtMsg, vtErrorCode, vtErrorMsg)
       If (Err.Number < 0 )Then
			        	strServer = " Server not available @" & ServNameIn
						CreateEvent PRM_KSERR, strServer, AKPID, resname, 0, "Unable to contact with server. Error Number: " & err.number, "", 0, False, False
						vtAgtMsg = ""
						vtErrorMsg = ""
						vtErrorCode = ""
						vtFree = ""	
						vtTotal = ""
						vtUtil = ""
						isError=true
						Exit Sub
		 End If
			  
		FreeOut = cdbl(vtFree)		
		TotalOut = cdbl(vtTotal)
		UtilOut = cdbl(vtUtil)
		AgtMsgOut = cstr(vtAgtMsg)
		ErrorCodeOut = clng(vtErrorCode)
		ErrorMsgOut = cstr(vtErrorMsg)

		vtAgtMsg = ""
		vtErrorMsg = ""
		vtErrorCode = ""
		vtFree = ""	
		vtTotal = ""
		vtUtil = ""

	End If	
	
End Sub

Sub GetDBName3(_
  ServNameIn    As String,  _
  UserNameIn    As String,  _
  PasswdIn      As String,  _
  ErrorCodeOut  As Long,    _
  ErrorMsgOut   As String,  _
  ResultOut     As String)
            

  If (CompVal(version, "4.6.0") = 2) Then
      Dim strResult    As String
      Dim strErrorMsg  As string
      Dim lngErrorCode As Long
      
      strResult = SQL.DBName3(ServNameIn, UserNameIn, PasswdIn, lngErrorCode, strErrorMsg) 
      
      ResultOut    = strResult
      ErrorCodeOut = lngErrorCode
      ErrorMsgOut  = strErrorMsg
      
  Else
      
      Dim vtResult    As Variant
      Dim vtErrorMsg  As Variant
      Dim vtErrorCode As Variant
      
      vtResult = SQL.DBName3(ServNameIn, UserNameIn, PasswdIn, vtErrorCode, vtErrorMsg) 
      
      ResultOut    = cstr(vtResult)
      ErrorCodeOut = clng(vtErrorCode)
      ErrorMsgOut  = cstr(vtErrorMsg)
      
      vtResult     = ""
      vtErrorMsg   = ""
      vtErrorCode  = ""
      
  End If

End Sub   

Sub GetDBName4( _
  ServNameIn    As string, _
  PasswdIn      As string, _
  ErrorCodeOut  As Long,   _
  ErrorMsgOut   As string, _
  DBSOut        As string)

	If (CompVal(version, "4.6.0") = 2) Then
      Dim strDBS        As string
      Dim strErrorMsg   As string
      Dim lngErrorCode  As Long
		
		strDBS = SQL.DbName4(ServNameIn, UserName, PasswdIn, lngErrorCode, strErrorMsg)
		
		ErrorCodeOut = lngErrorCode
		ErrorMsgOut = strErrorMsg
		DBSOut = strDBS
		
	Else
      Dim vtDBS        As Variant
      Dim vtErrorMsg   As Variant
      Dim vtErrorCode  As Variant
		
		vtDBS = SQL.DbName4(ServNameIn, UserName, PasswdIn, vtErrorCode, vtErrorMsg)			

		ErrorCodeOut = clng(vtErrorCode)
		ErrorMsgOut = cstr(vtErrorMsg)
		DBSOut = cstr(vtDBS)

		vtErrorCode = ""
		vtErrorMsg = ""
		vtDBS = ""
	End If
	
End Sub
' Send data and event - for dynamic, using stream name.
Sub DynamicDataEvent( _
  Byval resname  As String, _
  db             As String, _
  free           As Double, _
  util           As Double, _
  freeAgtMsg     As String, _
  utilAgtMsg     As String, _
  freeErrorCode  As Long,   _
  freeErrorMsg   As String, _ 
  utilErrorCode  As Long,   _ 
  utilErrorMsg   As String, _ 
  ServName       As String, _ 
  streamName     As String, _
  strFullObj     As String)
	   		
	Dim detailmsg As String
	Dim longm     As String
	Dim rc        As Boolean
	Dim AgtMsg    As String, legend$
	
	If freeErrorCode < 0 Then
		'192638
		If freeErrorCode = -4  Then 
		    If DO_OFFLINEEVENT = "y" Then 
			    
		    	free = -1
		        freeErrorMsg = db & " database cannot be opened because it is offline/deleted "
				eventmsg = "Error: DB " & db & " is offline/deleted @" & ServName
				MSActions Severity, eventmsg, AKPID, resname, freeErrorMsg
				Goto FuncEnd
		    Else 
		      	Goto FuncEnd
			End If 
      ElseIf freeErrorCode = DB_MIRROR Or freeErrorCode = DB_WITNESS Then
          free = -1
      Else
			free = -1
			eventmsg = "Error: DB " & db & " log space avail @" & ServName
			freeErrorMsg = freeErrorMsg & ebcrlf & ebcrlf & "This error may be transitory (ie SQL may be restarting). However, if the problem" & ebcrlf & _
				"persists contact Technical Support"
			MSActions PRM_KSERR, eventmsg, AKPID, resname, freeErrorMsg	
			'178197
			Goto FuncEnd
		End If 
	End If

	If utilErrorCode < 0 Then
	    util = -1
      If utilErrorCode <> DB_MIRROR And utilErrorCode <> DB_WITNESS Then
		    eventmsg = "Error: DB " & db & " log space util @" & ServName
		    utilErrorMsg = utilErrorMsg & ebcrlf & ebcrlf & "This error may be transitory (ie SQL may be restarting). However, if the problem" & ebcrlf & _
			    "persists contact Technical Support"
		    MSActions PRM_KSERR, eventmsg, AKPID, resname, utilErrorMsg
      End If
	End If	

	'Lets try and figure out if we can use a specific database name instead of
	'using the database objtype
	Dim ix              As Integer
	Dim strTempResName  As string
	Dim strTempFullObj  As string	
	Dim strTempObjName  As string		

	If len(SQLT_DatabaseObj) > 0 Then
		DynamicParseObj 2, 4, 5, SQLT_DatabaseObj
	End If

	For ix = 1 To g_DynamicObjCnt
		If lcase(db) = lcase(g_DynamicObjs(ix).ObjName) Then
			strTempResName = "SQLT_DatabaseObj = #" & g_DynamicObjs(ix).ObjId   & ":" & g_DynamicObjs(ix).FullObj		
			strTempFullObj = g_DynamicObjs(ix).FullObj
			strTempObjName = "Databases = " & g_DynamicObjs(ix).ObjName
			Exit For
		End If
	Next ix

	If len(strTempResName) > 0 Then
		resname = strTempResName
	Else
		strTempObjName = "Databases = " & db		
	End If

	If free = -1 Or util = -1 Then
		GoTo continue
	End If
	
	' ++
	' Andy - 	these are global... so need to assume there isn't a problem before setting them to True, otherwise
	'			all databases after the first problem db will be hit with a false alert
	' --
	
	bHighSpaceEvent = False
	bLowSpaceEvent = False
	
	If DO_EVENT = "y" Then
		'Changes made for bug ENG19055 --- Now a single event having combined message, will be generated for both the threshold
		eventmsg = "DB " & db & " log space low @" & ServName
		If free < TH_FREE And freeErrorCode <> -4 Then
			' SQL Server cannot give data or log size when the data and log are shared.
			' Raise event only when they are not shared.  
  		longm = "The log (" & db & ")'s available space is " & Format$(free, "0.00") & "MB; <TH = " & CStr(TH_FREE) & chr$(10)   	
  		bLowSpaceEvent = True
 		End If

		If util > TH_UTIL Then
			longm = longm & "The Log (" & db & ") is " & Format$(util, "0.00") & "% full; >TH = " & Cstr(TH_UTIL)  	
			bHighSpaceEvent = True
		End If
		If bLowSpaceEvent = True Or bHighSpaceEvent = True Then
			CreateEvent Severity, eventmsg, AKPID, resname, 0, longm , "", 0, False, False
		End If 	
	End If	

continue:
	If DO_DATA = "y" Then
		legend = "Available log (" & db & ") space^^MB @" & ServName
      If len(freeAgtMsg) = 0 Then
			AgtMsg = "Avail MB= " & Format$(free, "0.00") & chr$(10) & "Used %= " & Format$(util, "0.00") & chr$(10)		
		Else
			AgtMsg = freeAgtMsg & chr$(10) & "Avail MB= " & Format$(free, "0.00") & chr$(10) & "Used %= " & Format$(util, "0.00") & chr$(10)
		End If
      If len(strTempResName) > 0 Then
          strDynamicLegendXML = BuildDynamicLegend( _
              "Available Log Space in {MB}",  db & "\" & ServName, "SQL_LogSpace", _
              "SQL", strTempObjName, "MB", strTempFullObj, ":")
      Else
          strDynamicLegendXML = BuildDynamicLegend( _
              "Available Log Space in {MB}",  db & "\" & ServName, "SQL_LogSpace", _
              "SQL", strTempObjName, "MB", strFullObj, ":")
      End If

		DynaCollectData "Avail:" & streamName, legend, strDynamicLegendXML, resname, free, AgtMsg, 0
		strDynamicLegendXML = ""
		legend = "Log (" & db & ") space util^^% @" & ServName
		If len(utilAgtMsg) = 0 Then		
			AgtMsg = "Avail MB= " & Format$(free, "0.00") & chr$(10) & "Used %= " & Format$(util, "0.00") & chr$(10)		
		Else
			AgtMsg = utilAgtMsg & chr$(10) & "Avail MB= " & Format$(free, "0.00") & chr$(10) & "Used %= " & Format$(util, "0.00") & chr$(10)
		End If
      If len(strTempResName) > 0 Then
          strDynamicLegendXML = BuildDynamicLegend( _
              "% Log Space Utilization", db & "\" & ServName, "SQL_LogSpace", _
              "SQL", strTempObjName, "%", strTempFullObj, ":")
      Else
          strDynamicLegendXML = BuildDynamicLegend( _
              "% Log Space Utilization", db & "\" & ServName, "SQL_LogSpace", _
              "SQL", strTempObjName, "%", strFullObj, ":")
      End If

		DynaCollectData "Util:" & streamName, legend, strDynamicLegendXML, resname, util, AgtMsg, 0		
		strDynamicLegendXML = ""
	End If

FuncEnd:
End Sub

' Send data and event - for static, using stream id 
Sub DataEvent( _
  resname        As String, _
  free           As Double, _
  util           As Double, _
  freeAgtMsg     As String, _
  utilAgtMsg     As String, _
  freeErrorCode  As Long,   _
  freeErrorMsg   As String, _
  utilErrorCode  As Long,   _
  utilErrorMsg   As String, _
  streamid       As Long)
	   		
  Dim detailmsg       As String
  Dim longm           As String, legend$, agtmsg$
  Dim strTempObjName  As String

	strTempObjName = "Databases = " & g_objs(streamid).ObjName
	
	qtrace "freeerrorcode=" & freeErrorCode		

	If freeErrorCode < 0 Then
		
		If freeErrorCode = -4 Then 
	        If DO_OFFLINEEVENT = "y" Then 
				free = -1
				freeErrorMsg =  g_objs(streamid).ObjName & " database cannot be opened because it is offline/deleted "
				eventmsg = "Error: DB " &  g_objs(streamid).ObjName & " is offline/deleted @" & g_objs(streamid).ServName
				MSActions Severity, eventmsg, AKPID, resname, freeErrorMsg
        		Goto FuncEnd
     	    Else 
		      	Goto FuncEnd
			End If 
		Else
			free = -1
          If freeErrorCode <> DB_MIRROR And freeErrorCode <> DB_WITNESS Then
			    eventmsg = "Error: DB " & g_objs(streamid).ObjName & " log space avail @" & g_objs(streamid).ServName
			    freeErrorMsg = freeErrorMsg & ebcrlf & ebcrlf & "This error may be transitory (ie SQL may be restarting). However, if the problem" & ebcrlf & _
				    "persists contact Technical Support"
			    MSActions PRM_KSERR, eventmsg, AKPID, resname, freeErrorMsg
			    '178197
			    Goto FuncEnd
          End If
		End If 
	
	
	
	End If

	If utilErrorCode < 0 Then
		
		util = -1
      If utilErrorCode <> DB_MIRROR And utilErrorCode <> DB_WITNESS Then
		    eventmsg = "Error: DB " & g_objs(streamid).ObjName & " log space util @" & g_objs(streamid).ServName
		    utilErrorMsg = utilErrorMsg & ebcrlf & ebcrlf & "This error may be transitory (ie SQL may be restarting). However, if the problem" & ebcrlf & _
			    "persists contact Technical Support"
		    MSActions PRM_KSERR, eventmsg, AKPID, resname, utilErrorMsg
	    End If
  End If

	If free = -1 Or util = -1 Then
		GoTo continue
	End If

	' ++
	' Andy - 	these are global... so need to assume there isn't a problem before setting them to True, otherwise
	'			all databases after the first problem db will be hit with a false alert
	' --
	
	bHighSpaceEvent = False
	bLowSpaceEvent = False

	If DO_EVENT = "y" Then
		'Changes made for bug ENG19055 --- Now a single event having combined message, will be generated for both the threshold
		eventmsg = "DB " & g_objs(streamid).ObjName & " log space low @" & g_objs(streamid).ServName
		If free < TH_FREE And freeErrorCode <> -4 Then
			' SQL Server cannot give data or log size when the data and log are shared.
			' Raise event only when they are not shared.  
			longm = "The log (" & g_objs(streamid).ObjName & ")'s available space is " & Format$(free, "0.00") & "MB; <TH = " & CStr(TH_FREE) & chr$(10)    	
			bLowSpaceEvent = True
 		End If
		If util > TH_UTIL Then
			longm = longm & "The Log (" & g_objs(streamid).ObjName & ") is " & Format$(util, "0.00") & "% full; >TH = " & Cstr(TH_UTIL)  	
			bHighSpaceEvent = True
		End If
		If bLowSpaceEvent = True Or bHighSpaceEvent = True Then
			CreateEvent Severity, eventmsg, AKPID, resname, 0, longm , "", 0, False, False
		End If 	
	End If	
continue:
	If DO_DATA = "y" Then
		legend = "Available log (" & g_objs(streamid).ObjName & ") space^^MB @" & g_objs(streamid).ServName
		agtmsg = freeAgtMsg & chr$(10) & "Avail MB= " & Format$(free, "0.00") & chr$(10) & "Used %= " & Format$(util, "0.00") & chr$(10)
              strDynamicLegendXML = BuildDynamicLegend( _
                  "Available Log Space in {MB}", g_objs(streamid).ObjName & "\" & g_objs(streamid).ServName, "SQL_LogSpace", _
                  "SQL", strTempObjName, "MB", g_objs(streamid).FullObj, ":")

		DynaCollectData "Avail:" & g_objs(streamid).ServName & ":" & g_objs(streamid).ObjName, legend, strDynamicLegendXML, resname, free, AgtMsg, 0
          strDynamicLegendXML = ""    
		legend = "Log (" & g_objs(streamid).ObjName & ") space util^^% @" & g_objs(streamid).ServName
		agtmsg = utilAgtMsg & chr$(10) & "Avail MB= " & Format$(free, "0.00") & chr$(10) & "Used %= " & Format$(util, "0.00") & chr$(10)
              strDynamicLegendXML = BuildDynamicLegend( _
                  "% Log Space Utilization",  g_objs(streamid).ObjName & "\" & g_objs(streamid).ServName, "SQL_LogSpace", _
                  "SQL", strTempObjName, "%", g_objs(streamid).FullObj, ":")

		DynaCollectData "Util:" & g_objs(streamid).ServName & ":" & g_objs(streamid).ObjName, legend, strDynamicLegendXML, resname, util, AgtMsg, 0		
		strDynamicLegendXML = ""
	End If
FuncEnd:

End Sub

Sub DoDynamic()
  Dim longm         As String
  Dim freeAgtMsg    As String
  Dim utilAgtMsg    As String
  Dim eventmsg      As String
  Dim resname       As String
  Dim I             As Long
  Dim numdb         As Long
  Dim passwd$
  Dim free          As Double
  Dim util          As Double
  Dim total         As Double
  Dim freeErrorCode As Long
  Dim freeErrorMsg  As String
  Dim utilErrorCode As Long
  Dim utilErrorMsg  As String
  Dim RetVal        As Long
  Dim label         As String
  Dim num           As Long
  Dim ServName      As String
  Dim dbs           As String
  Dim db            As String
  Dim J             As Long
  Dim ErrorCode     As Long
  Dim ErrorMsg      As String
  Dim	K             As Long
  Dim oXML          As Object
  Dim oRowNL        As Object
   Dim strAuthErr  
	
	On error Resume next
	free = 0
	util = 0
	total = 0

	passwd = ""
	UserName = UName
	For I = 1 To g_objcnt
      
		' Get the database names.
		resname = "SQLT_DatabaseF = #" & g_objs(1).ObjId & ":" & g_objs(1).FullObj
		ServName = g_objs(I).ServName
		label = "sql$" & g_objs(I).ServName
		If (UserName <> "") Then
			RetVal = GetContextEx ("label", label, "sub-label", UserName, "val1", passwd)
		End If 
		If UserName <> "" And passwd = "" Then
			strAuthErr = "Warning - Unable to retrieve a password for" 
			strAuthErr = strAuthErr & "SQL login " & UserName & ", so attempting to use Windows" 
			strAuthErr = strAuthErr & "authentication."
			MSActions PRM_KSERR, "SQL authentication failed for @" & g_objs(I).ServName, AKPID, resname, strAuthErr
		    UserName = ""
		End If 
		freeErrorCode = 0

              ' ENG178971 - Only run rest of iteration if node is active
            If IOwnNode(ServName) Then
              
		        'If (CompVal(version, "6.0") = 2) Then		
			        GetDBName3 ServName, UserName, passwd, ErrorCode, ErrorMsg, dbs		
			        num = ItemCount(dbs, ",")
			        num = num - 1			
		        'Else
     			'        GetDbName4 ServName, passwd, ErrorCode, ErrorMsg, dbs				
     			'        Set oXML = CreateObject("MSXML.DomDocument")
     			'        oXML.loadXML dbs

     			        'ENG232340 - Following line is added to retain the whitespace characters inside the database name.
     			'        oXML.preserveWhiteSpace = True

     			'        Set oRowNL = oXML.getElementsByTagName("DATABASE")
     			'        num = oRowNL.length
  			        
		        'End If
           If (ErrorCode <0 Or Err.Number < 0 )Then
	                If (Err.Number < 0) Then
	                	strServer = " Server not available @" & ServName
						CreateEvent PRM_KSERR, strServer, AKPID, resname, 0, "Unable to contact with server. Error Number: " & err.number, "", 0, False, False
	                End If
			        If ErrorCode = -1 Then
				        freeErrorCode = ErrorCode
				        utilErrorCode = 0
				        DynamicDataEvent resname, db, free, util, freeAgtMsg, utilAgtMsg, freeErrorCode, ErrorMsg, utilErrorCode, ErrorMsg, ServName, ServName & db, g_objs(I).FullObj
			        End If
		      End If  
	          If (ErrorCode >=0 Or Err.Number >=0 )Then
			        For J = 1 To num
				        freeErrorCode = 0		
				        'If (CompVal(version, "6.0") = 2) Then				
					        db = Item$(dbs, J,, ",")	
				        'Else 
					    '    db = oRowNL.Item(J-1).Text
				        'End If
				        For K = 1 To ExcludeItems
					        If StrComp(db, Item$(EXCLUDE, K,, ","), 1) = 0 Then GoTo SkipThisDb
				        Next K
				        
				        For K1 = 1 To ExcludeItems
					    	Dim dbSpace As string
						    dbSpace = Item$(EXCLUDE, K1,, ",")
						    qtrace "Data base " & dbSpace
  	    				If db Like(dbSpace) Then Goto SkipThisDb 
	        			Next K1
				        'If db Like(EXCLUDE) Then GoTo SkipThisDb
	                    isError =false
				        GetLogSpaceAvailValue3 ServName, passwd, db, total , util , freeAgtMsg , freeErrorCode, freeErrorMsg, free
				        If(isError=false)Then
					        utilErrorCode = 0
					        utilAgtMsg = freeAgtMsg
					        resname = "SQLT_DatabaseF = #" & g_objs(I).ObjId & ":" & g_objs(I).FullObj
					        DynamicDataEvent resname, db, free, util, freeAgtMsg, utilAgtMsg, freeErrorCode, freeErrorMsg, utilErrorCode, utilErrorMsg, ServName, ServName & db, g_objs(I).FullObj
				        End If
	                SkipThisDb:
			        Next J
			    End If  ' If IOwnNode(ServName) Then 
		        
				Set oXML = Nothing
     			Set oRowNL = Nothing
              End If
	Next I
	
	Err.Clear
End Sub

Function MyGetProgID (progid As String) As String
  
  Dim strVersion As String

  MCVersion "netiqmc.exe", strVersion
  MyGetProgID = MCGetMOID (progid,AppManID)   
End Function

Sub Main2()
  Dim longm          As String
  Dim freeAgtMsg     As String
  Dim utilAgtMsg     As String
  Dim eventmsg       As String
  Dim resname        As String
  Dim I              As Long
  Dim numdb          As Long
  Dim free           As Double
  Dim util           As Double
  Dim total          As Double
  Dim freeErrorCode  As Long
  Dim freeErrorMsg   As String
  Dim utilErrorCode  As Long
  Dim utilErrorMsg   As String
  Dim RetVal         As Long
  Dim label          As String
  Dim progid         As String
  Dim passwd$    
  Dim strSQLServer
  Dim strAuthErr    

	If SQLT_DatabaseObj <> "" Then
		If Instr(SQLT_DatabaseObj, ":") > 0 Then
			strSQLServer = Item$(SQLT_DatabaseObj, 2,,":")
		Else
			strSQLServer = SQLT_DatabaseObj
		End If
	Else
		strSQLServer = Item$(SQLT_DatabaseF, 2,, ":") ' We always drop on an object at least!
	End If

	resname = "SQLT_Server = SQL Server:" & strSQLServer

	version = ""
	MCVersion "qsqla.dll", version

	If IterationCount() = 1 Then
		progid = MyGetProgId("NetiQAgent.SQL")
		Set SQL = CreateObject(progid)
		Set Space =  SQL.Space
		g_strResname = resname	
		g_blnUseFailoverAPI = UseClusterFailoverAPI
	End If
	
	dynamicDb = False
	
	If ((DYNAMIC = "y") And (SQLT_DatabaseF <> "")) Then
		dynamicDb = True
	End If
		
	If dynamicDb = False Then	
		' Parse the obj list
		g_objcnt = ItemCount(SQLT_DatabaseObj, "~")
		ReDim Preserve g_objs(g_objcnt+1)
		ParseObj 2, 4, 5, SQLT_DatabaseObj
	Else
		' Parse the obj list
		g_objcnt = ItemCount(SQLT_DatabaseF, "~")
		ReDim Preserve g_objs(g_objcnt+1)
		ParseObj 2, 3, 4, SQLT_DatabaseF
	End If

	If EXCLUDE = "" Then
		ExcludeItems = 0
	Else
		ExcludeItems = ItemCount(EXCLUDE, ",")
	End If

	If dynamicDb = True Then
		DoDynamic 
		Exit Sub
	End If

	passwd = ""
	UserName = UName

	For I = 1 To g_objcnt
		If IOwnNode(g_objs(I).ServName) Then

			resname = "SQLT_DatabaseObj = #" & g_objs(I).ObjId & ":" & g_objs(I).FullObj

			label = "sql$" & g_objs(I).ServName
			If (UserName <> "") Then
				RetVal = GetContextEx ("label", label, "sub-label", UserName, "val1", passwd)
			End If 
			If UserName <> "" And passwd = "" Then
				strAuthErr = "Warning - Unable to retrieve a password for" 
				strAuthErr = strAuthErr & "SQL login " & UserName & ", so attempting to use Windows" 
				strAuthErr = strAuthErr & "authentication."
				MSActions PRM_KSERR, "SQL authentication failed for @" & g_objs(I).ServName, AKPID, resname, strAuthErr
			    UserName = ""
			End If 
	        
	        For K = 1 To ExcludeItems
		        If StrComp(g_objs(I).ObjName, Item$(EXCLUDE, K,, ","), 1) = 0 Then bExcludeDb = true
	        Next K
	        
	        For K1 = 1 To ExcludeItems
				Dim dbSpace As string
				dbSpace = Item$(EXCLUDE, K1,, ",")
				qtrace "Data base " & dbSpace
				If g_objs(I).ObjName Like(dbSpace) Then bExcludeDb = true 
			Next K1  
			
	        'If g_objs(I).ObjName Like(EXCLUDE) Then bExcludeDb = true
	        If bExcludeDb = false Then
	            isError=false
				GetLogSpaceAvailValue3 g_objs(I).ServName, passwd, g_objs(I).ObjName, total , util , freeAgtMsg , freeErrorCode, freeErrorMsg, free
				If(isError=false)Then
					utilErrorCode = 0
					utilAgtMsg = freeAgtMsg
					DataEvent resname, free, util, freeAgtMsg, utilAgtMsg, freeErrorCode, freeErrorMsg, utilErrorCode, utilErrorMsg, I
				End If
				
			Else
				bExcludeDb = false
			End If

		End If
	Next I
	
End Sub

Sub Main()
  Dim resname           As string
  Dim strDetailMessage  As string
      
	bHighSpaceEvent = False
	bLowSpaceEvent = False

  Main2

	Erase g_DynamicObjs
	Erase g_objs
	strDynamicLegendXML = ""	
	strDynamicFullObj = ""	    
End Sub
]]>
</Script>
</ScriptDef>

