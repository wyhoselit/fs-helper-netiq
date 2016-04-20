<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>Ascenlink_Link_Util_bits[163.29.204.253-1]</Name>
  <Desc>Monitors links on a single network device.</Desc>
  <Version>
    <AppManID>7.0.0.0</AppManID>
    <KSVerID>1.5</KSVerID>
  </Version>
  <NeedPWD>0</NeedPWD>
  <AdminOnly>0</AdminOnly>
  <UnixOnly>0</UnixOnly>
  <DataSrcID>0</DataSrcID>
  <Platform>-1</Platform>
  <OptionExplicit>0</OptionExplicit>
</KSID>

<ObjType fullpath="0" dropfolderlist="0" styleversion="3">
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
  <Desc>Monitors links on a single network device for bandwidth utilization, byte rates. Raises an event if bandwidth utilization exceed the threshold. Creates data streams for bandwidth utilization (%), bytes sent (bytes/sec), bytes received (bytes/sec).</Desc>
  <Param name="OID">
    <Desc>MIB object identifier</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>128</Size>
    <Value>.1.3.6.1.2.1.2.2.1.8.</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_HIDDEN(0)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Agent">
    <Desc>SNMP agent</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>128</Size>
    <Value>163.29.204.253</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="CommunityStr">
    <Desc>Community string</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>128</Size>
    <Value>pubaidc</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Interfaces">
    <Desc>Interface Index Only Support Single Interface</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>100</Size>
    <Value>1</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_FOLDER_UTIL">
    <Desc>Link Utilization</Desc>
    <Type>String</Type>
    <Size>128</Size>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_EVENTS">
    <Desc>Raise events? (y/n)</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_SEV">
    <Desc>Event severity when interface goes down (0 for no event)</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>40</Max>
    <Value>5</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <Parent>PRM_FOLDER_UTIL</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_COLLECT">
    <Desc>Collect data? (y/n)</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>PRM_FOLDER_UTIL</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Operation">
    <Desc>Operation, Get or GetNext</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>10</Size>
    <Value>get</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(0)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Retry">
    <Desc>Retry</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>999999</Max>
    <Value>3</Value>
    <Unit> # </Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(0)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Timeout">
    <Desc>Timeout in seconds</Desc>
    <Type>Integer</Type>
    <Value>5</Value>
    <Unit> # </Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(0)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Message">
    <Desc>Message</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>200</Size>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(0)</I_Type>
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
  <Param name="DefaultRediscoveryTimeout">
    <Desc>Discovery timeout</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Value>10</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DefaultJobTimeout">
    <Desc>Discovery timeout</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Value>10</Value>
    <Unit>m</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN(1)</I_Type>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_MONITOR_BANDWIDTH">
    <Desc>Monitor link utilization? (y/n)</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>PRM_FOLDER_UTIL</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_COLLECT_BANDWIDTH">
    <Desc>Collect data for bandwidth utilization? (y/n)</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>PRM_FOLDER_UTIL</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_THRESHOLD_BANDWIDTH">
    <Desc>Threshold - Maximum bandwidth utilization</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>100</Max>
    <Value>80</Value>
    <Unit>Percent</Unit>
    <ReqInput>0</ReqInput>
    <Parent>PRM_FOLDER_UTIL</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_SEV_BANDWIDTH">
    <Desc>Event severity when bandwidth utilization exceeds threshold (0 for no event)</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>40</Max>
    <Value>10</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <Parent>PRM_FOLDER_UTIL</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_COLLECT_BYTES">
    <Desc>Collect data for bits sent/received? (y/n)</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>PRM_FOLDER_UTIL</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_COLLECT_INOUT">
    <Desc>Collect data for inbound/outbound bandwidth utilization? (y/n)</Desc>
    <Delim>^</Delim>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>PRM_FOLDER_UTIL</Parent>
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
    <NoArchiveDetail>1</NoArchiveDetail>
    <ReportArchive>0</ReportArchive>
  </DataOp>
</AdvanceConfig>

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
Dim Severity  As Long 
Dim objectID 	As String
	
Const UNITMIBVALUE		As String 	= "^^mibvalue"
Const TYPE_NUMERICAL 	As Long 	= 1
Const TYPE_STRING    	As Long 	= 2
Const Success_Value  	As Long 	= 100
Const Failure_Value  	As Long 	= 0
Const V3 				As String	= "3.0"
Const Delim = ","
Dim lastRun
Dim currentRun
Dim lastInOctets
Dim lastOutOctets

Const EVENT_ID = 1000
Const eventSource = "NetIQ::NetworkDevice"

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

	'If Operation = "get"  Then
		sValue = SNOBJ.GetLong(strMib, Agent, Community, Timeout, Retry, strType, lErrorCode, strErrorMsg)
	'Else
	'	sValue = SNOBJ.GetnextLong(strMib, "", Agent, Community, Timeout, Retry, basenext, instnext, samebase, strType, lErrorCode, strErrorMsg)
	'	strMib = basenext
	'End If

	If lErrorCode <> 0 Then
		detailmsg = "Failed to get OID=" & strMib & ": errcode = " & CStr(lErrorCode) & ", errmsg = " & strErrorMsg
 		'MSActions Severity, "SNMP Not Functional", AKPID, objects, detailmsg
 		MyCreateEvent Severity, "SNMP Not Functional", detailmsg, objects,0 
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
	


	currentRun = Now

	myOid = OID
	iterCount  = IterationCount() 

	If IterationCount() = 1 Then
		Severity = 5
	 	lastRun = currentRun
		objectList = NETWORKDEVICE
	End If
	
      objectCount = ItemCount(objectList, Delim)
      objectsLen = Len(objectList)

           
	version = ""
	MCVersion "netiqmc.exe", version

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
	
		Dim NamevalueType As string
		Dim thisName As Variant
		Dim ret1			As Long
		Dim AdminvalueType As string
		Dim adminStatus As Variant
		Dim ret2			As Long
		ret = SnmpOperation(".1.3.6.1.2.1.1.5.0",valueType, value)
		devName = Agent
		If ret <> 0 Then
			errorOut = FALSE 
			GoTo OUT
		End If 
		
	objectID = "NETWORKDEVICE = " & devName
	
	'For I = 1 To ItemCount(Interfaces, ",")
		'ifaceNumber = Item$(Interfaces, I,, ",")
		ifaceNumber = Interfaces
		ret = SnmpOperation(".1.3.6.1.2.1.2.2.1.10." & ifaceNumber , valueType, value)
		If ret <> 0 Then
			errorOut = FALSE 
			GoTo OUT
		End If 
		inOctets = value
		ret = SnmpOperation(".1.3.6.1.2.1.2.2.1.5." & ifaceNumber , valueType, value)
		ifSpeed = value
		If ret <> 0 Then
			errorOut = FALSE 
			GoTo OUT
		End If 
		ret = SnmpOperation(".1.3.6.1.2.1.2.2.1.16." & ifaceNumber , valueType, value)
		If ret <> 0 Then
			errorOut = FALSE 
			GoTo OUT
		End If 
		outOctets = value
		
		ret = SnmpOperation(".1.3.6.1.2.1.2.2.1.8." & ifaceNumber , valueType, value)
		operStatus = value
		If ret <> 0 Then
			errorOut = FALSE 
			GoTo OUT
		End If 
		
		ret = SnmpOperation(".1.3.6.1.2.1.2.2.1.2." & ifaceNumber , valueType, value)
		ifaceName = value
		If ret <> 0 Then
			errorOut = FALSE 
			GoTo OUT
		End If 
		

		
		maxBandwidth = ifSpeed 
		inBits = (inOctets - lastinOctets  ) 
		outBits = ( outOctets -lastOutOctets)  
		totalBits = inBits + outBits

               threshold = PRM_THRESHOLD_BANDWIDTH        
                       
		
		timeElapsed = DateDiff("s", lastRun, currentRun)
          inBitsRate = 0
          outBitsRate = 0
          totalBitsRate = 0
          maxBitsRate = 0
         
          If timeElapsed <> 0 Then

              inBitsRate = inBits / timeElapsed

              outBitsRate = outBits / timeElapsed

              totalBitsRate = totalBits / timeElapsed

             ' maxBitsRate = maxBits / timeElapsed

          End If
          bandwidthUtil = 0
          inUtil = 0
          outUtil = 0
          
          If maxBandwidth > 0 Then

              inUtil = (inBitsRate / maxBandwidth) * 100
              outUtil = (outBitsRate / maxBandwidth) * 100
              bandwidthUtil = (totalBitsRate / maxBandwidth) * 100
          End If

			inUtil8 = (inBitsRate *8*100 /maxBandwidth )
			outUtil8 = (outBitsRate *8*100/maxBandwidth )
                      eventMsg = "Debug [" & devName & " - " & ifaceName & "]"

                      detailMsg = "Bandwidth utilization exceeded threshold." & ebCrLf & _
                          "Bandwidth utilization of " & Format$(bandwidthUtil,"0.00") & "% exceeded threshold of " & threshold & "%." & ebCrLf & ebCrLf & _
                          "Device: " & devName & ebCrLf & _
                          "link: " & ifaceName & ebCrLf & _
                          "Interface index: " & ifaceNumber & ebCrLf & _
                          "Bandwidth utilization: " & Format$(bandwidthUtil, "0.00") & "%" & ebCrLf & _
                          "    Inbound: " & inUtil &"%" & ebCrLf & _
                          "    Outbound: " & outUtil &"%" & ebCrLf & _
                          "    Inbound8: " & inUtil8 &"%" & ebCrLf & _
                          "    Outbound8: " & outUtil8 &"%" & ebCrLf & _
                          "    Inbit: " & inBits & ebCrLf & _
                          "    Outbit: " & outBits & ebCrLf & _
                          "    timeElapsed: " & timeElapsed  & ebCrLf & _
                          "Bandwidth utilization threshold: " & threshold & "%" & ebCrLf & _
                          "Bits received: " & Format$(inBits, "0") & " (" & Format$(inBitsRate, "0.00") & " Bits/sec)" & ebCrLf & _
                          "Bits sent: " & Format$(outBits, "0") & " (" & Format$(outBitsRate, "0.00") & " Bits/sec)"

                       'MSActions PRM_SEV_BANDWIDTH, eventMsg, AKPID, objectID, detailMsg
                       MyCreateEvent PRM_SEV_BANDWIDTH, eventMsg, detailMsg , objectID,0 


          If (operStatus = 1) Then
               
	          If iterCount <> 1 Then 
   
                 If (bandwidthUtil > PRM_THRESHOLD_BANDWIDTH And inBits >= 0 And  outBits >= 0) Then

                      eventMsg = "Bandwidth utilization exceeded threshold [" & devName & " - " & ifaceName & "]"

                      detailMsg = "Bandwidth utilization exceeded threshold." & ebCrLf & _
                          "Bandwidth utilization of " & Format$(bandwidthUtil,"0.00") & "% exceeded threshold of " & threshold & "%." & ebCrLf & ebCrLf & _
                          "Device: " & devName & ebCrLf & _
                          "link: " & ifaceName & ebCrLf & _
                          "Interface index: " & ifaceNumber & ebCrLf & _
                          "Bandwidth utilization: " & Format$(bandwidthUtil, "0.00") & "%" & ebCrLf & _
                          "    Inbound: " & Format$(inUtil, "0.00") & "%" & ebCrLf & _
                          "    Outbound: " & Format$(outUtil, "0.00") & "%" & ebCrLf & _
                          "Bandwidth utilization threshold: " & threshold & "%" & ebCrLf & _
                          "Bits received: " & Format$(inBits, "0") & " (" & Format$(inBitsRate, "0.00") & " Bits/sec)" & ebCrLf & _
                          "Bits sent: " & Format$(outBits, "0") & " (" & Format$(outBitsRate, "0.00") & " Bits/sec)"

                       'MSActions PRM_SEV_BANDWIDTH, eventMsg, AKPID, objectID, detailMsg
                       MyCreateEvent PRM_SEV_BANDWIDTH, eventMsg, detailMsg , objectID,0 
                  End If

                  Dim streamID
                  Dim legend
                  Dim dynaLegend

                  If (PRM_COLLECT_BANDWIDTH  = "y" And bandwidthUtil >= 0 ) Then

                      streamID = Agent & "::lanlink::" & ifaceNumber & "::bandwidthutil"
                      legend = "Bandwidth utilization [" & devName & " - " & ifaceName & "] (%)"
                      dynaLegend = legend

                      CreateData streamID, legend, dynaLegend, objectID, bandwidthUtil, "", 0

                  End If

                  If (PRM_COLLECT_BYTES = "y" And inBitsRate >= 0 And  outBitsRate >= 0 ) Then

                      streamID = Agent & "::lanlink::" & ifaceNumber & "::Bitssent"
                      legend = "Bits sent [" & devName & " - " & ifaceName & "] (Bits/sec)"
                      dynaLegend = legend

                      CreateData streamID, legend, dynaLegend, objectID, outBitsRate, "", 0

                      streamID = Agent & "::lanlink::" & ifaceNumber & "::Bitsreceived"
                      legend = "Bits received [" & devName & " - " & ifaceName & "] (Bits/sec)"
                      dynaLegend = legend

                      CreateData streamID, legend, dynaLegend, objectID, inBitsRate, "", 0

                  End If

                  If (PRM_COLLECT_INOUT = "y" And inUtil >= 0 And  outUtil >= 0) Then

                      streamID = Agent & "::lanlink::" & ifaceNumber & "::inbandwidth"
                      legend = "Bandwidth inbound utilization [" & devName & " - " & ifaceName & "] (%)"
                      dynaLegend = legend

                      CreateData streamID, legend, dynaLegend, objectID, inUtil, "", 0

                      streamID = Agent & "::lanlink::" & ifaceNumber & "::outbandwidth"
                      legend = "Bandwidth outbound utilization [" & devName & " - " & ifaceName & "] (%)"
                      dynaLegend = legend

                      CreateData streamID, legend, dynaLegend, objectID, outUtil, "", 0

                  End If

              End If

          ElseIf (operStatus = 5) Then ' link dormant

              If (iterCount = 2) Then

                  eventMsg = "Link dormant [" & devName & " - " & ifaceName & "]"

                  detailMsg = "Link dormant." & ebCrLf & ebCrLf & _
                      "Device: " & devName & ebCrLf & _
                      "Link: " & ifaceName & ebCrLf & _
                      "Interface index: " & ifaceNumber

					MyCreateEvent PRM_SEV, eventMsg, detailMsg , objectID,0 
					
              End If

          Else ' link not operational

              If (iterCount = 2) Then

                  eventMsg = "Link down[" & devName & " - " & ifaceName & "]"

                  detailMsg = "Link down." & ebCrLf & ebCrLf & _
                      "Device: " & devName & ebCrLf & _
                      "Link: " & ifaceName & ebCrLf & _
                      "Interface index: " & ifaceNumber

'					MSActions PRM_SEV , eventMsg, AKPID, objectID, detailMsg
					MyCreateEvent PRM_SEV, eventMsg, detailMsg , objectID,0 
              End If

          End If



		
	'Next I
	

	errorOut = FALSE
OUT:
	If (errorOut = TRUE) Then
		Err.Description = eventMsg & " " & detailMsg	   
		Err.raise 4103
	End If
	
	lastRun = currentRun
   	lastInOctets = inOctets
	lastOutOctets = outOctets
			  
End Sub


]]>
</Script>
</ScriptDef>

