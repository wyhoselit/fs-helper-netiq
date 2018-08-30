<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>SQL_NearMaxConnect</Name>
  <Desc>Monitors SQL Server opened connection usage.</Desc>
  <Version>
    <AppManID>9.18.0827.091</AppManID>
    <KSVerID>1.1</KSVerID>
  </Version>
  <NeedPWD>1</NeedPWD>
  <AdminOnly>0</AdminOnly>
  <UnixOnly>0</UnixOnly>
  <DataSrcID>0</DataSrcID>
  <Platform>-1</Platform>
  <OptionExplicit>0</OptionExplicit>
</KSID>

<ObjType fullpath="1" dropfolderlist="0" styleversion="3">
  <Type name="SQLT_Server">
    <Detail2>1</Detail2>
  </Type>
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
  <Desc>Monitors the percentage of user connections that are currently in use. The current number of connections being used is compared to the maximum number of connections allowed for a server. If the number of used connections exceeds the threshold you set, an event is raised.</Desc>
  <Param name="DO_EVENT">
    <Desc>Raise event if used connections exceed threshold? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DO_DATA">
    <Desc>Collect data for number of connections used? (y/n)</Desc>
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
  <Param name="TH_CONN">
    <Desc>Threshold -- Maximum percentage of connections used</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>100</Max>
    <Value>95</Value>
    <Unit>%</Unit>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Severity">
    <Desc>Event severity when threshold exceeded</Desc>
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
  <Param name="cintTraceLevel">
    <Desc>TraceLevel</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>2</Max>
    <Value>1</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
</Parameter>

<ActionDef></ActionDef>

<AdvanceConfig></AdvanceConfig>

<ScriptDef>
  <Script language="VBScript">
<![CDATA[
'### Please do not remove the following comments.
'### Version string added by setQMLVersion.exe during build process.
'### Copyright (c) 2013 NetIQ Corporation. All rights reserved.
'### VERSION: 7.5.17.0

'###
'### Filename:  SQL_NearMaxConnect.qml
'### Branch:    main
'### $Revision: #1 $
'###

'### Please do not remove the following comments
'### Version string added by setqmlversion.pl script during build process
'### VERSION:  N/A.3012
Const conKSName			   = "SQL_NearMaxConnect"	'Note: This constant is used primarily for Analysis Center identification of data streams from this KS.  Refer to the KS development documentation before changing.
Const conApplicationName   = "SQL"					'Note: This constant is used primarily for Analysis Center identification of data streams from this KS.  Refer to the KS development documentation before changing.
Const conACType			   = "SQL General"
Const FAILURE_EVENT_SEVERITY    = 5     ' event severity for complete failure
Const MIN_MO_VER_FOR_FAILOVER 	= "7.5.1.0"
Const cstKSShortName 		= "NearMaxConnect"

Dim SQL
Dim objDynamicLegend
Dim version
Dim g_objs()
Dim g_objcnt
Dim NL
Dim FullObj
Private varResName
Private g_blnUseFailoverAPI

Class ObjStruct
	Public FullObj
	Public ServName
	Public ObjName
	Public ObjId
	Public V
End Class

Sub GetOSDetails(ByRef nOSMajor, _
               Byref nOSMinor)                 
           
	NQTrace "GetOSDetails: Start"
    Dim strShortMsg 
    Dim strDetailMessage 
    Dim longmsg
    Dim strProgID
    Dim objNT
    Dim rc, OSMajorVer, OSMinorVer, BuildNum, PlatformId, CSDVer, SPMajorVer, SPMinorVer, SuiteMask, ProductType, Reserved
            
    On Error Resume Next
    Err.Clear      
    strProgID	= MyGetProgID("NetIQAgent.NT")
	  Set objNT = CreateObject(strProgID) 
	  If Err.Number <> 0 Then
		  strShortMsg = "Unable to initiate NT object"
		  strDetailMessage = "Unable to use COM object NetIQAgent.NT. Error was:" & vbCrlf & vbCrlf & Err.Description
	  	  NQExt.CreateEvent PRM_KSERR, strShortMsg, AKPID, varResName, 0, strDetailMessage, "", 0, False, False	  	 
		  Err.Clear
		  On Error goto 0
		  Exit Sub
	  End If	
		     
    rc = objNT.OSVersionInfo(OSMajorVer, OSMinorVer, BuildNum, PlatformId, CSDVer, SPMajorVer, SPMinorVer, SuiteMask, ProductType, Reserved, longmsg)
    If rc <> 0 Or Err.Number <> 0 Then            
          strShortMsg = "Error - Failed to get OS version information"          
          strDetailMessage = "An error occurred while attempting to get OS version information on this Windows computer." & vbCrlf & vbCrlf & _
                            "Agent computer " & NQExt.GetMachName() & " is not running a supported version of Microsoft " & vbCrlf & _
                            "Windows, or the AppManager for Windows managed object is not installed on this " & vbCrlf & _
                            "agent computer." & vbCrlf & vbCrlf & Err.Description
			NQExt.CreateEvent PRM_KSERR, strShortMsg, AKPID, varResName, 0, strDetailMessage, "", 0, False, False 
			On Error goto 0
			Set objNT = Nothing
		  	Exit Sub                                                     
    End If
    On Error Goto 0
                   
    ' Set values to return
    nOSMajor = CInt(OSMajorVer)
    nOSMinor = CInt(OSMinorVer) 
    
	NQTrace "GetOSDetails: nOSMajor: " & nOSMajor '6
	NQTrace "GetOSDetails: nOSMinor: " & nOSMinor '3
	 
    Set  objNT = Nothing                          
End Sub

Function UseClusterFailoverAPI()

	NQTrace "UseClusterFailoverAPI: Start"
    Dim osmajorVer 
    Dim osminorVer 
    Dim strMOVersion 
    Dim strShortMsg 
    Dim strDetailMessage 
    
    UseClusterFailoverAPI = False
    
    GetOSDetails osmajorVer, osminorVer     
    
    If (osmajorVer > 6 Or (osmajorVer  = 6 And osminorVer >= 2)) Then 
            If (CompVal(version, MIN_MO_VER_FOR_FAILOVER) = 2) Then                            
                strShortMsg = "Backlevel managed object not supported for this knowledge script."         
            	  strDetailMessage = "This version of " & cstKSShortName & " job cannot be run against a " & vbCrlf & _
                           "SQL virtual server on Microsoft Windows Server 2012 and above unless the agent computer is running " & vbCrlf & _
                           "version " & MIN_MO_VER_FOR_FAILOVER & " or later of AppManager for Microsoft SQL Server. Agent computer " & vbCrlf & _
                           NQExt.GetMachName() & " is running version " & version & "."
                NQExt.CreateEvent PRM_KSERR, strShortMsg, AKPID, varResName , 0, strDetailMessage, "", 0, False, False 
                NQEXT.AbortScript ,,, vbFalse                                 
            Else
				NQTrace "UseClusterFailoverAPI: True"
                UseClusterFailoverAPI = True
            End If  
    End If                      

End Function

Function BuildDynamicLegend( _
  strStaticDescription, _
  strDynamicDescription, _
  strOriginKsName, _
  strApplication, _
  strObjectTypeAndName, _
  strUnits, _
  strFullPath, _
  strFullPathDelimiter)

				NQTrace "BuildDynamicLegend: Start"
  Dim strDynamicLegendXML
  Dim strVersion

  Set objDynamicLegend = Nothing
  strDynamicLegendXML = ""
  
  Nqext.MCVersion "NQACUtil.dll", strVersion
  
  If (strVersion <> "") Then
	    Set objDynamicLegend = CreateObject("NQACUtil.NQDynamicLegend")
	    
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

  BuildDynamicLegend = strDynamicLegendXML

End Function

' Extract server name, object name and object id
Sub ParseObj( _
  ServNum,  _
  ObjNum,   _
  ObjIdNum)
	Dim I


	NQTrace "ParseObj: Start"
	FullObj = SQLT_Server
	
	NQTrace "ParseObj: FullObj=" & FullObj 'SQL Server:VM89N010:165
	
	For I = 1 To g_objcnt
		Set m_objStruct = new ObjStruct
		Set g_objs(I) = m_objStruct
		g_objs(I).FullObj = NQExt.Item(SQLT_Server, I, ",")
		NQTrace "g_objs("& I &").FullObj: " & g_objs(I).FullObj
		'SQL Server:VM89N010:165
		g_objs(I).ServName = NQExt.Item(g_objs(I).FullObj, ServNum, ":")
		NQTrace "g_objs("& I &").ServNum: " & g_objs(I).ServNum
		g_objs(I).ObjName = NQExt.Item(g_objs(I).FullObj, ObjNum, ":")
		NQTrace "g_objs("& I &").ObjName: " & g_objs(I).ObjName
		g_objs(I).ObjId = NQExt.Item(g_objs(I).FullObj, ObjIdNum, ":")
		NQTrace "g_objs("& I &").ObjId: " & g_objs(I).ObjId
		g_objs(I).V = NQExt.Item(Detail_2, I, ",")
		NQTrace "g_objs("& I &").V: " & g_objs(I).V
	Next

End Sub

Function IAmCluster()

	NQTrace "IAmCluster: Start"
	If g_blnUseFailoverAPI Then 
	
		NQTrace "IAmCluster:  SQL.IsClusterMachine " &  SQL.IsClusterMachine 'False
	
		IAmCluster = SQL.IsClusterMachine
	Else 
		Dim objDummy
		On Error Resume Next
		Set objDummy = CreateObject("MSCluster.Cluster")
		
		NQTrace "IAmCluster:  obj is present even in non cluster machine " 
		
		IAmCluster = Err.Number=0	'obj is present even in non cluster machine
		Set objDummy = Nothing
		Err.clear	
		On Error goto 0		
	End If 	
End Function
	
Function GetOwnerNode( _
  Byval objCluster,  _
  strGroup)
  
		NQTrace "GetOwnerNode: Start" 
	Dim objGroup
	Dim strName
	
	On Error Resume Next
	Set objGroup = objCluster.ResourceGroups.Item(strGroup).OwnerNode
	strName = objGroup.Name
	NQTrace "GetOwnerNode: " & GetOwnerNode
	GetOwnerNode = strName
	Set objGroup = Nothing
	On Error goto 0
End Function

Sub GetVirtualServers( _
  Byval strMe, _
  byref strNodes)
  
		NQTrace "GetVirtualServers: Start" 
	Dim objCluster
	Dim objGroup
	Dim strGroup
	Dim strOwner
	Dim objRes
	Dim objProp
	Dim objROProp
	
	On Error Resume Next
	Set objCluster = createobject("MSCluster.Cluster")
	
	If Err.Number <> 0 Then
		DoEvent PRM_KSERR, "Unable to initiate MS Cluster object", "AKP_NULL", "", _
			"Unable to use COM object MSCluster.Cluster. Error was:" & vbCrlf & vbCrlf & Err.Description
		Err.Clear
		On Error goto 0
		Exit Sub
	End If
	
		NQTrace "GetVirtualServers: objCluster.Open" 
	objCluster.Open ""
	
	If Err.Number <> 0 Then
		'DoEvent PRM_KSERR, "Unable to connect to the cluster", "AKP_NULL", "", _
		'	"Could not open a connection to the local cluster. The error was:" & vbCrlf & vbCrlf & Err.Description
		Err.Clear
		On Error goto 0
		Exit Sub
	End If
	
	For Each objGroup In objCluster.ResourceGroups
		strGroup = objGroup.Name
		strOwner = GetOwnerNode(objCluster, strGroup)
		NQTrace "GetVirtualServers: 'QT " & "Owner of Group: " & strGroup & " Is " & strOwner & ", I am: " & strMe
		
		
		If UCase(strOwner) = UCase(strMe) Then	' If this nodes owns the group...
			'QT "So I am the owner"
			
			For Each objRes In objGroup.Resources
				'QT "Res: " & objRes.Name
				NQTrace "GetVirtualServers: objGroup.Resources Res:" &  objRes.Name & "objRes.TypeName: " & objRes.TypeName
				If UCase(objRes.TypeName) = "NETWORK NAME" Then

					For Each objProp In objRes.PrivateProperties
						
						NQTrace "GetVirtualServers: objRes.PrivateProperties:" &  objProp.Name & "objProp.Value: " & objProp.Value
						If UCase(objProp.Name) = "NAME" Then
							'QT "Prop: " & objProp.Name & " - " & objProp.Value
							strNodes = strNodes & "," & objProp.Value
						End If
						
					Next
				
				End If
						
			Next
			
		End If
		
	Next

	Set objCluster = Nothing
	Set objGroup = Nothing
	Set objRes = Nothing
	Set objProp = Nothing
	Set objROProp = Nothing
End Sub

Function GetVSNodes()
	Dim bRet
	Dim strNodes
	Dim strMe
	Dim prodType, agentVer, installDir

	NQTrace "GetVSNodes: Start"
	NQExt.GetAgentInfo prodType, agentVer, installDir
	
	NQTrace "GetVSNodes: agentVer="& agentVer  '9.2.0.569
	
	If CompVal(agentVer, "7.0.25142") = 2 Then
		strMe = NQExt.GetMachName()
	Else
		strMe = NQExt.GetFullMachName()
	End If
	strNodes = strMe
	
	NQTrace "GetVSNodes: strMe="& strMe 'VM89N010
	If IAmCluster Then
		If g_blnUseFailoverAPI Then 
			Dim strErrorMsg
			Dim strSQLServers
			strErrorMsg = SQL.GetSQLVirtualServers(strMe, strSQLServers)
			If strErrorMsg <> "" Then 
				Dim strShortMsg				
				strShortMsg = "Failed to retrieve list of SQL virtual servers details"				
				NQExt.CreateEvent PRM_KSERR, strShortMsg, AKPID, varResName , 0, strErrorMsg, "", 0, False, False 
			End If
			
		   NQTrace "GetVSNodes: g_blnUseFailoverAPI=true "& strMe & strSQLServers
	
			strNodes = strMe & strSQLServers			
		Else	
			GetVirtualServers strMe, strNodes
		End If
	End If
	
		   NQTrace "GetVSNodes: strNodes "& strNodes 'VM89N010
	GetVSNodes = strNodes		
End Function

Function IOwnNode( _
	Byval strNode)

		   NQTrace "IOwnNode: Start " 
	Dim strServer
	Dim strNodes
	Dim I
	Dim bFound
	Dim strSrv
	Dim lngRet
	Dim strIP
		
	bFound = False
	
	NQTrace "IOwnNode: strNode=" & strNode 'VM89N010
	If Instr(strNode, "\") > 0 Then
		strServer = NQExt.Item(strNode, 1, "\")
	Else
		strServer = strNode
	End If
	
	NQTrace "IOwnNode: strServer=" & strServer 'VM89N010
	strNodes = GetVSNodes()
	'QT "Checking VSNode: " & strServer & " against: " & strNodes
	
	NQTrace "IOwnNode: strNodes " & strNodes
	If strNodes = "" Then Exit Function
	
	For I = 1 To NQExt.ItemCount(strNodes, ",")
		strSrv = UCase(NQExt.Item(strNodes, I, ","))

	NQTrace "IOwnNode: strSrv " & strSrv
		If IsNumeric( NQExt.Item(strSrv, 1,".") ) Then ' IP Address
		lngRet = NQWinExt.nqGetIPAddr(strSrv, strIP)
			
			If instr(strIP, strServer) > 0 Then
				bFound = True
				Exit For
			End If

	Else  ' Qualified domain like machine.something.domain.com

			strServer = NQExt.Item(strServer, 1,".")

		If strSrv = UCase(strServer) Then
				bFound = True
				Exit For
			End If
		
		End If
		
	Next	
	
	NQTrace "IOwnNode: bFound " & bFound 'True
	IOwnNode = bFound
End Function

' Is the SQL Server 7.x? or higher the reason we cannot sure servversion is coz that function is needs login details tt Eng79263
Function IsSQL7(I)
	NQTrace "IsSQL7: g_objs(I).V " & g_objs(I).V
	If (CLng(Left(g_objs(I).V,(InStr(1, g_objs(I).V, ".") - 1))) <= CLng(6)) Then
		IsSQL7 = False
	Else
		IsSQL7 = True
	End If

End Function

' Turn on QTrace debugging on KS level
Sub NQTrace(strMessage)
	Dim  gstrResourceName
      gstrResourceName = "NT_MachineFolder = " & NT_MachineFolder
      
  If cintTraceLevel > 0 Then
              NQExt.QTrace "PICRD_SQL_NearMaxConnect - " & strMessage 
     If cintTraceLevel > 1 Then 
		eventMsgShort = "FSRD: "& strMessage
		NQExt.CreateEvent 40, eventMsgShort, AKPID, gstrResourceName, 0.0, eventMsgShort & vbCrlf & "--------" & vbCrlf & settingList, "", 0, 0
	 End If
	
  End If
End Sub

Function CompVal( _
  Str1, _
  Str2)
  	NQTrace "CompVal: Str1=" & Str1 & ";Str2=" & Str2
	Dim item1
	Dim item2
	Dim nCount1
	Dim nCount2
	Dim i
	nCount1 = NQExt.ItemCount(Str1, ".")
	nCount2 = NQExt.ItemCount(Str2, ".")

	CompVal = 0
	i = 1
	While (i <= nCount1 Or i <= nCount2)
		If (i > nCount1) Then
			item1 = "0"
		Else
			item1 = NQExt.Item(Str1,i,".")
		End If
		If (i > nCount2) Then
			item2 = "0"
		Else
			item2 = NQExt.Item(Str2,i,".")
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

' Send data and event
Sub DataEvent(      _
  resname,        _
  CurConn,        _ 
  MaxConn,        _ 
  CurErrorCode,   _ 
  CurstrErrorMsg, _ 
  MaxErrorCode,   _
  MaxstrErrorMsg, _
  streamid)


  	NQTrace "DataEvent: resname=" & resname & ";streamid=" & streamid
  	
	Dim detailmsg
	Dim used
	Dim ManagedBySql

	ManagedBySql = False

	If (CurErrorCode < 0) Then
		CurConn = -1
		MaxConn = -1
		used = -1
		NQExt.MSActions Severity, "Failed to get # of current connections @" & g_objs(streamid).ServName, AKPID, resname, CurstrErrorMsg
		Exit Sub
	End If

	If (MaxErrorCode < 0) Then
		MaxConn = -1
		used = -1
		NQExt.MSActions Severity, "Failed to get # of max connections @" & g_objs(streamid).ServName, AKPID, resname, MaxstrErrorMsg
		Exit Sub
	End If

	If (IsSQL7(streamid) = True) Then
		If MaxConn = 0 Then
			ManagedBySql = True
			used = 0
		Else
			used = (CurConn/MaxConn) * 100
		End If
	End If

	If (DO_EVENT = "y") Then
		If (used > TH_CONN) Then
			Dim TempUsed
			If used <> 0 Then
				TempUsed = used / 100
			End If

	    	detailmsg = "The current number of used connections is " & CStr(CurConn) & NL & "The configured SQL Server max user connections is " & _
						CStr(MaxConn) & NL & "The percentage used is " & FormatPercent(used/100,2) & _
						"; >TH = " & CStr(TH_CONN) & NL & "Use sp_configure to reconfigure the max user connection, if needed." 	'Darrell Mod (Format statement)

  	NQTrace "DataEvent: resname=" & resname 
  	NQTrace "g_objs(streamid).ServName="& g_objs(streamid).ServName & ";detailmsg=" & detailmsg
  	
	    	NQExt.MSActions Severity, "User Connections Usage High @" & g_objs(streamid).ServName, AKPID, resname, detailmsg
		End If
	End If

  If (DO_DATA = "y") Then
		If (ManagedBySql = True) Then
			detaildata = BuildXMLNoPct(cstr(curconn), cstr(maxconn))
		Else
			Dim TempUsed1
			If used <> 0 Then
				TempUsed1 = used / 100
			End If
			Dim strCurConn
			Dim strMaxConn
			Dim strPctConnUsed
			Dim strDetailXML
			strCurConn = CStr(CurConn)
			strMaxConn = CStr(MaxConn)
			strPctConnUsed = cstr(FormatPercent(TempUsed1, 0))
			detaildata = BuildXML(strCurConn, strMaxConn, strPctConnUsed)
		End If
		Dim strDynamicLegendXML
		Dim strLegend
		Dim strXMLSchema
		
		strLegend = "User Connection Utilization^^% @" & g_objs(streamid).ServName
		
		strDynamicLegendXML = BuildDynamicLegend( _
		   "% User Connection Utilization", g_objs(streamid).ServName, "SQL_NearMaxConnect", _
		   "SQL", "SQLT_Server = SQL Server:" & g_objs(streamid).ServName, "%", g_objs(streamid).FullObj, ":")
		
		NQExt.CreateData g_objs(streamid).ServName, strLegend, strDynamicLegendXML, resname, used, detaildata,0
		
	End If
End Sub

Function BuildXMLNoPct( _
  CurrConnections, _
  MaxConnections)
  
  Dim detailXML

  On Error Resume Next

  detailXML = detailXML & "<?xml version='1.0'?>" 
  detailXML = detailXML & "<APPMANAGER>"
  detailXML = detailXML & "<EVENTDETAIL>"
  detailXML = detailXML & "<TABLE NAME="""" UUID="""">"                                     
	detailXML = detailXML & "<EXTENDEDNAME>Near Max Connection Details</EXTENDEDNAME>"
	detailXML = detailXML & "<CDEF>"                                                         
  detailXML = detailXML & "<CURRCONN NAME=""Current Connections"" Type=""String""/>"
  detailXML = detailXML & "<MAXCONN NAME=""Maximum Connections"" Type=""String""/>"
  detailXML = detailXML & "</CDEF>"
  detailXML = detailXML & "<R>"    
  detailXML = detailXML & "<CURRCONN>" & CurrConnections & "</CURRCONN>"
  detailXML = detailXML & "<MAXCONN>" & MaxConnections & " (SQL Server self-configuring option.)</MAXCONN>"
  detailXML = detailXML & "</R>"
  detailXML = detailXML & "</TABLE>"
  detailXML = detailXML & "</EVENTDETAIL>"   
  detailXML = detailXML & "</APPMANAGER>"
  
    	NQTrace "BuildXMLNoPct: detailXML=" & detailXML 
    	
  BuildXMLNoPct = detailXML

End Function

Function BuildXML( _
  CurrConnections, _ 
  MaxConnections,  _
  PctConnectionsUsed)
  
  Dim detailXML

  On Error Resume Next

  detailXML = detailXML & "<?xml version='1.0'?>" 
  detailXML = detailXML & "<APPMANAGER>"
  detailXML = detailXML & "<EVENTDETAIL>"
  detailXML = detailXML & "<TABLE NAME="""" UUID="""">"                                     
	detailXML = detailXML & "<EXTENDEDNAME>Near Max Connection Details</EXTENDEDNAME>"
	detailXML = detailXML & "<CDEF>"                                                         
  detailXML = detailXML & "<CURRCONN NAME=""Current Connections"" Type=""String""/>"
  detailXML = detailXML & "<MAXCONN NAME=""Maximum Connections"" Type=""String""/>"
  detailXML = detailXML & "<USEDCONN NAME=""% Connections Used"" Type=""String""/>"    
  detailXML = detailXML & "</CDEF>"
  detailXML = detailXML & "<R>"    
  detailXML = detailXML & "<CURRCONN>" & CurrConnections & "</CURRCONN>"
  detailXML = detailXML & "<MAXCONN>" & MaxConnections & "</MAXCONN>"
  detailXML = detailXML & "<USEDCONN>" & PctConnectionsUsed & "</USEDCONN>"    
  detailXML = detailXML & "</R>"
  detailXML = detailXML & "</TABLE>"
  detailXML = detailXML & "</EVENTDETAIL>"   
  detailXML = detailXML & "</APPMANAGER>"
  
  NQTrace "BuildXML: detailXML=" & detailXML
  
  BuildXML = detailXML

End Function

Function MyGetProgID( _
  progid)
  
	Dim version

	NQExt.MCVersion "netiqmc.exe", version
	MyGetProgID = NQExt.MCGetMOID (progid,AppManID)

  NQTrace "MyGetProgID: progid=" & progid 'NetiQAgent.SQL
End Function

Sub Main2()
	Dim passwd
	Dim detailmsg
	Dim CurConn
	Dim MaxConn
	Dim resname
	Dim CurErrorCode
	Dim CurstrErrorMsg
	Dim MaxErrorCode
	Dim MaxstrErrorMsg
 	Dim AgtMsg
	Dim Legend
	Dim detaildata
	Dim RetVal
 	Dim UserName
	Dim label
	Dim I
	Dim ServName
	Dim progid
	Dim strSQLServer
	Dim strData1
	Dim strData2
	Dim strData3	
	Dim Row
	Dim strAuthErr
	NL = Chr(10)

  NQTrace "Main2: Start" 
  	'178197
	On Error Resume Next

      NQTrace "Main2 - Entering ..."

	 NQTrace "Main2: SQLT_Server:" & SQLT_Server
	
	If SQLT_Server <> "" Then
		If Instr(SQLT_Server, ":") > 0 Then
			strSQLServer = NQExt.Item(SQLT_Server, 2, ":")
		Else
			strSQLServer = SQLT_Server
		End If
	Else
		strSQLServer = NQExt.Item(SQLT_DatabaseObj, 2, ":") ' We always drop on an object at least!
	End If

	resname = "SQLT_Server = SQL Server:" & strSQLServer
		
      NQTrace "Main2: strSQLServer = " & strSQLServer 'VM89N010

  If (NQExt.IterationCount() = 1) Then
	    version = ""
	    NQExt.MCVersion "qsqla.dll", version
      
      'ENG235420 / ENG236722 - for loop added
	    For I = 1 To 5
		    If (version = "") Then
			    NQExt.NQSleep(40)
			    NQExt.MCVersion "qsqla.dll", version
			    NQTrace "Main2: sleep and find version = " & version
		    Else
			    Exit For
		    End If
	    Next
	
	    NQTrace "Main2: SQL MO version = " & version '7.5.17.0 

	    If (CompVal(version, "4.6") = 2) Then		
		    Dim eventMsg
		    eventMsg = "SQL_NearMaxConnect cannot run on the 4.3 or 5.0 version of the SQL module." & vbCrlf 
		    eventMsg = eventMsg &  "Please contact NetIQ Technical Services for assistance." 
		    NQExt.MCAbort resname, eventMsg, FAILURE_EVENT_SEVERITY, True, True		
	    End If
		
	    progid = MyGetProgId("NetiQAgent.SQL")
	    Set SQL = CreateObject(progid)

	    ' Parse the obj list
	    g_objcnt = NQExt.ItemCount(SQLT_Server, ",")
	    Redim Preserve g_objs(g_objcnt+1)
	    ParseObj 2, 2, 3
	    varResName = resname
	    
	    NQTrace "Main2: varResName = " & varResName  'SQLT_Server = SQL Server:VM89N010
	    
	    g_blnUseFailoverAPI = UseClusterFailoverAPI
  End If

	passwd = ""
	UserName = UName
	For I = 1 To g_objcnt
		resname = "SQLT_Server = #" & g_objs(I).ObjId & ":" & g_objs(I).FullObj
              NQTrace "Main2: Executing on SQL object -> " & resname 'SQLT_Server = #:SQL Server:VM89N010:165
              
		ServName = g_objs(I).ServName
              NQTrace "Main2: ServName = " & ServName 'VM89N010
		strData1 = ""
		strData2 = ""		
		strData3 = ""		
		If IOwnNode(ServName) Then
		    If UserName <> "" Then
				label = "sql$" & g_objs(I).ServName
																'sql$VM89N010 				'fileadmin
	            NQTrace "Main2: Calling GetContextEx for label = " & label & " UserName=" & UserName 
				RetVal = NQExt.GetContextEx ("label", label, "sub-label", UserName, "val1", passwd)
																    'False
	            NQTrace "Main2: GetContextEx returned RetVal = " & CBool(RetVal) & " (Not found if False)"
	            NQTrace "Main2:label = " & label	'sql$VM89N010
          End If 
          
	            NQTrace "Main2: Username = " & Username & "; Password= " & passwd
          			'Main2: Username = fileadmin; Password= G&zFk2}GCFBUQTPEAD
          			
			 If UserName <> "" And passwd = "" Then
            
              strAuthErr = "Warning - Unable to retrieve a password for" & NL
              strAuthErr = strAuthErr & "SQL login " & UserName & ", so attempting to use Windows" & NL
              strAuthErr = strAuthErr & "authentication." & NL
              NQExt.MSActions 14, "SQL authentication failed for " & ServName, AKPID, resname, strAuthErr
              UserName = ""
           End If

          
          Dim Query
              Dim agtMsgArray        
Query = "USE PIC_SRMWEB Select CAST(FILEPROPERTY('SRMWEB_DATA_1', 'SpaceUsed')AS int ) as SpaceUsed"
			NQTrace "FileGroup Query: " & Query

			
			Row = SQL.RunSqlValue3(ServName, UserName, passwd, True, Query, 0, "n", 0, "value", AgtMsg, MaxErrorCode, MaxstrErrorMsg, Legend)
          NQTrace "Main2: FileGroup: Row = " & Row 
          NQTrace "Main2: agtMsg = " & vbCrlf & "["& AgtMsg &"]"& vbCrlf & "===================="
NQTrace "Main2: Legend = " & vbCrlf & Legend & vbCrlf & "===================="
NQTrace "Main2: MaxErrorCode = " & vbCrlf & MaxErrorCode & vbCrlf & "===================="
NQTrace "Main2: MaxstrErrorMsg = " & vbCrlf & MaxstrErrorMsg & vbCrlf & "===================="
agtMsgArray = Split(AgtMsg, vblf)
NQTrace "Main2: UBound:agtMsgArray:" & UBound(agtMsgArray)

For Each line In agtMsgArray 
	NQTrace "Main2: line: <<" & line & ">>"
Next

'Query = "USE PIC_SRMWEB Select CAST(FILEPROPERTY('SRMWEB_DATA_1', 'SpaceUsed')AS int ) as SpaceUsed"
'				NQTrace "GetFileGroup: SpaceUsed Query: " & Query

'    			Set adoRec = SQL.RunSqlValue4(ServName, UserName, passwd, Query, 0, _
'								    "y", 0, "", varErrorCode, varErrorMessage)
'						    		    
'				NQTrace "GetFileGroup: TypeName(adoRec)" & Typename(adoRec)		   
'				NQTrace "GetFileGroup: Err.Number=" & Err.Number  
'				NQTrace "GetFileGroup: varErrorCode=" & varErrorCode
'				NQTrace	"GetFileGroup: varErrorMessage="&varErrorMessage
'				Do While NOT adoRec.Eof
'					NQTrace "GetFileGroup: SpaceUsed=" & adoRec("SpaceUsed")	
'					adoRec.MoveNext
'				Loop
'					'Close the connection and recordset objects to free up resources
'				adoRec.Close
'				Set adoRec=Nothing		
'
           Err.Clear
			NQTrace "FileGroup Query: " & Query
			

Query = "USE PIC_SRMWEB; Select CAST(FILEPROPERTY('SRMWEB_DATA_1', 'SpaceUsed')AS int ) as SpaceUsed"
	Row = SQL.RunSqlValue3(ServName, UserName, passwd, True, Query, 0, "y", 0, "value", AgtMsg, MaxErrorCode, MaxstrErrorMsg, Legend)
          NQTrace "Main2: FileGroup: Row = " & Row 
          NQTrace "Main2: agtMsg = " & vbCrlf &"["& AgtMsg &"]"& vbCrlf & "===================="
NQTrace "Main2: Legend = " & vbCrlf & Legend & vbCrlf & "===================="
NQTrace "Main2: MaxErrorCode = " & vbCrlf & MaxErrorCode & vbCrlf & "===================="
NQTrace "Main2: MaxstrErrorMsg = " & vbCrlf & MaxstrErrorMsg & vbCrlf & "===================="

agtMsgArray = Split(AgtMsg, vblf)
NQTrace "Main2: UBound:agtMsgArray:" & UBound(agtMsgArray)

For Each line In agtMsgArray 
	NQTrace "Main2: line: <<" & line & ">>"
Next
			
			If (IsSQL7(I) = True) Then
              NQTrace "Main2: For SQL 7 instance, calling RunSQLValue3 with ServName = " & ServName & ", UserName = " & UserName & "      "
              NQTrace "Main2:             passwd = " & passwd & "             "
               Query = "Select count(*) from master..sysprocesses where spid > 5"
              NQTrace "Main2: Query: " & Query
              
				Row = SQL.RunSqlValue3(ServName, UserName, passwd, True, Query , 0, "y", 1, "", AgtMsg, CurErrorCode, CurstrErrorMsg, Legend)
              NQTrace "Main2: RunSQLValue3 returned Row = " & Row & ", AgtMsg = "& vbCrlf & AgtMsg & vbCrlf &"==================="
              
              NQTrace "Main2: RunSQLValue3 returned Errorcode = " & CurErrorCode & ", ErrorMessage = " & CurstrErrorMsg & "            "
              
              
                              
                              
				For ix = 1 To len(AgtMsg)
					If isnumeric(mid(AgtMsg, ix, 1) ) Then
	   					strData1 = strData1 & mid(AgtMsg, ix, 1)
                        NQTrace "SQL_NearMaxConnect: strData1 = " & strData1 
					End If
				Next
				CurConn = strData1
			Else
                              NQTrace "Main2: For non-SQL 7 instance, calling RunSQLValue3 with ServName = " & ServName & ", UserName = " & UserName & "      "
                              NQTrace "Main2:             passwd = " & passwd & "             "
              Query = "select count(*) from master..sysprocesses where spid > 9"
              NQTrace "Query: " & Query


				Row = SQL.RunSqlValue3(ServName, UserName, passwd, True, Query , 0, "y", 1, "", AgtMsg, CurErrorCode, CurstrErrorMsg, Legend)
                              NQTrace "Main2: RunSQLValue3 returned Row = " & Row & ", AgtMsg = "& vbCrlf  & AgtMsg & vbCrlf & "================="
                              NQTrace "Main2: RunSQLValue3 returned Errorcode = " & CurErrorCode & ", ErrorMessage = " & CurstrErrorMsg & "            "
				For ix = 1 To len(AgtMsg)
					If isnumeric(mid(AgtMsg, ix, 1) ) Then
	   					strData2 = strData2 & mid(AgtMsg, ix, 1)
                          NQTrace "Main2: strData2 = " & strData2 
					End If
				Next
				CurConn = strData2
			End If
			Query = "select value from syscurconfigs where config = 103"
                      NQTrace "Main2: Calling RunSQLValue3 again to get value of config=103 from syscurconfigs                    "
			Row = SQL.RunSqlValue3(ServName, UserName, passwd, True, Query, 0, "n", 0, "value", AgtMsg, MaxErrorCode, MaxstrErrorMsg, Legend)
                      NQTrace "Main2: Second call to RunSQLValue3 returned Row = " & Row & ", AgtMsg = " & AgtMsg & "            "

	
			For ix = 1 To len(AgtMsg)
				If isnumeric(mid(AgtMsg, ix, 1) ) Then
					strData3 = strData3 & mid(AgtMsg, ix, 1)
				End If
			Next
			MaxConn = strData3
	
			DataEvent resname, CurConn, MaxConn, CurErrorCode, CurstrErrorMsg, MaxErrorCode, MaxstrErrorMsg, I
		End If
	Next

      NQTrace "Main2: Main2 - Exiting ... "
	'178197
	On Error goto 0

End Sub

Sub Main()
	Dim strDetailMessage
	
  On Error Resume Next
   NQTrace "Main: Start"
  
  Main2
  If (Err.Number <> 0) Then
     strDetailMessage = Err.Description
  
     NQExt.CreateEvent 5, "Internal error", AKPID, strResName, 0, strDetailMessage, "", 0, False, False
  End If
  
  Set objDynamicLegend = Nothing
End Sub


]]>
</Script>
</ScriptDef>

