<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>General_SNMPGet</Name>
  <Desc>Monitors the CPU Usage for ascenlink</Desc>
  <Version>
    <AppManID>7.0.0.0</AppManID>
    <KSVerID>1.1</KSVerID>
  </Version>
  <NeedPWD>0</NeedPWD>
  <AdminOnly>0</AdminOnly>
  <UnixOnly>0</UnixOnly>
  <DataSrcID>0</DataSrcID>
  <Platform>-1</Platform>
  <OptionExplicit>0</OptionExplicit>
</KSID>

<ObjType fullpath="0" dropfolderlist="0" styleversion="3">
  <Type name="NT_MachineFolder"></Type>
  <Type name="NETWORKDEVICE"></Type>
</ObjType>

<Schedule>
  <Default type="interval" runmode="sched">
    <Interval>
      <Hour>0</Hour>
      <Minute>5</Minute>
      <Second>0</Second>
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
  <Desc>Monitors the number of hours a network device has been operational. Raises an event if the device reboots. Creates a data stream for uptime (hours).</Desc>
  <Param name="OID">
    <Desc>MIB object identifier</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>128</Size>
    <Range></Range>
    <Unit></Unit>
    <Value>.1.3.6.1.4.1.8837.4.1.3.3.0</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_HIDDEN(0)</I_Type>
    <Parent></Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="Agent">
    <Desc>SNMP agent</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>128</Size>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="CommunityStr">
    <Desc>Community string</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>128</Size>
    <Value>public</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_GENERATE_ONE_TIME_EVENTS">
    <Desc>Raise one-time events? (y/n)</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Unit></Unit>
    <Value>n</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent></Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="THRESHOLD">
    <Desc>CPU Threshold</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>100</Max>
    <Value>95</Value>
    <Unit>%</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent></Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="PRM_SEV_CPU">
    <Desc>Event severity when cpu over threshold</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>40</Max>
    <Value>5</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent>PRM_FOLDER_UTIL</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="PRM_COLLECT">
    <Desc>Collect data? (y/n)</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Unit></Unit>
    <Value>n</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>PRM_FOLDER_UTIL</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="Operation">
    <Desc>Operation, Get or GetNext</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>10</Size>
    <Range></Range>
    <Unit></Unit>
    <Value>get</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(0)</I_Type>
    <Parent></Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="Retry">
    <Desc>Retry</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>999999</Max>
    <Value>3</Value>
    <Unit> # </Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(0)</I_Type>
    <Parent></Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="Timeout">
    <Desc>Timeout in seconds</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Value>5</Value>
    <Unit> # </Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(0)</I_Type>
    <Parent></Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="Message">
    <Desc>Message</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>200</Size>
    <Range></Range>
    <Unit></Unit>
    <Value></Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(0)</I_Type>
    <Parent></Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="AKPID">
    <Desc>Action taken</Desc>
    <Delim></Delim>
    <Range></Range>
    <Unit></Unit>
    <Value>AKP_NULL</Value>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent></Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="DefaultRediscoveryTimeout">
    <Desc>Discovery timeout</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>0</Min>
    <Value>10</Value>
    <Unit></Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Parent></Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="DefaultJobTimeout">
    <Desc>Discovery timeout</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>0</Min>
    <Value>10</Value>
    <Unit>m</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Parent></Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
</Parameter>

<ActionDef></ActionDef>

<AdvanceConfig></AdvanceConfig>

<ScriptDef>
  <Script language="BasicScript">
<![CDATA[
'### Please do not remove the following comments.
'### Version string added by setQMLVersion.exe during build process.
'### Copyright (c) 2006 NetIQ Corporation. All rights reserved.
'### VERSION: 7.0.172.0
'### Copyright (c) 1995 - 2004 NetIQ Corp. All rights reserved.
'###
'### Filename:  General_SNMPGet.qml
'### Branch:    main
'### $Revision: #1 $
'###
'### General_SNMPGet.ebs
'###
Dim NT			As Object
Dim SNOBJ		As Object		' Snmp Object
Dim Community	As String
Dim objects		As String

Const UNITMIBVALUE		As String 	= "^^mibvalue"
Const TYPE_NUMERICAL 	As Long 	= 1
Const TYPE_STRING    	As Long 	= 2
Const Success_Value  	As Long 	= 100
Const Failure_Value  	As Long 	= 0
Const V3 				As String	= "3.0"
Const Delim = ","

Dim Severity 
Function MyGetProgID(progid As String) As String
	Dim version As String

	MCVersion "netiqmc.exe", version

	If version < "3.0" Then
		MyGetProgID = progid
	Else
		MyGetProgID = MCGetMOID (progid,AppManID)
	End If

	
End Function

Const MIN_MC_VERSION = "4.5"
Dim bCreateProxyEvent As Boolean

Sub CheckagentVersion ()

	Dim version As String

	MCVersion "netiqmc.exe", version
	
	' sheduled and ad-hoc maintenance
	If version < MIN_MC_VERSION Then
		bCreateProxyEvent = false
	Else
		bCreateProxyEvent = true	
	End If
	
End Sub

Sub MyCreateEvent(i_nSeverity As Long, i_strShortMsg As string, i_strDetailMsg As string,i_strObj As string, i_nEventID As Long)
	
	If bCreateProxyEvent = false Then
		MSActions i_nSeverity, i_strShortMsg, AKPID, i_strObj, i_strDetailMsg
	Else
		' create proxy event To support proxy maintenance
		CreateProxyEvent i_nSeverity, i_strShortMsg, AKPID, i_strObj, 0, i_strDetailMsg, "", i_nEventID, 0, false
	End If
End Sub


Function SnmpOperation (Byref strMib As String, strType As String, sValue As Variant) As Long
	Dim strErrorMsg	As String
	Dim detailmsg	As String
	Dim lErrorCode	As Long
	Dim basenext	As String
	Dim instnext 	As String
	Dim samebase 	As Long

	If Operation = "get"  Then
		sValue = SNOBJ.GetLong(strMib, Agent, Community, Timeout, Retry, strType, lErrorCode, strErrorMsg)
	Else
		sValue = SNOBJ.GetnextLong(strMib, "", Agent, Community, Timeout, Retry, basenext, instnext, samebase, strType, lErrorCode, strErrorMsg)
		strMib = basenext
	End If

	If lErrorCode <> 0 Then
		detailmsg = "Failed to get OID=" & strMib & ": errcode = " & CStr(lErrorCode) & ", errmsg = " & strErrorMsg
 		'MSActions Severity, "SNMP Not Functional", AKPID, objects, detailmsg
 		MyCreateEvent  5, "SNMP Not Functional", detailmsg, objects ,0   
 		
	End If

	SnmpOperation = lErrorCode
End Function


Sub Main()
	Dim errorOut	As Boolean
	Dim doEvent		As Boolean
	Dim match		As Boolean
	Dim exitCode	As Long
	Dim vType		As Long
	Dim ret			As Long
	Dim value		As Variant
	Dim eventMsg	As String
	Dim detailMsg	As String
	Dim valueType	As String
	Dim version		As String
    Dim progid		As String
	Dim myOid		As String
	Dim retCode		As Boolean
	Dim ObjectID 	As String
	myOid = OID

	If IterationCount() = 1 Then
		Severity = 5
		objects = NETWORKDEVICE
	End If
	
           
	version = ""
	MCVersion "netiqmc.exe", version
	If version < MIN_MC_VERSION Then
		bCreateProxyEvent = false
	Else
		bCreateProxyEvent = true	
	End If
	
  If IterationCount() = 1 Then
      If version < V3 Then
        progid = MyGetProgId  ("NetiQAgent.NT")

		  Set NT = CreateObject(progid)
		  Set SNOBJ = NT.Snmp
	    Else
		  progid = MyGetProgId  ("NetiQAgent.SNMP")

		  Set SNOBJ = CreateObject (progid)
   	End If
  End If


	Community=CommunityStr

	If Community = "" Then
		If version >= V3 Then
			dreturn = GetContext("snmp", "community", Community)

			If Community = ""  Then
				Community = "public"
			End If
		End If
	End If

	errorOut = TRUE
	valueType = ""
 
	If (Operation <> "get" And Operation <> "getnext")  Then
		eventMsg = "Invalid operation " & Operation
		GoTo OUT
	End If
	
		ret = SnmpOperation(".1.3.6.1.4.1.8837.4.1.1.1.0",valueType, value)
		devName = value
		If ret <> 0 Then
			errorOut = FALSE 
			GoTo OUT
		End If 
		devName = Agent
		objectID = "UNIX_MachineFolder = " & devName
		
		
	ret = SnmpOperation(myOid, valueType, value)
	
	
	If (valueType = "COUNTER" Or valueType = "TIMETICKS" Or valueType = "GAUGE" Or _
	    valueType = "INTEGER") Then
		vType = TYPE_NUMERICAL
		value = Val(value)
	Else
		vType = TYPE_STRING
	End If

	
	
	' do graph - based on type 
	If  PRM_COLLECT = "y" Then
	       streamID = Agent & "::cpu"
          legend = "Device CpuLoad [" & devName & "] %"
          dynaLegend = legend

          CreateData streamID, legend, dynaLegend, objects, value, "", 0
          

	End If	

	If ret <> 0 Then
		errorOut = FALSE 
		GoTo OUT
	End If 

	scriptInterval = GetScriptInterval()

	If( value > THRESHOLD ) Then
	
			eventMsg = "CPU Loading over Threshold [" & devName & "]"
	        detailMsg = "CPU Loading ["& Format$(value, "0.00") &"%] over Threshold ["& THRESHOLD &"]."  & ebCrLf & _
                      "Device: " & devName & ebCrLf &  _
                      "IP address: " & Agent & ebCrLf 
			'MSActions PRM_SEV_UPTIME, eventMsg, AKPID, objects, detailMsg
			MyCreateEvent  PRM_SEV_CPU, eventMsg, detailMsg, objectID ,0      
	End If				


	errorOut = FALSE
OUT:
	If (errorOut = TRUE) Then
		Err.Description = eventMsg & " " & detailMsg	   
		Err.raise 4103
	End If
End Sub




]]>
</Script>
</ScriptDef>

