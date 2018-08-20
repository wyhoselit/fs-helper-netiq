<KSID>
  <Type>Regular</Type>
  <Name>SQL_DataGrowthRate</Name>
  <Desc>Monitors the data growth and shrinkage rates for SQL Server databases.</Desc>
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
  <Desc>Monitors the data growth and shrinkage rates for all SQL Server databases. If these rates exceed either of the thresholds you set, an event is raised.</Desc>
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
    <Desc>Raise event if rate exceeds threshold? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DO_OFFLINEEVENT">
    <Desc>Raise event if database is offline? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DO_DATA">
    <Desc>Collect data for growth and shrinkage rates? (y/n)</Desc>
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
  <Param name="TH_GROWTH">
    <Desc>Threshold -- Maximum percentage of data growth</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>100</Max>
    <Value>25</Value>
    <Unit>%</Unit>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="TH_SHRINK">
    <Desc>Threshold -- Maximum percentage of data shrinkage</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>100</Max>
    <Value>25</Value>
    <Unit>%</Unit>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="SEVERITY">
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
  <Param name="PRM_KSERR">
    <Desc>Severity for unexpected error</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>35</Value>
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
'### Filename:  SQL_DataGrowthRate.qml
'### Branch:    main
'### $Revision: #2 $
'###
'### SQL_DataGrowthRate.ebs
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
'### The value is the growth rate of database data space in %.  The rate is calculated as
'### the difference in data space utilization from the immediate previous iteration.
'### 
'### Note: Dynamic observation only applies to Version 3.o and above.
'###

Const conKSName					As String	= "SQL_DataGrowthRate"
Const conApplicationName   		As string   = "SQL"
Const conACType			   		As string   = "SQL General"
Const FAILURE_EVENT_SEVERITY    = 5     ' event severity for complete failure
Const DB_MIRROR = -6
Const DB_WITNESS = -7
Const MIN_MO_VER_FOR_FAILOVER 	= "7.5.1.0"
Const cstKSShortName = "DataGrowthRate"

Private SQL                As Object
Private Space              As Object
Private ExcludeItems       As Long
Private dynamicDb          As Boolean
Private fullobj            As String
Private strDynamicFullObj  As String
Private progid            As String
Private version As string

Type OBJS_STRUCT
	ServName  As String
	ObjName   As String
	ObjId     As String
	FullObj   As String
End Type

Type DBStat_Struct
	ServId      As String
	DB          As String
	Util        As Double
	GrowthRate  As Double
End Type

Private g_objs()          As OBJS_STRUCT
Private g_objcnt              As Long
Private g_DynamicObjs()   As OBJS_STRUCT
Private g_DynamicObjCnt       As Long
Private preDB()           As DBStat_Struct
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
	
	Dim ix    As Long

	fullobj = Objtype

	For ix = 1 To g_objcnt
		g_objs(ix).FullObj  = Item$(Objtype, ix,, "~")	
		g_objs(ix).ServName = Item$(g_objs(ix).FullObj, ServNum,, ":")
		g_objs(ix).ObjName  = Item$(g_objs(ix).FullObj, ObjNum,, ":")
		g_objs(ix).ObjId    = Item$(g_objs(ix).FullObj, ObjIdNum,, ":")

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
	strDynamicFullObj = Objtype
	
	For ix = 1 To g_DynamicObjCnt
		g_DynamicObjs(ix).FullObj   = Item$(Objtype, ix,, "~")
		g_DynamicObjs(ix).ServName  = Item$(g_DynamicObjs(ix).FullObj, ServNum,, ":")
		g_DynamicObjs(ix).ObjName   = Item$(g_DynamicObjs(ix).FullObj, ObjNum,, ":")
		g_DynamicObjs(ix).ObjId     = Item$(g_DynamicObjs(ix).FullObj, ObjIdNum,, ":")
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
		Elseif CLng(item1) < CLng(item2) Then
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
				
			CreateEvent PRM_KSERR, "This version of SQL_DataGrowthRate requires SQL MO version 7.4 or later @" & ServNameIn , AKPID, resname, 0, _
	            	"This version of the SQL managed object, " & version & ", does not support this "  & _
	            	"version of the SQL_DataGrowthRate Knowledge Script. Version 7.4 or later "  & _
	            	"of the SQL managed object is required for SQL Server 2012 or later.", "", 0, False, False
	            	ResultOut = true 
	            	
	            	Exit Sub 
	         End If 
       End If
          
End Sub        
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
	db             As String, _ 
	growthrate     As Double, _ 
	util           As Double, _ 
	ErrorCode      As Long,   _ 
	ErrorMsg       As String, _ 
	ServName       As String, _ 
	streamName     As String, _
	strFullObj     As string)
					 
	Dim eventmsg        As String
	Dim longm           As String
	Dim rc              As Boolean
	Dim AgtMsg          As String, legend$
	Dim RateLabel       As string	
	Dim strGrowthRate   As string	
	Dim strUtil         As string
	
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
'			strTempObjName = "SQL Server = SQL Server:" & g_DynamicObjs(ix).ServName 
			strTempObjName = "Databases=" & g_DynamicObjs(ix).ObjName 
			Exit For
		End If
	Next ix

	If len(strTempResName) > 0 Then
		resname = strTempResName
	Else
'		strTempObjName = "SQLT_Server = SQL Server:" & ServName
		strTempObjName = "Databases=" & db
	End If
	
	If ErrorCode = -1 Then
		growthrate = -100
		eventmsg = "Error: DB " & db & " data growth rate @" & ServName
		CreateEvent PRM_KSERR, eventmsg, AKPID, resname, 0, ErrorMsg , "", 0, False, False
		'178197
		Goto FunctionEnd
	ElseIf ErrorCode = DB_MIRROR Or ErrorCode = DB_WITNESS Then
      ' mirror database
      Goto FunctionEnd
	End If	

	If growthrate = -100 Then
		GoTo continue
	End If

	If DO_EVENT = "y" Then
		If (growthrate > TH_GROWTH) Then
			eventmsg = "DB " & db & " data growth rate high @" & ServName	
			longm = "The data (" & db & ") growth rate is " & Format$(growthrate, "0.00") & "%; >TH = " & Cstr(TH_GROWTH)  	
			CreateEvent SEVERITY, eventmsg, AKPID, resname, 0, longm , "", 0, False, False			
		Elseif (growthrate < -TH_SHRINK) Then
			eventmsg = "DB " & db & " data shrinkage rate high @" & ServName	
			longm = "The data (" & db & ") shrinkage rate is " & Format$(Abs(growthrate), "0.00") & "%; >TH = " & Cstr(TH_SHRINK)  	
			CreateEvent SEVERITY, eventmsg, AKPID, resname, 0, longm , "", 0, False, False						
		End If
	End If

continue:
	Dim strStaticDataDescription As string
	If DO_DATA = "y" Then
		If (CompVal(version, "6.0") = 2) Then
			If (growthrate < 0) Then
				legend = "Data (" & db & ") shrinkage rate^^% @" & ServName
				strStaticDataDescription = "% Data Shrinkage Rate"
				AgtMsg = "Data shrinkage rate %=" & Format$(Abs(growthrate), "0.00") & chr$(10) & "Used % = " & Format$(util, "0.00") & chr$(10)
			Elseif (growthrate >= 0) Then
				legend = "Data (" & db & ") growth rate^^% @" & ServName
				strStaticDataDescription = "% Data Growth Rate"				
				AgtMsg = "Data growth rate %=" & Format$(growthrate, "0.00") & chr$(10) & "Used % = " & Format$(util, "0.00") & chr$(10)				
			End If
			If len(strTempResName) > 0 Then
		        strDynamicLegendXML = BuildDynamicLegend( _
		            strStaticDataDescription, db & "\" & ServName, "SQL_DataGrowthRate", _
	    	        "SQL", strTempObjName, "%", strTempFullObj, ":")
			Else			
		        strDynamicLegendXML = BuildDynamicLegend( _
		            strStaticDataDescription, db & "\" & ServName, "SQL_DataGrowthRate", _
	    	        "SQL", strTempObjName, "%", strFullObj, ":")
	    	End If
	
			'DynaCollectData streamName, legend, strDynamicLegendXML, resname, growthrate, AgtMsg, 0
          'for fixing ENG237709
			DynaCollectData streamName & strStaticDataDescription, legend, strDynamicLegendXML, resname, growthrate, AgtMsg, 0
		Else
				
			If (growthrate < 0) Then
				strStaticDataDescription = "% Data Shrinkage Rate"			
				legend = "Data (" & db & ") shrinkage rate^^% @" & ServName
				RateLabel = "Shrinkage Rate %"			
				strGrowthRate = cstr(Format$(Abs(growthrate), "0.00"))
				strUtil = cstr(Format$(util, "0.00"))			
				AgtMsg = BuildXML(RateLabel, strGrowthRate, strUtil)			
			Elseif (growthrate >= 0) Then
				strStaticDataDescription = "% Data Growth Rate"	
				legend = "Data (" & db & ") growth rate^^% @" & ServName
				strGrowthRate = cstr(Format$(growthrate, "0.00"))
				strUtil = cstr(Format$(util, "0.00"))
				RateLabel = "Growth Rate %"
				AgtMsg = BuildXML(RateLabel, strGrowthRate, strUtil)
			End If
			If len(strTempResName) > 0 Then			
		        strDynamicLegendXML = BuildDynamicLegend( _
		            strStaticDataDescription, db & "\" & ServName, "SQL_DataGrowthRate", _
	    	        "SQL", strTempObjName, "%", strTempFullObj, ":")
			Else
		        strDynamicLegendXML = BuildDynamicLegend( _
		            strStaticDataDescription, db & "\" & ServName, "SQL_DataGrowthRate", _
	    	        "SQL", strTempObjName, "%", strFullObj, ":")
			End If
			'CreateData cstr(streamName), legend, strDynamicLegendXML, resname, strGrowthRate, AgtMsg, 0
			'for fixing ENG237709
			CreateData cstr(streamName) & strStaticDataDescription, legend, strDynamicLegendXML, resname, strGrowthRate, AgtMsg, 0
		End If
	End If
	
'178197
FunctionEnd:
	
End Sub

' Send data and event - for static, using stream id
Sub DataEvent( _
	resname       As String, _ 
	growthrate    As Double, _ 
	util          As Double, _ 
	ErrorCode     As Long, _ 
	ErrorMsg      As String, _ 
	streamid      As Long)
			  
	Dim eventmsg  As String
	Dim longm     As String
	Dim legend$, AgtMsg$
	Dim strStaticDataDescription As string
	Dim strTempObjName  As string

'	strTempObjName = "SQLT_Server = SQL Server:" & g_objs(streamid).ServName
	strTempObjName = "Databases=" & g_objs(streamid).ObjName

  If ErrorCode = DB_MIRROR Or ErrorCode = DB_WITNESS Then
      GoTo continue
  End If
	
	If ErrorCode = -1 Then
		growthrate = -100
		eventmsg = "Error: DB " & g_objs(streamid).ObjName & " data growth rate @" & g_objs(streamid).ServName
		CreateEvent PRM_KSERR, eventmsg, AKPID, resname, 0, ErrorMsg , "", 0, False, False
							
	End If	

	If growthrate = -100 Then
		GoTo continue
	End If

	If DO_EVENT = "y" Then
		If (growthrate > TH_GROWTH) Then
			eventmsg = "DB " & g_objs(streamid).ObjName & " data growth rate high @" & g_objs(streamid).ServName	
			longm = "The data (" & g_objs(streamid).ObjName & ") growth rate is " & Format$(growthrate, "0.00") & "%; >TH = " & Cstr(TH_GROWTH)  	
			CreateEvent SEVERITY, eventmsg, AKPID, resname, 0, longm , "", 0, False, False					
		Elseif (growthrate < -TH_SHRINK) Then
			eventmsg = "DB " & g_objs(streamid).ObjName & " data shrinkage rate high @" & g_objs(streamid).ServName	
			longm = "The data (" & g_objs(streamid).ObjName & ") shrinkage rate is " & Format$(Abs(growthrate), "0.00") & "%; >TH = " & Cstr(TH_SHRINK)  	
			CreateEvent SEVERITY, eventmsg, AKPID, resname, 0, longm , "", 0, False, False								
		End If
	End If

continue:
	If DO_DATA = "y" Then
		Dim RateLabel As string	
		Dim strGrowthRate As string	
		Dim strUtil As string	

		If (CompVal(version, "6.0") = 2) Then
			If (growthrate < 0) Then
				strStaticDataDescription = "% Data Shrinkage Rate"
				legend = "Data (" & g_objs(streamid).ObjName & ") shrinkage rate^^% @" & g_objs(streamid).ServName
				AgtMsg = "Shrinkage Rate %= " & Format$(Abs(growthrate), "0.00") & chr$(10) & "Used %= " & Format$(util, "0.00") & chr$(10)
			Elseif (growthrate >= 0) Then
				strStaticDataDescription = "% Data Growth Rate"							
				legend = "Data (" & g_objs(streamid).ObjName & ") growth rate^^% @" & g_objs(streamid).ServName
				AgtMsg = "Growth Rate %= " & Format$(growthrate, "0.00") & chr$(10) & "Used %= " & Format$(util, "0.00") & chr$(10)
			End If

	        strDynamicLegendXML = BuildDynamicLegend( _
	            strStaticDataDescription, g_objs(streamid).ObjName & "\" & g_objs(streamid).ServName, "SQL_DataGrowthRate", _
	            "SQL", strTempObjName, "%", g_objs(streamid).FullObj, ":")
	
			'DynaCollectData g_objs(streamid).ServName & ":" & g_objs(streamid).ObjName, legend, strDynamicLegendXML, resname, growthrate, AgtMsg, 0
	        'for fixing ENG237709
			DynaCollectData g_objs(streamid).ServName & ":" & g_objs(streamid).ObjName & strStaticDataDescription, legend, strDynamicLegendXML, resname, growthrate, AgtMsg, 0
		Else
			If (growthrate < 0) Then
				strStaticDataDescription = "% Data Shrinkage Rate"			
				legend = "Data (" & g_objs(streamid).ObjName & ") shrinkage rate^^% @" & g_objs(streamid).ServName
				RateLabel = "Shrinkage Rate %"			
				strGrowthRate = cstr(Format$(Abs(growthrate), "0.00"))
				strUtil = cstr(Format$(util, "0.00"))			
				AgtMsg = BuildXML(RateLabel, strGrowthRate, strUtil)			
			Elseif (growthrate >= 0) Then
				strStaticDataDescription = "% Data Growth Rate"							
				legend = "Data (" & g_objs(streamid).ObjName & ") growth rate^^% @" & g_objs(streamid).ServName
				strGrowthRate = cstr(Format$(growthrate, "0.00"))
				strUtil = cstr(Format$(util, "0.00"))
				RateLabel = "Growth Rate %"
				AgtMsg = BuildXML(RateLabel, strGrowthRate, strUtil)
			End If

       	        strDynamicLegendXML = BuildDynamicLegend( _
       	            strStaticDataDescription, g_objs(streamid).ObjName & "\" & g_objs(streamid).ServName, "SQL_DataGrowthRate", _
       	            "SQL", strTempObjName, "%", g_objs(streamid).FullObj, ":")

          'for fixing ENG237709
			CreateData g_objs(streamid).ServName & ":" & g_objs(streamid).ObjName & strStaticDataDescription, legend, strDynamicLegendXML, resname, strGrowthRate, AgtMsg, 0
			'CreateData g_objs(streamid).ServName & ":" & g_objs(streamid).ObjName, legend, strDynamicLegendXML, resname, strGrowthRate, AgtMsg, 0
		End If
	End If

	
End Sub

Function BuildXML( _
	RateLabel   As string, _ 
	GrowthRate  As string, _ 
	Util        As string) As string
	
  Dim detailXML As string

  On Error Resume Next

  detailXML = detailXML & "<?xml version='1.0'?>" 
  detailXML = detailXML & "<APPMANAGER>"
  detailXML = detailXML & "<EVENTDETAIL>"
  detailXML = detailXML & "<TABLE NAME="""" UUID="""">"                                     
  detailXML = detailXML & "<EXTENDEDNAME>Data Growth Rate Details</EXTENDEDNAME>"
  detailXML = detailXML & "<CDEF>"                                                         
  detailXML = detailXML & "<GROWTHRATE NAME=""" & RateLabel & """ Type=""String""/>"
  detailXML = detailXML & "<PERCENTUSED NAME=""Percent Used"" Type=""String""/>"
  detailXML = detailXML & "</CDEF>"
  detailXML = detailXML & "<R>"    
  detailXML = detailXML & "<GROWTHRATE>" & GrowthRate & "</GROWTHRATE>"
  detailXML = detailXML & "<PERCENTUSED>" & Util & "</PERCENTUSED>"
  detailXML = detailXML & "</R>"
  detailXML = detailXML & "</TABLE>"
  detailXML = detailXML & "</EVENTDETAIL>"   
  detailXML = detailXML & "</APPMANAGER>"
  BuildXML = detailXML

End Function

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
      
      vtResult     = ""
      vtErrorMsg   = ""
      vtErrorCode  = ""
      
  End If

End Sub                   

Sub GetDBName4( _
	ServNameIn 	 As string, _
	UserNameIn    As String,  _
	PasswdIn 	 As string, _
	ErrorCodeOut As Long,   _
	ErrorMsgOut  As string, _
	DBSOut 		 As string)

	If (CompVal(version, "4.6.0") = 2) Then
		Dim strDBS        As string
		Dim strErrorMsg   As string
		Dim lngErrorCode  As Long

		'strDBS = SQL.DbName4(ServNameIn, UName, PasswdIn, lngErrorCode, strErrorMsg)
		strDBS = SQL.DbName4(ServNameIn, UserNameIn, PasswdIn, lngErrorCode, strErrorMsg)

		ErrorCodeOut = lngErrorCode
		ErrorMsgOut = strErrorMsg
		DBSOut = strDBS
	Else
		Dim vtDBS         As Variant
		Dim vtErrorMsg    As Variant
		Dim vtErrorCode   As Variant

		vtDBS = SQL.DbName4(ServNameIn, UserNameIn, PasswdIn, vtErrorCode, vtErrorMsg)	

		ErrorCodeOut = vtErrorCode
		ErrorMsgOut = vtErrorMsg
		DBSOut = vtDBS

		vtErrorCode = ""
		vtErrorMsg = ""
		vtDBS = ""
	End If
	
End Sub

Sub GetSpaceAvail( _
	ServNameIn    As String,  _
	UserNameIn    As String,  _
	PasswdIn      As String,  _
	DBNameIn      As String,  _
	TotalOut      As Double,  _
	UtilOut       As Double,  _
	ErrorCodeOut  As Long,    _
	ErrorMsgOut   AS String,  _
	ResultOut     As Double)
               

  If (CompVal(version, "4.6.0") = 2) Then
      Dim dblResult    As Double
      Dim dblTotal     As Double   
      Dim dblUtil      As Double   
      Dim strErrorMsg  As string
      Dim lngErrorCode As Long

      dblResult = Space.DataSpaceAvailValue3(ServNameIn, UserNameIn, PasswdIn, DBNameIn, _
                                             dblTotal, dblUtil, lngErrorCode, strErrorMsg)

      
      ResultOut    = dblResult
      TotalOut     = dblTotal
      UtilOut      = dblUtil
      ErrorCodeOut = lngErrorCode
      ErrorMsgOut  = strErrorMsg
      
  Else
      
      Dim vtResult    As Variant
      Dim vtTotal     As Variant
      Dim vtUtil      As Variant
      Dim vtErrorMsg  As Variant
      Dim vtErrorCode As Variant
      

      vtResult = Space.DataSpaceAvailValue3(ServNameIn, UserNameIn, PasswdIn, DBNameIn, _
                                            vtTotal, vtUtil, vtErrorCode, vtErrorMsg)

      ResultOut    = cDBL(vtResult)
      TotalOut     = cDBL(vtTotal)
      UtilOut      = cDBL(vtUtil)
      ErrorCodeOut = clng(vtErrorCode)
      ErrorMsgOut  = cstr(vtErrorMsg)
      
      vtResult     = ""
      vtTotal      = ""
      vtUtil       = ""
      vtErrorMsg   = ""
      vtErrorCode  = ""
      
  End If

End Sub            
                        
Sub InitDynamic()
 	Dim UserName$, passwd   As String
	Dim free#, total        As Double
	Dim oXML                As Object
	Dim oRowNL              As Object
	Dim RetVal&, ErrorCode  As Long
	Dim strDatabasesXML$, dbs$, db As String
	Dim indx&, I&, J&, K&, newdim&, numdb&, preNumDB As Long
 	Dim label$, resname$, legend$, AgtMsg$, ErrorMsg As String	
 	 Dim strAuthErr As String 
 	 	'192968
	Dim freeErrorCode As Long 
	Dim freeErrorMsg As string 
	Dim subExit As Boolean 
	subExit = false

	passwd = "" 
	UserName = UName

	' Initialize arrays with database names and space utilization
	For I = 1 To g_objcnt
      
              ' ENG178971 - Only run rest of iteration if node is active
              If IOwnNode(g_objs(I).ServName) Then

             ' label = "sql$" & g_objs(I).ServName
      		'RetVal = GetContextEx ("label", label, "sub-label", UserName, "val1", passwd)
      		'resname = "SQLT_DatabaseF = #" & g_objs(I).ObjId & ":" & g_objs(I).FullObj
      		label = "sql$" & g_objs(I).ServName
        		resname = "SQLT_DatabaseF = #" & g_objs(I).ObjId & ":" & g_objs(I).FullObj
        		'ENG207398
        		If (UserName <> "") Then
  	    		RetVal = GetContextEx ("label", label, "sub-label", UserName, "val1", passwd)
				End If 
				If UserName <> "" And passwd = "" Then
    				
		            strAuthErr = "Warning - Unable to retrieve a password for" 
		            strAuthErr = strAuthErr & "SQL login " & UserName & ", so attempting to use Windows" 
		            strAuthErr = strAuthErr & " authentication."
		            MSActions PRM_KSERR, "SQL authentication failed for @" & g_objs(I).ServName, AKPID, resname, strAuthErr
        			UserName = ""
 		       End If 
			   GetSQLVersion g_objs(I).ServName, UserName, passwd, resname, subExit           
			   If subExit = true Then
				Exit Sub 
			   End If 

      		'If (CompVal(version, "6.0") = 2) Then
      	         GetDBName g_objs(I).ServName, UserName, passwd, ErrorCode, ErrorMsg, dbs    
      			' crs : 18904 sometime its comes out with numbdb = 0
      			numdb = ItemCount(dbs, ",") - 1
      		'Else 
      			' Get the database names.
      		'	GetDbName4 g_objs(I).ServName,UserName, passwd, ErrorCode, ErrorMsg, strDatabasesXML

      		'	Set oXML = CreateObject("MSXML.DomDocument")
      		'	oXML.loadXML strDatabasesXML
      		'	Set oRowNL = oXML.getElementsByTagName("DATABASE")
      		'	numdb = oRowNL.length
      		'End If

      		If (ErrorCode = -1 Or numdb <= 0 )Then
      			DynamicDataEvent resname, db, 0, 0, ErrorCode, ErrorMsg, g_objs(I).ServName, g_objs(I).ServName & db, g_DynamicObjs(I).FullObj
      			Exit Sub
      		End If

      		If ArrayDims(preDB) Then
      			newdim = UBound(preDB) + numdb
      			preNumDB = UBound(preDB)
      		Else
      			newdim = numdb
      			preNumDB = 0
      		End If
      		ReDim Preserve preDB(newdim)

      		For J =  1 To numdb
      			'If (CompVal(version, "6.0") = 2) Then		
      				db = Item$(dbs, J,, ",")
      			'Else
      			'	db = oRowNL.Item(J-1).Text
      			'End If
      			
      			indx = J + preNumDB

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
      		 	
      		 	'192968
					On error Resume Next					
					freeErrorCode = SQL.IsDBAlive(g_objs(I).ServName, UserName, passwd, db, freeErrorMsg)
				 	On error Goto 0
	 	    	   
				 	If freeErrorCode <> 0 And freeErrorCode <> DB_MIRROR And freeErrorCode <> DB_WITNESS Then
								 
                 		 If DO_OFFLINEEVENT = "y" Then 
	                                								 
							 CreateEvent PRM_KSERR, "Error: DB " & db & " is offline @" & g_objs(I).ServName, AKPID, resname, 0, db & " database cannot be opened because it is offline/deleted", "", 0, False, False    			

						  End If 
				 		Goto SkipThisDb
									 
					 End If 
								 
								

      			preDB(indx).DB = db
      			Dim dblUtil As Double
                  GetSpaceAvail g_objs(I).ServName, UserName, passwd, db, total, dblUtil, ErrorCode, ErrorMsg, free 
                  preDB(indx).Util = dblUtil
      			preDB(indx).GrowthRate = 0
      			preDB(indx).ServId = g_objs(I).ObjId

      			resname = "SQLT_DatabaseF = #" & g_objs(I).ObjId & ":" & g_objs(I).FullObj

      			DynamicDataEvent resname, db, 0, preDB(indx).Util, ErrorCode, ErrorMsg, g_objs(I).ServName, g_objs(I).ServName & db, g_DynamicObjs(I).FullObj
                  SkipThisDb:
      		Next J
              End If        
	Next I
End Sub

Sub DoDynamic()

	Dim RetVal&, ErrorCode          As Long
	Dim strDatabasesXML$, dbs$, db  As String
	Dim Util#, free#, total         As Double
	Dim oXML                        As Object
	Dim oRowNL                      As Object
 	Dim UserName$, passwd           As String
	Dim indx&, I&, J&, K&, L&, newdim&, numdb&, preNumDB As Long
 	Dim label$, resname$, legend$, AgtMsg$, ErrorMsg As String
	Dim  strAuthErr As String 	
	'192968
	Dim freeErrorCode As Long
	Dim freeErrorMsg As string 
	Dim subExit As Boolean 
	subExit = false
	
	passwd = "" 
	UserName = UName
	
	If IterationCount() = 1 Then
		InitDynamic
	Else
		For I = 1 To g_objcnt

                     ' ENG178971 - Only run rest of iteration if node is active
                If IOwnNode(g_objs(I).ServName) Then

                  'label = "sql$" & g_objs(I).ServName
      			'RetVal = GetContextEx ("label", label, "sub-label", UserName, "val1", passwd)
      			'resname = "SQLT_DatabaseF = #" & g_DynamicObjs(I).ObjId & ":" & g_DynamicObjs(I).FullObj
      			'ENG207398
      			label = "sql$" & g_objs(I).ServName
					resname = "SQLT_DatabaseF = #" & g_objs(I).ObjId & ":" & g_objs(I).FullObj
				
        		If (UserName <> "") Then
  	    		RetVal = GetContextEx ("label", label, "sub-label", UserName, "val1", passwd)
				End If 
				If UserName <> "" And passwd = "" Then
    				
		            strAuthErr = "Warning - Unable to retrieve a password for" 
		            strAuthErr = strAuthErr & "SQL login " & UserName & ", so attempting to use Windows" 
		            strAuthErr = strAuthErr & " authentication."
		            MSActions PRM_KSERR, "SQL authentication failed for @" & g_objs(I).ServName, AKPID, resname, strAuthErr
        			UserName = ""
 		       End If 
		          GetSQLVersion g_objs(I).ServName, UserName, passwd, resname, subExit           
		          If subExit = true Then
		          	Exit Sub 
 		       End If 

      			' Get the database names.
      			'If (CompVal(version, "6.0") = 2) Then
      		        GetDBName g_objs(I).ServName, UserName, passwd, ErrorCode, ErrorMsg, dbs    			
      			'Else
      			'	GetDbName4 g_objs(I).ServName,UserName,passwd, ErrorCode, ErrorMsg, strDatabasesXML			

      			'End If
      			
      			If ErrorCode = -1 Then
      				DynamicDataEvent resname, db, 0, 0, ErrorCode, ErrorMsg, g_objs(I).ServName, g_objs(I).ServName & db, g_DynamicObjs(I).FullObj
      			End If
      '			crs : 18904 
      			'If (CompVal(version, "6.0") = 2) Then
      				numdb = ItemCount(dbs, ",") - 1
      			'Else
      			'
      			'	Set oXML = CreateObject("MSXML.DomDocument")
      			'	oXML.loadXML strDatabasesXML
      			'	Set oRowNL = oXML.getElementsByTagName("DATABASE")
      			'	numdb = oRowNL.length
      			'End If
      						
      			If ArrayDims(preDB) Then
      				preNumDB = UBound(preDB)
      			Else
      				preNumDB = 0
      			End If

      			For J = 1 To numdb
      				'If (CompVal(version, "6.0") = 2) Then
      					db = Item$(dbs, J,, ",")
      				'Else
      				'	db = oRowNL.Item(J-1).Text				
      				'End If
      				For K = 1 To ExcludeItems
      					If StrComp(db, Item$(EXCLUDE, K,, ","), 1) = 0 Then GoTo NextDB
      				Next K
      				
      				For K1 = 1 To ExcludeItems
						    Dim dbSpace As string
						    dbSpace = Item$(EXCLUDE, K1,, ",")
						    qtrace "Data base " & dbSpace
      					If db Like(dbSpace) Then Goto NextDB 
      				Next K1
		
      				'If db Like(EXCLUDE) Then GoTo NextDB
      				'192968
      	
										
						 freeErrorCode = SQL.IsDBAlive(g_objs(I).ServName, UserName, passwd, db, freeErrorMsg)
				 
	 	    	   
				 	     If freeErrorCode <> 0 And freeErrorCode <> DB_MIRROR And freeErrorCode <> DB_WITNESS Then
								 
		                    If DO_OFFLINEEVENT = "y" Then 
	                                								 
								 CreateEvent PRM_KSERR, "Error: DB " &db & " is offline @" & g_objs(I).ServName, AKPID, resname, 0, db & " database cannot be opened because it is offline/deleted", "", 0, False, False    			

							End If 
						 Goto NextDB
									 
						 End If 
      				

      				For L = 1 To preNumDB
      					If StrComp(db, preDB(L).DB, 1) = 0 Then
      						If preDB(L).ServId = g_objs(I).ObjId Then

                                  GetSpaceAvail g_objs(I).ServName, UserName, passwd, db, total, Util, ErrorCode, ErrorMsg, free 
      							
      							preDB(L).GrowthRate = Util - preDB(L).Util
      							preDB(L).Util = Util

      							DynamicDataEvent resname, db, preDB(L).GrowthRate, Util, ErrorCode, ErrorMsg, g_objs(I).ServName, g_objs(I).ServName & db, g_DynamicObjs(I).FullObj

      							GoTo NextDB
      						End If
      					End If
      				Next L

      				' New Database for this SQL Server,  append to the end of array
      				indx = preNumDB + 1
      				ReDim Preserve preDB(indx)
      				preDB(indx).ServId = g_objs(I).ObjId
      				preDB(indx).DB = db
      				preDB(indx).GrowthRate = 0
      				Dim dblTempUtil As Double

                                      GetSpaceAvail g_objs(I).ServName, UserName, passwd, db, total, Util, ErrorCode, ErrorMsg, free 				
      				preDB(indx).Util = dblTempUtil                

      				DynamicDataEvent resname, db, 0, preDB(indx).Util, ErrorCode, ErrorMsg, g_objs(I).ServName, g_objs(I).ServName & db, g_DynamicObjs(I).FullObj

                                  NextDB:
      	 		Next J
                              
                     End If         
                     
           NextObj:
	   	Next I
	End If
End Sub

Function MyGetProgID ( _
	progid As String) As String
	
	Dim strVersion As String

	MCVersion "netiqmc.exe", strVersion
	MyGetProgID = MCGetMOID (progid,AppManID)
End Function

Sub Main2()
	Dim RetVal&, ErrorCode  As Long
	Dim ErrorMsg            As String
 	Dim UserName$, passwd   As String
	Dim I                   As Long
	Dim free#, total#, Util As Double
 	Dim label$, resname$, AgtMsg$, legend As String	
	Dim strSQLServer
	Dim bExcludeDb 
	Dim strAuthErr As String 
	
		'192968
	Dim freeErrorCode As Long 
	Dim freeErrorMsg As string 
	Dim subExit As Boolean 
	subExit = false
	
	If SQLT_DatabaseF <> "" Then
		If Instr(SQLT_DatabaseF, ":") > 0 Then
			strSQLServer = Item$(SQLT_DatabaseF, 2,,":")
		Else
			strSQLServer = SQLT_DatabaseF
		End If
	Else
		strSQLServer = Item$(SQLT_DatabaseObj, 2,, ":") ' We always drop on an object at least!
	End If

	resname = "SQLT_Server = SQL Server:" & strSQLServer
  
  If IterationCount() = 1 Then    
		version = ""
		MCVersion "qsqla.dll", version
	
		progid = MyGetProgId("NetiQAgent.SQL")
		Set SQL = CreateObject(progid)
		Set Space =  SQL.Space
	
		dynamicDb = False
		If ((DYNAMIC = "y") And (SQLT_DatabaseF <> "")) Then
			dynamicDb = True
		End If
				
		' Parse the obj list
		If dynamicDb = False Then	
			g_objcnt = ItemCount(SQLT_DatabaseObj, "~")
			ReDim Preserve g_objs(g_objcnt)
			ReDim Preserve preDB(g_objcnt)
			ParseObj 2, 4, 5, SQLT_DatabaseObj
		Else
			g_objcnt = ItemCount(SQLT_DatabaseF, "~")
			ReDim Preserve g_objs(g_objcnt)
			ParseObj 2, 3, 4, SQLT_DatabaseF
			
			g_DynamicObjCnt = ItemCount(SQLT_DatabaseObj, "~")
			Redim Preserve g_DynamicObjs(g_DynamicObjCnt)

			DynamicParseObj 2, 4, 5, SQLT_DatabaseObj
		End If
		g_strResname = resname	
		g_blnUseFailoverAPI = UseClusterFailoverAPI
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
			'label = "sql$" & g_objs(I).ServName
			'RetVal = GetContextEx ("label", label, "sub-label", UserName, "val1", passwd)
			'ENG207398
			label = "sql$" & g_objs(I).ServName
        	
        	If (UserName <> "") Then
  	    	RetVal = GetContextEx ("label", label, "sub-label", UserName, "val1", passwd)
			End If 
			If UserName <> "" And passwd = "" Then
    			
		       strAuthErr = "Warning - Unable to retrieve a password for" 
		       strAuthErr = strAuthErr & "SQL login " & UserName & ", so attempting to use Windows" 
		       strAuthErr = strAuthErr & " authentication."
		       MSActions PRM_KSERR, "SQL authentication failed for @" & g_objs(I).ServName, AKPID, resname, strAuthErr
        	   UserName = ""
          End If 

		GetSQLVersion g_objs(I).ServName, UserName, passwd, resname, subExit           
		  If subExit = true Then
			Exit Sub 
		  End If  
		   For K = 1 To ExcludeItems
		       If StrComp(g_objs(I).ObjName, Item$(EXCLUDE, K,, ","), 1) = 0 Then bExcludeDb = true
	        Next K
	        
		  For K1 = 1 To ExcludeItems
			    Dim dbSpace As string
			    dbSpace = Item$(EXCLUDE, K1,, ",")
			    qtrace "Data base " & dbSpace
				If g_objs(I).ObjName Like(dbSpace) Then  bExcludeDb = true 
		  Next K1
		
	        'If g_objs(I).ObjName Like(EXCLUDE) Then bExcludeDb = true
	        '192968
										
				 freeErrorCode = SQL.IsDBAlive(g_objs(I).ServName, UserName, passwd, g_objs(I).ObjName, freeErrorMsg)
				 
	 	    	   
               If freeErrorCode <> 0 And freeErrorCode <> DB_MIRROR And freeErrorCode <> DB_WITNESS Then
								 
                  If DO_OFFLINEEVENT = "y" Then 
	                                								 
						 CreateEvent PRM_KSERR, "Error: DB " & g_objs(I).ObjName & " is offline @" & g_objs(I).ServName, AKPID, resname, 0, g_objs(I).ObjName & " database cannot be opened because it is offline/deleted", "", 0, False, False    			

					End If 
				 Goto SkipThisDb
									 
				 End If 
	        
	        If bExcludeDb = false Then       	
 	        	GetSpaceAvail g_objs(I).ServName, UserName, passwd, g_objs(I).ObjName, _
          	              total, Util, ErrorCode, ErrorMsg, free 
				If IterationCount() = 1 Then
					preDB(I).DB = g_objs(I).ObjName
					preDB(I).GrowthRate = 0
				Else
					preDB(I).GrowthRate = Util - preDB(I).Util
				End If
				preDB(I).Util = Util
				resname = "SQLT_DatabaseObj = #" & g_objs(I).ObjId & ":" & g_objs(I).FullObj
				DataEvent resname, preDB(I).GrowthRate, Util, ErrorCode, ErrorMsg, I
			Else
				bExcludeDb = false
			End If 
			SkipThisDb:		
		End If
	Next I

End Sub

Sub Main()
	Dim resname          As string
	Dim strDetailMessage As string
  Main2
      
  Set objDynamicLegend = Nothing
End Sub


]]>
</Script>
</ScriptDef>

