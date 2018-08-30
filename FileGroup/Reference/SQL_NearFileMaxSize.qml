<KSID>
  <Type>Regular</Type>
  <Name>SQL_NearFileMaxSize</Name>
  <Desc>Monitors the size of all SQL Server database files. </Desc>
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

<ObjType fullpath="1" dropfolderlist="0" styleversion="3">
  <Type name="SQLT_DBFileF"></Type>
  <Type name="SQLT_DBFileObj">
    <Detail1>1</Detail1>
  </Type>
</ObjType>

<Schedule>
  <Default type="interval" runmode="sched">
    <Interval>
      <Hour>0</Hour>
      <Minute>0</Minute>
      <Second>86400</Second>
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
  <Desc>Monitors the size of all SQL Server database files. You can set thresholds for a maximum file size and for a maximum percentage of the allowed file size that a database file can reach. If the size of any file exceeds the threshold you set, an event is raised.</Desc>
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
    <Desc>Raise event if file size exceeds threshold? (y/n)</Desc>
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
    <Desc>Collect data for database file size? (y/n)</Desc>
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
  <Param name="TH_SIZE">
    <Desc>Threshold -- Maximum database file size</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Value>500</Value>
    <Unit>MB</Unit>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="TH_TOMAX">
    <Desc>Threshold -- Maximum percentage of allowed size</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>100</Max>
    <Value>90</Value>
    <Unit> %</Unit>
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
</Parameter>

<ActionDef></ActionDef>

<AdvanceConfig></AdvanceConfig>

<ScriptDef>
  <Script language="BasicScript">
<![CDATA[
'### Please do not remove the following comments.
'### Version string added by setQMLVersion.exe during build process.
'### Copyright (c) 2013 NetIQ Corporation. All rights reserved.
'### VERSION: 7.5.17.0

'###
'### Filename:  SQL_NearFileMaxSize.qml
'### Branch:    main
'### $Revision: #1 $
'###
Const PRM_KSERR = 35	' Needs to be a user setting, but for now...
Const conKSName			   = "SQL_NearFileMaxSize"	'Note: This constant is used primarily for Analysis Center identification of data streams from this KS.  Refer to the KS development documentation before changing.
Const conApplicationName   = "SQL"					'Note: This constant is used primarily for Analysis Center identification of data streams from this KS.  Refer to the KS development documentation before changing.
Const conACType			   = "SQL General"
Const FAILURE_EVENT_SEVERITY    = 5     ' event severity for complete failure
Const MIN_MO_VER_FOR_FAILOVER = "7.5.1.0"
Const cstKSShortName = "NearFileMaxSize"

Dim SQL                As Object
Dim SSPACE             As Object
Dim version            As String
Dim HowMany            As Long
Dim ExcludeItems       As Long
Dim dynamicDbf         As Boolean
Dim FullObj            As String
Dim strDynamicFullObj  As String
Dim UserName   As String
Private g_blnUseFailoverAPI As Boolean
Private g_strResname As String


Const NL = Chr$(10)

' MO ErrorCode defines
Const MO_ERROR = -1
Const MO_FILE_GROW_UNLIMITED = -5

Type OBJS_STRUCT
	ServName  As String
	ObjName   As String
	ObjId     As String
	FullObj   As String
	DbName    As String
End Type

Private g_objs()           As OBJS_STRUCT
Dim g_objcnt               As Long
Private g_DynamicObjs()    As OBJS_STRUCT
Dim g_DynamicObjCnt        As Long
Private objDynamicLegend   As Object

Function BuildDynamicLegend( _
  Byval strStaticDescription   As String, _
  Byval strDynamicDescription  As String, _
  Byval strOriginKsName        As String, _
  Byval strApplication         As String, _
  Byval strObjectTypeAndName   As String, _
  Byval strUnits               As String, _
  Byval strFullPath            As String, _
  Byval strFullPathDelimiter   As string) As String

  Dim strDynamicLegendXML   As String
  Dim strVersion            As String

  Set objDynamicLegend = Nothing
  strDynamicLegendXML = ""
  
  MCVersion "NQACUtil.dll", strVersion
  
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
  ServNum   As Long, _
  ObjNum    As Long, _
  ObjIdNum  As Long, _ 
  Objtype   As String)
  
	Dim I          As Long
	Dim detailmsg  As String
      Dim fullobj    As String

      Redim Preserve g_objs(g_objcnt+1)
      
	On Error Goto ERROUT 
	
	For I = 1 To g_objcnt
              If(dynamicDbf = False) Then
                      If (Objtype = "...") Then
                              fullobj = MCGetVirDataItem("SQLT_DBFileObj", I)
                      Else
                              fullobj = Item$(SQLT_DBFileObj, I,, ",")
                      End If
              Else
                      If (Objtype = "...") Then
                              fullobj = MCGetVirDataItem("SQLT_DBFileF", I)
                      Else
                              fullobj = Item$(SQLT_DBFileF, I,, ",")
                      End If
              End If		
		g_objs(I).FullObj = fullobj
		g_objs(I).ServName = Item$(g_objs(I).FullObj, ServNum,, ":")
		g_objs(I).ObjName = Item$(g_objs(I).FullObj, ObjNum,, ":")
		g_objs(I).ObjId = Item$(g_objs(I).FullObj, ObjIdNum,, ":")
		g_objs(I).DbName = Item$(Detail_1, I,, ",") 
	Next I
	Exit Sub
ERROUT:
	' GUI bug. No object yet.  Raise event on NT machine, by default.
	detailmsg = "Failed to parse object and detail list.  SQLT_DBFileObj=" & SQLT_DBFileObj & _
			", Detail_1=" & Detail_1 & ", g_objcnt=" & g_objcnt
	MCAbort "", detailmsg
End Sub

' Extract server name, object name and object id
Sub DynamicParseObj( _
  ServNum   As Long, _
  ObjNum    As Long, _
  ObjIdNum  As Long, _ 
  Objtype   As String)
  
	Dim ix          As Long
	Dim detailmsg   As string
	
	On Error Goto ERROUT 
      
      ' Get object count
      If (Objtype = "...") Then
              g_DynamicObjCnt = MCGetVirDataItemCnt("SQLT_DBFileObj")	
      Else
              g_DynamicObjCnt = ItemCount(SQLT_DBFileObj, ",")
      End If
	
	Redim Preserve g_DynamicObjs(g_DynamicObjCnt)  
	For ix = 1 To g_DynamicObjCnt
      
              If (Objtype = "...") Then
                      strDynamicFullObj = MCGetVirDataItem("SQLT_DBFileObj", ix)
              Else
                      strDynamicFullObj = Item$(Objtype, ix,, ",")
              End If
		g_DynamicObjs(ix).FullObj = strDynamicFullObj
		g_DynamicObjs(ix).ServName = Item$(g_DynamicObjs(ix).FullObj, ServNum,, ":")
		g_DynamicObjs(ix).ObjName = Item$(g_DynamicObjs(ix).FullObj, ObjNum,, ":")
		g_DynamicObjs(ix).ObjId = Item$(g_DynamicObjs(ix).FullObj, ObjIdNum,, ":")
		g_DynamicObjs(ix).DbName = Item$(Detail_1, ix,, ",") 
	Next ix
	
	Exit Sub
	
ERROUT:
	' GUI bug. No object yet.  Raise event on NT machine, by default.
	detailmsg = "Failed to parse object and detail list.  SQLT_DBFileObj=" & SQLT_DBFileObj & _
			", Detail_1=" & Detail_1 & ", g_objcnt=" & g_DynamicObjCnt
	MCAbort "", detailmsg
End Sub

Function CompVal( _
  Str1,  _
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
	
Function GetOwnerNode(Byval objCluster, strGroup)
	Dim objGroup
	Dim strName
	
	On Error Resume Next
	Set objGroup = objCluster.ResourceGroups.Item(strGroup).OwnerNode
	strName = objGroup.Name
	GetOwnerNode = strName
	Set objGroup = Nothing
	On Error goto 0
End Function

Sub GetSQLVersion(_
ServNameIn    As String,  _
UserNameIn    As String,  _
PasswdIn      As String,  _
resname As String,  _
ResultOut As Boolean)
  

Dim strServVersion As String 
Dim SQLServVersion As String 
Dim RetVal As Long
Dim ErrorMsg As String 
version = ""
MCVersion "qsqla.dll", version 
ResultOut = false 
On Error Resume Next
qtrace " in getsql"
	If (CompVal(version, "4.5") = 2) Then
		strServVersion = SQL.ServVersion3(ServNameIn, UserNameIn, PasswdIn, RetVal, ErrorMsg)					
		SQLServVersion = Item$(strServVersion,1,,".")								
	Else
		strServVersion  = SQL.ServVersion4(ServNameIn, UserNameIn, PasswdIn, RetVal, ErrorMsg)		
		SQLServVersion = strServVersion
	End If

	On Error Goto 0 				
	If err.number < 0 Or RetVal < 0 Then
		if (err.number < 0) then
			CreateEvent Severity, "Unknown SQL Server Error: @" & ServNameIn, AKPID, resname, 0, "Unable to connect with SQL Server. Error Number: " & err.number , "", 0, False, False						
		end if
		If (RetVal < 0) Then					
			MSActions Severity, "Failed to get SQL Server version", AKPID, resname, ErrorMsg
			ResultOut = true
			ErrorMsg=Empty 
			strServVersion= Empty 							
			Exit Sub   
		end if
		Else											
			ErrorMsg=Empty 
			strServVersion= Empty
		End If		


		If  SQLServVersion >= 11 Then 
			If(CompVal(version, "7.4.20") = 2) Then 

				CreateEvent 35, "This version of SQL_NearFileMaxSize requires SQL MO version 7.4 or later @" & ServNameIn , AKPID, resname, 0, _
				"This version of the SQL managed object, " & version & ", does not support this "  & _
				"version of the SQL_NearFileMaxSize Knowledge Script. Version 7.4 or later "  & _
				"of the SQL managed object is required for SQL Server 2012 or later.", "", 0, False, False
				ResultOut = true 

				Exit Sub 
			End If 
		End If

End Sub  

Sub GetVirtualServers(Byval strMe, Byref strNodes)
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
		On Error goto 0
		Exit Sub
	End If
	
	objCluster.Open ""
	
	If Err.Number <> 0 Then
		Err.Clear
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

Function IOwnNode(_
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
	
	If strNodes = "" Then Exit Function
	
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

' Send data and event - for dynamic, using stream name.
Sub DynamicDataEvent( _
  Byval resname  As String, _
  dbf            As String, _
  size           As Double, _
  SizeUtil       As Double, _
  ErrorCode      As Long,   _
  ErrorMsg       As String, _
  ServName       As String, _
  streamName     As String, _
  strFullObj     As String)
	   		
	Dim eventmsg   As String
	Dim longm      As String
	Dim rc         As Boolean
	Dim AgtMsg     As String
	'Lets try and figure out if we can use a specific database name instead of
	'using the database objtype
	Dim ix              As Integer
	Dim strTempResName  As string
	Dim strTempFullObj  As string
	Dim strTempObjName  As string		

	If IterationCount() = 1 Then
		If (SQLT_DBFileObj = "...") Or Len(SQLT_DBFileObj) > 0 Then
			DynamicParseObj 2, 4, 5, SQLT_DBFileObj
		End If
	End If 
	For ix = 1 To g_DynamicObjCnt
		If lcase(dbf) = lcase(g_DynamicObjs(ix).ObjName) Then
			strTempResName = "SQLT_DBFileObj = #" & g_DynamicObjs(ix).ObjId   & ":" & g_DynamicObjs(ix).FullObj		
			strTempFullObj = g_DynamicObjs(ix).FullObj
			strTempObjName = "Database Files = " & g_DynamicObjs(ix).ObjName
			Exit For
		End If
	Next ix

	If len(strTempResName) > 0 Then
		resname = strTempResName
	Else 
		strTempObjName = "Database Files = " & dbf
	End If

	If ErrorCode = MO_ERROR Then
		size = -1
		eventmsg = "Error: Database file " & dbf & " space available @" & ServName
		MSActions Severity, eventmsg, AKPID, resname, ErrorMsg
		GoTo continue
	End If

	If DO_EVENT = "y" Then
		If size > TH_size Then
			eventmsg = "Database file '" & dbf & "' size high @" & ServName
  		longm = "The database file (" & dbf & ")'s size is " & Format$(size, "0.00") & "MB; > TH = " & CStr(TH_SIZE) & AgtMsg
  		MSActions Severity, eventmsg, AKPID, resname, longm 
		End If

		If ErrorCode <> MO_FILE_GROW_UNLIMITED Then
		 	If SizeUtil > TH_TOMAX Then
				eventmsg = "Database file '" & dbf & "' size high @" & ServName	
	    		longm = "The database file (" & dbf & ") size is " & Format$(SizeUtil, "0.00") & "% of maximum file size; > TH = " & Cstr(TH_TOMAX) & "%" & NL & NL & AgtMsg 	
	    		MSActions Severity, eventmsg, AKPID, resname, longm 
			End If
		End If
	End If

continue:
  If DO_DATA = "y" Then
	    Dim strDetailXML As string    
		If (CompVal(version, "6.0") = 2) Then		    
			strDetailXML = BuildXML(size, SizeUtil)
          If len(strTempResName) > 0 Then			
              strDynamicLegendXML = BuildDynamicLegend( _
                  "File Size in {MB}", dbf & "\" & ServName, "SQL_NearFileMaxSize", _
                  "SQL", strTempObjName, "MB", strTempFullObj, ":")
          Else
              strDynamicLegendXML = BuildDynamicLegend( _
                  "File Size in {MB}", dbf & "\" & ServName, "SQL_NearFileMaxSize", _
                  "SQL", strTempObjName, "MB", strFullObj, ":")
          End If
	  		DynaCollectData streamName, "File (" & dbf & ") size^^MB @" & ServName, strDynamicLegendXML, resname, size, strDetailXML, 0
		Else
			strDetailXML = BuildXML(size, SizeUtil)
          If len(strTempResName) > 0 Then			
              strDynamicLegendXML = BuildDynamicLegend( _
                 "File Size in {MB}", dbf & "\" & ServName, "SQL_NearFileMaxSize", _
                 "SQL", strTempObjName, "MB", strTempFullObj, ":")
          Else
              strDynamicLegendXML = BuildDynamicLegend( _
                 "File Size in {MB}", dbf & "\" & ServName, "SQL_NearFileMaxSize", _
                 "SQL", strTempObjName, "MB", strFullObj, ":")
          End If
			
			CreateData CStr(streamName), "File (" & dbf & ") size^^MB @" & ServName, strDynamicLegendXML, resname, size, strDetailXML, 0
		End If

	End If
'	If (SQLT_DBFileObj = "...") Or Len(SQLT_DBFileObj) > 0 Then
'		For ix = 1 To g_DynamicObjCnt
'			g_DynamicObjs(ix).FullObj = Empty
'			g_DynamicObjs(ix).ServName = Empty
'			g_DynamicObjs(ix).ObjName = Empty
'			g_DynamicObjs(ix).ObjId = Empty
'			g_DynamicObjs(ix).DbName = Empty
'		Next ix
		
'	End If 	
End Sub

Function BuildXML( _
  size      As Double, _
  SizeUtil  As Double) As string

  Dim detailXML

  On Error Resume Next

  detailXML = detailXML & "<?xml version='1.0'?>" 
  detailXML = detailXML & "<APPMANAGER>"
  detailXML = detailXML & "<EVENTDETAIL>"

  detailXML = detailXML & "<TABLE NAME="""" UUID="""">"                                     
	detailXML = detailXML & "<EXTENDEDNAME>Near File Size Max</EXTENDEDNAME>"
	detailXML = detailXML & "<CDEF>"                                                         

  detailXML = detailXML & "<AVAIL_MB NAME=""Available MB"" Type=""String""/>" 	
  detailXML = detailXML & "<PCT_USED NAME=""Percent Used"" Type=""String""/>" 	        

  detailXML = detailXML & "</CDEF>"
  detailXML = detailXML & "<R>"
  detailXML = detailXML & "<AVAIL_MB>" & Format$(size, "0.00") & "</AVAIL_MB>"
  detailXML = detailXML & "<PCT_USED>" & Format$(SizeUtil, "0.00") & "</PCT_USED>"
  detailXML = detailXML & "</R>"

  detailXML = detailXML & "</TABLE>"
  detailXML = detailXML & "</EVENTDETAIL>"   
  detailXML = detailXML & "</APPMANAGER>"

  BuildXML = detailXML

End Function

Sub GetFileSize3 ( _
  ServNameIn     As string, _
  PasswdIn       As string, _
  DBIn           As string, _
  DBFGIn         As string, _
  SizeUtilOut    As Double, _
  AgtMsgOut      As string, _
  ErrorCodeOut   As Long,   _
  ErrorMsgOut    As string, _
  SizeOut        As Double)

  Dim vtSize      As Variant
  Dim vtSizeUtil  As Variant
  Dim vtAgtMsg    As Variant
  Dim vtErrorCode As Variant
  Dim vtErrorMsg  As Variant
	
	vtSize = SSpace.FileSize3(ServNameIn, UserName, PasswdIn, DBIn, DBFGIn, vtSizeUtil, vtAgtMsg, vtErrorCode, vtErrorMsg)
	
	SizeOut = cdbl(vtSize)
	SizeUtilOut = cdbl(vtSizeUtil)
	AgtMsgOut = cstr(vtAgtMsg)
	ErrorCodeOut = clng(vtErrorCode)
	ErrorMsgOut = cstr(vtErrorMsg)

	vtSize = Empty
	vtSizeUtil = Empty
	vtAgtMsg = Empty
	vtErrorCode = Empty
	vtErrorMsg = Empty

End Sub

Sub	GetDBNameAndFileName( _
  ServNameIn        As string, _
  PasswdIn          As string, _
  ErrorCodeOut      As Long,   _
  ErrorMsgOut       As string, _
  dbfsXMLOut        As string)

  Dim vtErrorCode  As Variant
  Dim vtErrorMsg   As Variant
  Dim vtDBFSXML    As Variant

	vtDBFSXML = SQL.DbNameAndFileName(ServNameIn, UserName, PasswdIn, vtErrorCode, vtErrorMsg)
	
	dbfsXMLOut = cstr(vtDBFSXML)
	ErrorMsgOut = cstr(vtErrorMsg)
	ErrorCodeOut = clng(vtErrorCode)

	vtDBFSXML = Empty
	vtErrorMsg = Empty
	vtErrorCode = Empty

End Sub
'
' tac - 166870 Add backward compatibility        
' Version check because of mo interface change
'
Sub GetFileSize( _
  ServNameIn   As string,  _
  UserNameIn   As string,  _
  PasswdIn     As string,  _
  DBnameIn     As string,  _
  FileNameIn   As string,  _
  SizeUtilOut  As Double,  _
  AgtMsgOut    As string,  _
  ErrorCodeOut As Long,    _
  ErrorMsgOut  As string,  _
  ResultOut    As Double)

  If (CompVal(version, "4.6.0") = 2) Then
  
          Dim dblResult    As Double
          Dim dblSizeUtil  As Double
          Dim strAgtMsg    As string
          Dim strErrorMsg  As string
          Dim lngErrorCode As Long
          
          dblResult = SSPACE.FileSize3(ServNameIn, UserNameIn, passwdIn, _
                                       DbNameIn, FileNameIn,             _ 
                                       dblSizeUtil, strAgtMsg,           _
                                       lngErrorCode, strErrorMsg)
          
          
          ResultOut    = dblResult
          SizeUtilOut  = dblSizeUtil
          AgtMsgOut    = strAgtMsg
          ErrorCodeOut = lngErrorCode
          ErrorMsgOut  = strErrorMsg
           
  Else
  
          Dim vtResult    As Variant
          Dim vtSizeUtil  As Variant
          Dim vtAgtMsg    As Variant
          Dim vtErrorMsg  As Variant
          Dim vtErrorCode As Variant
          
          vtResult = SSPACE.FileSize3(ServNameIn, UserNameIn, passwdIn, _
                                      DbNameIn, FileNameIn,             _ 
                                      vtSizeUtil, vtAgtMsg,             _
                                      vtErrorCode, vtErrorMsg)
          
          ResultOut    = cDBL(vtResult)
          SizeUtilOut  = cDBL(vtSizeUtil)
          AgtMsgOut    = cstr(vtAgtMsg)
          ErrorCodeOut = clng(vtErrorCode)
          ErrorMsgOut  = cstr(vtErrorMsg)
          
          vtResult    = Empty
          vtSizeUtil  = Empty
          vtAgtMsg    = Empty
          vtErrorMsg  = Empty
          vtErrorCode = Empty
  End If

End Sub

'                   
' tac - 166870 Add backward compatibility        
' Version check because of mo interface change
'
Sub GetDBName( _
  ServNameIn    As String,  _
  UserNameIn    As String,  _
  PasswdIn      As String,  _
  ErrorCodeOut  As Long,    _
  ErrorMsgOut   AS String,  _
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
      
      vtResult     = Empty
      vtErrorMsg   = Empty
      vtErrorCode  = Empty
      
  End If



End Sub                   

'                   
' tac - 166870 Add backward compatibility        
' Version check because of mo interface change
'
Sub GetDBFileNames( _
  ServNameIn    As String,  _
  UserNameIn    As String,  _
  PasswdIn      As String,  _
  ErrorCodeOut  As Long,    _
  ErrorMsgOut   AS String,  _
  ResultOut     As String)
            

  If (CompVal(version, "4.6.0") = 2) Then
      Dim strResult    As String
      Dim strErrorMsg  As string
      Dim lngErrorCode As Long
      
      strResult = SQL.DBFileName4(ServNameIn, UserNameIn, PasswdIn, lngErrorCode, strErrorMsg) 
      
      ResultOut    = strResult
      ErrorCodeOut = lngErrorCode
      ErrorMsgOut  = strErrorMsg
      
  Else
      
      Dim vtResult    As Variant
      Dim vtErrorMsg  As Variant
      Dim vtErrorCode As Variant
      
      vtResult = SQL.DBFileName4(ServNameIn, UserNameIn, PasswdIn, vtErrorCode, vtErrorMsg) 
      
      ResultOut    = cstr(vtResult)
      ErrorCodeOut = clng(vtErrorCode)
      ErrorMsgOut  = cstr(vtErrorMsg)
      
      vtResult     = Empty
      vtErrorMsg   = Empty
      vtErrorCode  = Empty
      
  End If

End Sub   

' Send data and event - for static, using stream id
Sub DataEvent( _
  resname    As String, _ 
  size       As Double, _ 
  SizeUtil   As Double, _ 
  AgtMsg     As String, _
  ErrorCode  As Long,   _ 
  ErrorMsg   As String, _ 
  streamid   As Long)
 	   		
	Dim eventmsg        As String
	Dim longm           As String
	Dim strTempObjName  As string

	strTempObjName = "Database Files = " & g_objs(streamid).ObjName

	If ErrorCode = MO_ERROR Then
		size = -1
		eventmsg = "Error: Database file '" & g_objs(streamid).ObjName & "' @" & g_objs(streamid).ServName
		MSActions Severity, eventmsg, AKPID, resname, ErrorMsg
		GoTo continue
	End If

	If DO_EVENT = "y" Then
		If size > TH_SIZE Then
			eventmsg = "Database file '" & g_objs(streamid).ObjName & "' size high @" & g_objs(streamid).ServName
  		longm = "The database file (" & g_objs(streamid).ObjName & ")'s size is " & Format$(size, "0.00") & "; >TH = " & CStr(TH_SIZE) & NL & AgtMsg 	
  		MSActions Severity, eventmsg, AKPID, resname, longm 
		End If

		If ErrorCode <> MO_FILE_GROW_UNLIMITED Then
		 	If SizeUtil > TH_TOMAX Then
				eventmsg = "Database file '" & g_objs(streamid).ObjName & "' size high @" & g_objs(streamid).ServName	
	    		longm = "The database file (" & g_objs(streamid).ObjName & ") size is " & Format$(SizeUtil, "0.00") & "% of maximum file size; > TH = " & Cstr(TH_TOMAX) & "%" & NL & NL & AgtMsg 	
	    		MSActions Severity, eventmsg, AKPID, resname, longm 
			End If
		End If
	End If

continue:
	If DO_DATA = "y" Then
	        Dim strDetailXML As string	
		If (CompVal(version, "6.0") = 2) Then		    	
	                strDynamicLegendXML = BuildDynamicLegend( _
	                                             "File Size in {MB}", g_objs(streamid).ObjName & "\" & g_objs(streamid).ServName, "SQL_NearFileMaxSize", _
	                                             "SQL", strTempObjName, "MB", g_objs(streamid).FullObj, ":")
			DynaCollectData g_objs(streamid).ServName & ":" & g_objs(streamid).ObjName, "File (" & g_objs(streamid).ObjName & ") size^^MB @" & g_objs(streamid).ServName, "", resname, size, AgtMsg, 0		
		Else
			strDetailXML = BuildXML(size, SizeUtil)
	                strDynamicLegendXML = BuildDynamicLegend( _
	                                             "File Size in {MB}", g_objs(streamid).ObjName & "\" & g_objs(streamid).ServName, "SQL_NearFileMaxSize", _
	                                             "SQL", strTempObjName, "MB", g_objs(streamid).FullObj, ":")
			CreateData g_objs(streamid).ServName & ":" & g_objs(streamid).ObjName, "File (" & g_objs(streamid).ObjName & ") size^^MB @" & g_objs(streamid).ServName, strDynamicLegendXML, resname, size, strDetailXML, 0
		End If
	End If

End Sub



Sub DoDynamic( _
  AgtMsg As String)
  
  Dim passwd    As String
  Dim size      As Double
  Dim SizeUtil  As Double
  Dim resname   As String
  Dim I         As Long
  Dim ErrorCode As Long
  Dim ErrorMsg  As String
  Dim RetVal    As Long
  Dim J         As Long
  Dim ServName  As String
  Dim dbfsXML   As string
  Dim db        As String
  Dim dbfs      As String
  Dim dbfg      As String	
  Dim dbf       As String
  Dim numdbfs   As Long		'Number of database files
  Dim oXML      As Object
  Dim iDBXML    As Long
  Dim iExclude  As Long	
  Dim dbs       As string
	Dim strAuthErr As string 
	Dim iErrNo As Long
	Dim vRes As string
	Dim bOffline As Boolean
	Dim subExit As Boolean 
	subExit = false
	bOffline = False
	

	UserName = UName

	For I = 1 To g_objcnt
		resname = "SQLT_DBFileF = #" & g_objs(I).ObjId & ":" & g_objs(I).FullObj
		ServName = g_objs(I).ServName
		
              ' ENG178971 - Only run rest of iteration if node is active
            If IOwnNode(ServName) Then
    			resname = "SQLT_DBFileF = #" & g_objs(1).ObjId & ":" & g_objs(1).FullObj                
             	vRes = SQL.IsServerAlive(ServName, iErrNo)  
			 	 If (iErrNo < 0) Then
					strServerMsg = "Server not accessible @" & ServName
		 			CreateEvent 5, strServerMsg , AKPID, resname, 0, vRes, "", 0, False, False
				 Else
              	vRes = Empty
              	If UserName <> "" Then
			            label = "sql$" & ServName
						RetVal = GetContextEx ("label", label, "sub-label", UserName, "val1", passwd)
					End If 
					
		           If UserName <> "" And passwd = "" Then
	                strAuthErr = "Warning - Unable to retrieve a password for" 
	                strAuthErr = strAuthErr & "SQL login " & UserName & ", so attempting to use Windows" 
	                strAuthErr = strAuthErr & "authentication." 
	                MSActions 14, "SQL authentication failed for " & ServName, AKPID, resname, strAuthErr
	                UserName = ""
		           End If     
              
			  GetSQLVersion ServName, UserName, passwd, resname, subExit           
			   If subExit = true Then
			        Exit Sub 
			   End If 
		  
      		' Get the database names
      		If (CompVal(version, "6.0") = 2) Then	
                              ' tac - 166870 Add backward compatibility        
                  ErrOutOfStringSpace:  
					                   GetDBName ServName, UserName, passwd, ErrorCode, ErrorMsg, dbs    
					
					        			numdbs = ItemCount(dbs, ",") - 1
					        			' Create string of repeating db names
					        			For J = 1 To numdbs
					        				db = Item$(dbs, J,, ",")
					        				dbs2 = dbs2 & "," & db & "," & db
					        			Next J
					        			numdbs = ItemCount(dbs2, ",")
					        			dbs2 = Item$(dbs2,2,numdbs,",")
					        			
					        			' Get the database file names
					                    GetDBFileNames ServName, UserName, passwd, ErrorCode, ErrorMsg, dbfs             
					        			
					        			If ErrorCode = MO_ERROR Then
					'        				resname = "SQLT_DBFileF = #" & g_objs(1).ObjId & ":" & g_objs(1).FullObj
					        				DynamicDataEvent resname, dbf, size, SizeUtil, ErrorCode, ErrorMsg, ServName, g_objs(I).ServName & dbf, g_objs(I).FullObj
					        			End If	
					
					        			numdbfs = ItemCount(dbfs, ",") - 1
					        			Dim K  As Integer
					        			Dim DBFCnt As Integer
					        			K  = 1
					        			DBFCnt = 1
					
					         			For K = 1 To numdbfs
					        				db = Item$(dbs2, K,, ",")
					        				ErrorCode = SQL.IsDBAlive(ServName, UserName, passwd, db, ErrorMsg)
										    If Not (ErrorCode = 0) Then
										       If DO_OFFLINEEVENT = "y" Then 
						                                          CreateEvent 5, "Error: DB " & db & " is offline @" & ServName, AKPID, resname, 0, db & " database cannot be opened because it is offline/deleted", "", 0, False, False    			
				                                                       End If 
										       ErrorMsg = Empty
										       K = K + 1
										       Goto SkipThisDbf
										    End If 
					        				dbf = Item$(dbfs, DBFCnt,, ",")
					        				DBFCnt = DBFCnt + 1
					        				For L = 1 To ExcludeItems
					        					If StrComp(dbf, Item$(EXCLUDE, L,, ","), 1) = 0 Then Goto SkipThisDbf
					        				Next L
					        				
					        				For K11 = 1 To ExcludeItems        				
										    	Dim dbSpace As string
											    dbSpace = Item$(EXCLUDE, K11,, ",")
											    qtrace "Data base " & dbSpace
					    	    				If dbf Like(dbSpace) Then Goto SkipThisDbf 
						        			Next K11
					'        				If dbf Like(EXCLUDE)Then Goto SkipThisDbf
					        				'192968
										   If (CompVal(version, "7.3.23.0") = 1) Then	
					      				          GetFileSize3 ServName,  passwd, db, dbf, SizeUtil, _
					                                  AgtMsg, ErrorCode, ErrorMsg, size
					      				   Else
					                              GetFileSize ServName, UserName, passwd, db, dbf, SizeUtil, _
					                                    AgtMsg, ErrorCode, ErrorMsg, size
					      				   End If 
      				DynamicDataEvent resname, dbf, size, SizeUtil, ErrorCode, ErrorMsg, ServName, g_objs(I).ServName & dbf, g_objs(I).FullObj
      			SkipThisDbf:
      			Next K
      		Else
      			On error Resume Next 
      		    ErrorCode  = 2
      			GetDBNameAndFileName ServName, passwd, ErrorCode, ErrorMsg, dbfsXML
      			On error Goto 0 
      			If (ErrorCode = 2)Then 
	        			Goto ErrOutOfStringSpace
	        			ErrorMsg = Empty 
	        			dbfsXML = Empty
	        			Goto NextServer
      			End If 
      			
      			If Not (ErrorCode = 0) And Not (ErrorCode = 2) Then
						CreateEvent 5, "Error in getting file name @" & ServName, AKPID, resname, 0, ErrorMsg, "", 0, False, False    			        				
						dbfsXML = Empty
						Goto NextServer
      			Else
      				ErrorMsg = Empty
      			End If
      			'Dim TempDB As string
      			Dim dbFileName As string
      			'TempDB = ""
      			Set oXML = CreateObject("MSXML.DomDocument")
      			oXML.loadxml dbfsXML
      			'OXML.Save "C:\hello.xml"
      			Set oXMLNL = oXML.getElementsByTagName("DATABASE")
'		        	QTrace "oXMLNL.length - 1" & oXMLNL.length - 1
      			For iDBXML = 0 To oXMLNL.length - 1
      				Dim oXMLNode As Object
      				Dim oXMLDBNode As Object
      				Dim oXMLDBFNode As Object
      				Dim oXMLDBFGNode As Object			
      			
      				Set oXMLNode = oXMLNL.item(iDBXML)
      				Set oXMLDBNode = oXMLNode.selectSingleNode("DBNAME")
      				Set oXMLDBFNode = oXMLNode.selectSingleNode("DBFNAME")
      				Set oXMLDBFGNode = oXMLNode.selectSingleNode("DBFGNAME")
      				db = oXMLDBNode.Text
      				dbfg = oXMLDBFGNode.Text
      				dbFileName = oXMLDBFNode.Text
      				
      				For iExclude = 1 To ExcludeItems
      					If StrComp(dbfg, Item$(EXCLUDE, iExclude,, ","), 1) = 0 Then Goto SkipThisDbfXML
      				Next iExclude
      				
      				For K12 = 1 To ExcludeItems
						    Dim dbSpa As string
					   		 dbSpa = Item$(EXCLUDE, K12,, ",")
					   		 qtrace "Data base " & dbSpa
      					If dbfg Like(dbSpa) Then Goto SkipThisDbfXML 
      				Next K12
      				
      				'If dbfg Like(EXCLUDE) Then Goto SkipThisDbfXML
      				'192968
						ErrorCode = 0				
						
						'If (instr(dbFileName, ".mdf") > 0) Then
							ErrorCode = SQL.IsDBAlive(ServName, UserName, passwd, db, ErrorMsg)
							'Qtrace "IF DB NAME AND bOffline ANd ERRORCODE  " & db  & "  " & bOffline & " " & ErrorCode
							 If Not (ErrorCode = 0) Then
								'bOffline = True	 
		                        If DO_OFFLINEEVENT = "y" Then 
									CreateEvent 5, "Error: DB " & db & " is offline @" & ServName, AKPID, resname, 0, db & " database cannot be opened because it is offline/deleted/restore.", "", 0, False, False    			
								End If 
								ErrorMsg = Empty						 
		             			Goto SkipThisDbfXML
							 End If
					 	' Else
					 		ErrorMsg = Empty
 							'Qtrace "ELSE DB NAME AND bOffline ANd ERRORCODE  " & db  & "  " & bOffline & " " & ErrorCode
					 	 	'If (bOffline = True) Then
						 	 '	Goto SkipThisDbfXML
					 	 	'End If 
					 	 	'bOffline = False
					 	' End If
					 	'Qtrace "Calling For DB and File NAme " & db & "   "  & dbFileName
      				GetFileSize3 ServName, passwd, db, dbfg, SizeUtil, AgtMsg, ErrorCode, ErrorMsg, size
      				DynamicDataEvent resname, dbfg, size, SizeUtil, ErrorCode, ErrorMsg, ServName, g_objs(I).ServName & dbfg, g_objs(I).FullObj
       				SkipThisDbfXML:	
						AgtMsg = Empty
	        			ErrorMsg = Empty
      				Set oXMLNode = Nothing
      				Set oXMLDBNode = Nothing
      				Set oXMLDBFNode = Nothing
      				Set oXMLDBFGNode = Nothing
      				'TempDB = db	
      				dbfg = empty
      				db = empty         				
	        				
	        		Next iDBXML
	        		dbfsXML = Empty
	        		Set oXML = Nothing
      			Set oXMLNL = Nothing
				End If
			End If 
		End If
		NextServer:
	Next I
	
End Sub

Function MyGetProgID ( _
  progid As String) As String
  
  Dim version1   As String

  MCVersion "netiqmc.exe", version1
  MyGetProgID = MCGetMOID (progid,AppManID)
End Function

Sub Main2()

  Dim resname$
  Dim passwd$    
  Dim strSQLServer    
  Dim I          As Long
  Dim ErrorCode  As Long
  Dim ErrorMsg   As String
  Dim RetVal     As Long
  Dim label      As String	
  Dim size       As Double
  Dim SizeUtil   As Double
  Dim AgtMsg     As String
  Dim progid     As String
	Dim K 			As Long
	Dim bExcludeDb
	Dim iErrNo		As Long
	Dim vRes
	Dim subExit As Boolean 
	subExit = false
	If SQLT_DBFileF <> "" Then
		If Instr(SQLT_DBFileF, ":") > 0 Then
			strSQLServer = Item$(SQLT_DBFileF, 2,,":")
		Else
			strSQLServer = SQLT_DBFileF
		End If
	Else
		strSQLServer = Item$(SQLT_DBFileObj, 2,, ":") ' We always drop on an object at least!
	End If

	resname = "SQLT_Server = SQL Server:" & strSQLServer

	If IterationCount() = 1 Then

	    ' Get the qsqla.dll version.
	    version = ""
	    MCVersion "qsqla.dll", version
	
	    progid = MyGetProgId("NetiQAgent.SQL")
	    Set SQL = CreateObject(progid)
	    Set SSpace =  SQL.Space

		dynamicDbf = False
		If ((DYNAMIC = "y") And (SQLT_DBFileF <> "")) Then
			dynamicDbf = True
		End If

		If dynamicDbf = False Then
			' Parse the obj list
                      If (SQLT_DBFileObj = "...") Then
                              g_objcnt = MCGetVirDataItemCnt("SQLT_DBFileObj")	
                      Else
                              g_objcnt = ItemCount(SQLT_DBFileObj, ",")
                      End If
			ParseObj 2, 4, 5, SQLT_DBFileObj
		Else
			' Parse the obj list
			If (SQLT_DBFileF = "...") Then
				g_objcnt = MCGetVirDataItemCnt("SQLT_DBFileF")	
			Else
				g_objcnt = ItemCount(SQLT_DBFileF, ",")
			End If
			ParseObj 2, 3, 4, SQLT_DBFileF
		End If
		g_strResname = resname	
		g_blnUseFailoverAPI = UseClusterFailoverAPI
	End If

	If EXCLUDE = "" Then
		ExcludeItems = 0
	Else
		ExcludeItems = ItemCount(EXCLUDE, ",")
	End If

	If dynamicDbf = True Then
		DoDynamic(AgtMsg)
		AgtMsg = Empty		
 		Exit Sub
	End If

	passwd = "" 
	UserName = UName
	For I = 1 To g_objcnt
		If IOwnNode(g_objs(I).ServName) Then
		
		 resname = "SQLT_DBFileObj = #" & g_objs(I).ObjId & ":" & g_objs(I).FullObj	
		  iErrNo = 0
		  vRes = SQL.IsServerAlive(g_objs(I).ServName, iErrNo)
		  
		  If (iErrNo < 0) Then
		  
			strServerMsg = "Server not accessible @" & g_objs(I).ServName
		 	CreateEvent 5, strServerMsg , AKPID, resname, 0, vRes, "", 0, False, False
		 	vRes = empty
		  Else
			vRes = empty
			label = "sql$" & g_objs(I).ServName
			RetVal = GetContextEx ("label", label, "sub-label", UserName, "val1", passwd)
		    If UserName <> "" And passwd = "" Then
				strAuthErr = "Warning - Unable to retrieve a password for" 
	            strAuthErr = strAuthErr & "SQL login " & UserName & ", so attempting to use Windows" 
	            strAuthErr = strAuthErr & "authentication." 
	            MSActions 14, "SQL authentication failed for " & g_objs(I).ServName, AKPID, resname, strAuthErr
	            UserName = ""
			End If

			GetSQLVersion g_objs(I).ServName, UserName, passwd, resname, subExit           
			   If subExit = true Then
			       Exit Sub 
			End If     	        
	        For K = 1 To ExcludeItems
		        If StrComp(g_objs(I).ObjName, Item$(EXCLUDE, K,, ","), 1) = 0 Then bExcludeDb = true
	        Next K
	        
	        For K13 = 1 To ExcludeItems
		    	Dim dbSpace As string
		    	dbSpace = Item$(EXCLUDE, K13,, ",")
		    	qtrace "Data base " & dbSpace
				If g_objs(I).ObjName Like(dbSpace) Then bExcludeDb = true 
			Next K13		
	        
	        'If g_objs(I).ObjName Like(EXCLUDE) Then bExcludeDb = true
	        '192968
				ErrorCode = SQL.IsDBAlive(g_objs(I).ServName, UserName, passwd, g_objs(I).DbName, ErrorMsg)
				 
	 	    	   
				 If Not (ErrorCode = 0) Then
								 
                  If DO_OFFLINEEVENT = "y" Then 
	                                								 
						 CreateEvent 5, "Error: DB " & g_objs(I).DbName & " is offline @" & g_objs(I).ServName, AKPID, resname, 0,g_objs(I).DbName & " database cannot be opened because it is offline/deleted", "", 0, False, False    			

					End If 
				 Goto SkipThisDb
									 
				 End If 
	        ErrorMsg = Empty
			If bExcludeDb = false Then									
	      
		        GetFileSize g_objs(I).ServName, UserName, passwd, _
	    	                g_objs(I).DbName, g_objs(I).ObjName,  _
	        	            SizeUtil, AgtMsg,                     _
	            	        ErrorCode, ErrorMsg, size
				'resname = "SQLT_DBFileObj = #" & g_objs(I).ObjId & ":" & g_objs(I).FullObj
				DataEvent resname, size, SizeUtil, AgtMsg, ErrorCode, ErrorMsg, I
				ErrorMsg = Empty
				AgtMsg = Empty
			Else
				bExcludeDb = false
			End If
			'192963
			SkipThisDb:
			End If '178197

		End If
	Next I

End Sub
                 
Sub Main()

	Dim resname           As string
	Dim strDetailMessage  As string
	
  On Error Resume Next
  
  Main2
  
  If (Err.Number <> 0) Then
     strDetailMessage = Err.Description
  
     If (InStr(1, Err.Description, "<?xml") > 0) Then
         '
         ' Err.Description can only be 255 characters long.
         ' Get complete detail message in XML.
         '
         strDetailMessage = objDynamicLegend.GetErrorDescription()
     End If
     
     CreateEvent 5, "Internal error", AKPID, resname, 0, strDetailMessage, "", 0, False, False
  End If
  
  Set objDynamicLegend = Nothing
'   erase g_DynamicObjs
End Sub


]]>
</Script>
</ScriptDef>

