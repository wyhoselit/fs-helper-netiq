<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>FS_NSPing_MachineGroup</Name>
  <Desc>NSPing V9.18.0918.32 Eng Edition: Run Ping to server or device, verify Availability and Response time.</Desc>
  <Version>
    <AppManID>9.18.0918.032</AppManID>
    <KSVerID>1.13</KSVerID>
  </Version>
  <NeedPWD>0</NeedPWD>
  <AdminOnly>0</AdminOnly>
  <UnixOnly>0</UnixOnly>
  <DataSrcID>0</DataSrcID>
  <Platform>-1</Platform>
  <OptionExplicit>0</OptionExplicit>
  <OriginKSName>FS_GPG_NSPing_S_Simple</OriginKSName>
</KSID>

<ObjType fullpath="0" dropfolderlist="0" styleversion="3">
  <Type name="NT_MachineFolder"></Type>
  <Type name="NT_WindowsOS"></Type>
  <Type name="NT_MachineFolder"></Type>
  <Type name="NT_WindowsOS"></Type>
</ObjType>

<Schedule>
  <Default type="interval" runmode="immed">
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
  <Desc><![CDATA[Group Machine Format [serverA&serverB,serverC,serverD&serverE]  NSPing Eng Edition: Run ICMP Ping to server or device, verify the availability and response time. *V8.0.0 Note: 1. Use OSPing.dll technology. (You must install OSPingSetup.msi before use this KS) 2. NeSpeed Version 3. Extra double thresholds configure. (First threshold value must large than second threshold value) 4. Add ping timeout configure value. 5. Add send package size configure. (Max value to 128 bytes)]]></Desc>
  <Param name="CData_FDR">
    <Desc>Collect Data Configuration</Desc>
    <ReqInput>0</ReqInput>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DO_DATA">
    <Desc>Collect availability data?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>CData_FDR</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DO_RESPONSE">
    <Desc>Collect response time data?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>CData_FDR</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="CEvt_FDR">
    <Desc>Create Event Configuration</Desc>
    <ReqInput>0</ReqInput>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DO_AVEVENT">
    <Desc>Create availability event?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>CEvt_FDR</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DO_THEVENT1">
    <Desc>Create response time event level-1? (very slow)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>CEvt_FDR</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DO_THEVENT2">
    <Desc>Create response time event level-2? (slow)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>CEvt_FDR</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Sev_FDR">
    <Desc>Event Severity Configuration</Desc>
    <ReqInput>0</ReqInput>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Severity">
    <Desc>Availability severity?</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>5</Value>
    <Unit>Severity</Unit>
    <ReqInput>1</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>Sev_FDR</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Sev4time1">
    <Desc>Response time level-1 severity? (Severe)</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>22</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>Sev_FDR</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Sev4time2">
    <Desc>Response time level-2 severity? (Warning)</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>35</Value>
    <Unit>Severity</Unit>
    <ReqInput>1</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>Sev_FDR</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DNS_FDR">
    <Desc>Hostname Resolve Configuration</Desc>
    <ReqInput>0</ReqInput>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DO_IPRes">
    <Desc>Enable hostname resolve?</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>YNyn</Range>
    <Value>n</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>DNS_FDR</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Verify_FilePath">
    <Desc>Hostname to IP address resolve file location? (Ex:c:\hosts.txt)</Desc>
    <Type>String</Type>
    <Size>2000</Size>
    <Value>c:\WINDOWS\system32\drivers\etc\hosts</Value>
    <ReqInput>0</ReqInput>
    <Parent>DNS_FDR</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DevList_FDR">
    <Desc>Machine List Configuration</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="MachineList">
    <Desc><![CDATA[Machine list? (Hostname or IP address, separate with ',' no space) Group format ServerA&ServerB]]></Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>10000</Size>
    <Range></Range>
    <Unit></Unit>
    <Value><![CDATA[vm89n012,vm89n013,vm89n012&vm89n013]]></Value>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent>DevList_FDR</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="MachineFile">
    <Desc><![CDATA[Filename and path for machine list? (Ex:C:\Pinghosts.txt) Group Format: serverA&serverB]]></Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>2000</Size>
    <Range></Range>
    <Unit></Unit>
    <Value></Value>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent>DevList_FDR</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="ICMP_FDR">
    <Desc>Ping Configuration</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="TimeOut_Val">
    <Desc>Number of millisecond for ping timeout? (msec)</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>600000</Max>
    <Value>3000</Value>
    <Unit>msec</Unit>
    <ReqInput>1</ReqInput>
    <Parent>ICMP_FDR</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="NumPing">
    <Desc>Number of echo requests to send? (echo)</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>10</Max>
    <Value>4</Value>
    <Unit> count</Unit>
    <ReqInput>1</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>ICMP_FDR</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PK_Size">
    <Desc>How ICMP packet size to send? (bytes)</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>128</Max>
    <Value>8</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_COMBOBOX("4","8","16","32","64","128")</I_Type>
    <Parent>ICMP_FDR</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="TH_ResponseTime1">
    <Desc>Response time threshold value level-1 configure? (very slow)</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>1000000</Max>
    <Value>2500</Value>
    <Unit>msec</Unit>
    <ReqInput>0</ReqInput>
    <Parent>ICMP_FDR</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="TH_ResponseTime2">
    <Desc>Response time threshold value level-2 configure? (slow)</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>1000000</Max>
    <Value>1500</Value>
    <Unit>msec</Unit>
    <ReqInput>0</ReqInput>
    <Parent>ICMP_FDR</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="AKPID">
    <Desc>Action Taken</Desc>
    <Value>AKP_NULL</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Ma_FDR">
    <Desc>Check Maintenance Mode</Desc>
    <ReqInput>0</ReqInput>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Ma_enable">
    <Desc>Enable Maintenance mode check? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>Ma_FDR</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Ma_DBsrv">
    <Desc>NetiQ Repository Server Name? (ex: NetiQSrv)</Desc>
    <Type>String</Type>
    <Size>512</Size>
    <Value>x346d1</Value>
    <ReqInput>0</ReqInput>
    <Parent>Ma_FDR</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Ma_db">
    <Desc>QDB Name? (ex:qdb)</Desc>
    <Type>String</Type>
    <Size>256</Size>
    <Value>qdb</Value>
    <ReqInput>0</ReqInput>
    <Parent>Ma_FDR</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DB_Auth">
    <Desc>Authentication?(NT/SQL)</Desc>
    <Type>String</Type>
    <Size>6</Size>
    <Value>SQL</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_COMBOBOX("NT","SQL")</I_Type>
    <Parent>Ma_FDR</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Ma_username">
    <Desc>Logon User Name(SQL auth only)? (ex:sa)</Desc>
    <Type>String</Type>
    <Size>256</Size>
    <Value>netiq</Value>
    <ReqInput>0</ReqInput>
    <Parent>Ma_FDR</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Ma_pw">
    <Desc>User Password? (ex:password)</Desc>
    <Type>String</Type>
    <Size>1024</Size>
    <Value>netiq</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_EDIT(1)</I_Type>
    <Parent>Ma_FDR</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Ma_evt">
    <Desc>Enable Maintenance Mode Event and Data Collect? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>Ma_FDR</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Ma_sev">
    <Desc>Maintenace Mode severity level? (1-40)</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>35</Value>
    <Unit>sev</Unit>
    <ReqInput>1</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>Ma_FDR</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Ma_debug">
    <Desc>Maint Debug Mode? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>1</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>Ma_FDR</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="cintTraceLevel">
    <Desc>Tracing Level: Set to 1 for global ks tracing to the mctrace.log, 2 for Event and mctrace.log</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>2</Max>
    <Value>0</Value>
    <Unit></Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent></Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
</Parameter>

<ActionDef></ActionDef>

<AdvanceConfig>
  <EventOp>
    <OccurCnt nCount="1" nInterval="1">0</OccurCnt>
    <StateChange evtsev="25" autoack="1"></StateChange>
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
<![CDATA['### Copyright (c) 1996 - 2007 Foreshow Corp. All rights reserved.
'###
'### Filename:  GPG_NSPing.qml
'### Version: V9.18.0918.032
'### Date: 2018/09/17 add features slowhand ; 2013/11/18 release 4.0.1
'### Designer by N.H
'### Note: 1. Use dll(osping.dll) to check icmp response. please register component first.
'###       	  * Registe command: regsvr32 "c:\program files\netiq\appmanager\bin\osping.dll.
'###	   2. Add second threshold configure
'###	   3. Add hostname to ip address resolve
'###	   4. CHT version
'###	   5. Enable Maintence mode check
'###	  *6. Support to x64 os. 
'###	  	6.1. put OSICMP.dll and Ping.ocx to "c:\windows\SysWOW64\"
'###	  	6.2. run dos command (administrator right), go to "c:\windows\SysWOW64\", run both command like this:
'###	  		* C:\Windows\SysWOW64>regsvr32 c:\windows\SysWOW64\OSICMP.dll
'###	  		* C:\Windows\SysWOW64>regsvr32 c:\windows\SysWOW64\ping.ocx
'###       7. add machine group ping with format machine1&machine2

'Check Agent Version Declare
Const MIN_MC_VERSION = "4.5"
Dim bCreateProxyEvent As Boolean
'Check Machines List Declare
Private CMachineList$
Private numItems&
'General Declare
Const DATA_UPVALUE = 100	' Value 100 if up
Const DATA_DOWNVALUE = 0	' Value 0 if down
Const UNITNUMBER = "^^#" 
'Check Maintenance Mode use 2008/11 add code by Neo
Dim objADO
Const MAINT_ON = 8192
Const MAINT_SET = 16384
Const MAINT_OFF = 49152
'Check Agent Version
Sub CheckagentVersion ()
	Dim version As String
	MCVersion "netiqmc.exe", version
	If version < MIN_MC_VERSION Then
		bCreateProxyEvent = false
	Else
		bCreateProxyEvent = true	
	End If	
End Sub

'-- Replace function
Function replace(strString As String, strFind As String, strReplace As String) As String
	Dim lngPos						As Long
	Dim strNewString				As String

	strNewString					= strString
	lngPos							= InStr(1, strNewString, strFind)

	Do While lngPos > 0
		strNewString				= Mid$(strNewString, 1, lngPos - 1) & strReplace & Mid$(strNewString, lngPos + Len(strFind))
		lngPos						= InStr(lngPos + Len(strReplace), strNewString, strFind)
	Loop

	replace							= strNewString
End Function

'-- Create Event (include Proxy Event Creation)
Sub MyCreateEvent(i_nSeverity As Long, i_strShortMsg As string, i_strDetailMsg As string,i_strObj As string, i_nEventID As Long)
	If bCreateProxyEvent = false Then
		MSActions i_nSeverity, i_strShortMsg, AKPID, i_strObj, i_strDetailMsg
	Else
		' create proxy event To support proxy maintenance
		CreateProxyEvent i_nSeverity, i_strShortMsg, AKPID, i_strObj, 0, i_strDetailMsg, "", i_nEventID, 0, false
	End If
End Sub


' Turn on QTrace debugging on KS level
Sub NQTrace(strMessage As string)

	Dim eventMsgShort As string
	Dim  gstrResourceName As string
      gstrResourceName = "NT_MachineFolder = " & NT_MachineFolder
      
  If cintTraceLevel > 0 Then
              qtrace "FS_NSPing - " & strMessage 
     If cintTraceLevel > 1 Then 
		eventMsgShort = "FSRD: "& strMessage
		'MyCreateEvent  40,eventMsgShort, eventMsgShort, "",0
	MSActions 40, eventMsgShort, AKPID, gstrResourceName , eventMsgShort
	 End If
	
  End If
End Sub


'-- Neo Add IP Host resolve
Function IPHresolve(chghost As string) As string
	On Error Goto ErrorTrap	
	Dim FN%	
	Dim unkip As string
	Dim ipadd As string
	Dim LineTxtInput As string
	Dim LineTxtInputHost As String
	
	unkip = "(Unknow IP)"
	If Verify_FilePath = "" Then
		IPHresolve = unkip
		Exit Function
	End If 
	chghost = Ucase(chghost)	
	If  FileExists(Verify_FilePath) Then
		FN = FreeFile
		Open Verify_FilePath For Input Access Read As #FN+1
		Do While Not EOF(FN+1)
	   		Line Input #FN+1, LineTxtInput
	   		'Goto next line if first char is '#'
			If Mid(LineTxtInput,1,1) = "#" Then Goto goNextLine		 
			'Goto next line if line len loss than 0
			If (Len(LineTxtInput) <= 0)	Then Goto goNextLine
			
			'Change string to uCase ex: abc -> ABC		 			   		
	   		LineTxtInput = Ucase(LineTxtInput)						
	   		'Change char to "^" if char is Tab key ex: ^server1
			LineTxtInput = replace(LineTxtInput,Chr$(9),"^")		
			'Change char to "^" if char is space ex: ^^server2^
			LineTxtInput = replace(LineTxtInput," ","^")			
			
			'(Format host string 1) - erase ip data ex: 192.168.1.100^^^^^Server1 -> ^^^^^Server1
			LineTxtInputHost = Mid(LineTxtInput,instr(LineTxtInput,"^"),Len(LineTxtInput)-(instr(LineTxtInput,"^")-1))
			'(Format host string 2) - erase ^ char ex: ^^^^^Server1 -> Server1
			LineTxtInputHost = replace(LineTxtInputHost,"^","")
				   					
			If (LineTxtInputHost=Ucase(chghost)) Then		'Check if hostname like to LineTxtInputHost
		   		ipadd = Mid(LineTxtInput,1,instr(LineTxtInput,"^")-1)
				IPHresolve = "(" & ipadd & ")"
				Close #FN+1	   
		   		Exit Function
			End If		
			goNextLine:		 'goto next line
		Loop
		Close #FN+1			
		IPHresolve = unkip
		Exit Function
	Else
		IPHresolve = unkip
		Exit Function
	End If
		ErrorTrap:			 'Error Status
		IPHresolve = unkip	 'Return UnKnow
End Function

'Ping Machine Check
Function PingHost(sHost As String, eCount As Integer, szInfo As string, rtInfo As Double, ipaInfo As string) As Double
	
	'If sHost contain &
	'split And Call PingHost
		NQTrace "PingHost: sHost=" & sHost
		NQTrace "PingHost: eCount=" & eCount
		NQTrace "PingHost: szInfo=" & szInfo
		NQTrace "PingHost: rtInfo=" & rtInfo
		NQTrace "PingHost: ipaInfo=" & ipaInfo
'		NQTrace "PingHOst: DATA_UPVALUE="&  CStr( DATA_UPVALUE) '100
'		NQTrace "PingHost: DATA_DOWNVALUE=" & CStr( DATA_DOWNVALUE) '0

	'End If
		
	Dim errMsg As string
	
	On error Resume Next
	Dim k As Integer
	k = 1
	Set oPing = CreateObject("OSICMP.Ping")
	For k = 1 To eCount
		NQTrace "PingHost: oPing.Send sHost= " &sHost
		NQTrace "PingHost: oPing.Send TimeOut_Val= " &TimeOut_Val
		NQTrace "PingHost: oPing.Send PK_Size= " & PK_Size
		oPing.Send sHost,TimeOut_Val,PK_Size		'oPing.Send [HostName],[Timeout(msec)],[PacketSize(bytes)]  
		'MCSleep TimeOut_Val
		
		NQTrace "PingHost: "& k &"- oPing.Status= " & oPing.Status 
		NQTrace "PingHost: "& k &"- oPing.IP= " &  oPing.IP 		
			
		If (oPing.Status <> "Success") Or (oPing.IP = "") Then
			'Try again...
			errMsg = errMsg & "Status= " & oPing.Status & "; IP="& oPing.IP &  Chr$(13) & Chr$(10)
		Else 
			szInfo = sHost & " is up. Response Time = " & cstr(oPing.RoundTripTime) & " msec." & Chr$(13) & Chr$(10)
			szInfo = szInfo & "-------------------------------------------------------------------" & Chr$(13) & Chr$(10)
			szInfo = szInfo & "Reply from (" & oPing.IP & ") bytes = " & oPing.PacketSize & " TTL = " & oPing.TTL
			rtInfo = oPing.RoundTripTime
			ipaInfo = oPing.IP
			PingHost = DATA_UPVALUE
			
			NQTrace "PingHost: oPing.Status= " & oPing.Status 
			NQTrace "PingHost: oPing.IP= " &  oPing.IP 		
			NQTrace "PingHost: oPing.szInfo= " & szInfo
			NQTrace "PingHost: oPing.RoundTripTime= " & oPing.RoundTripTime
			
			Set oPing = Nothing
			Exit Function
		End If	
	Next k
	
	szInfo = sHost & " is down for " & eCount & " time(s) check." &  Chr$(13) & Chr$(10)
	szInfo = szInfo & "-------------------------------------------------------------------" & Chr$(13) & Chr$(10)
	szInfo = szInfo & errMsg
	
	NQTrace "PingHost: oPing = " & szInfo
			
	rtInfo = 0
	ipaInfo = ""
	
	PingHost = DATA_DOWNVALUE
	Set oPing = Nothing
End Function


Function PingHostGroup(sHost As String, eCount As Integer, szInfo As string, rtInfo As Double, ipaInfo As string) As Double
	
	Dim I&
	Dim errMsg, pingMachname As string
	Dim pingRetVal As Double
	
		NQTrace "PingHostGroup: ItemCount(sHost,&) = " & ItemCount(sHost,"&")
	'if strServer include & split and call GetHostStatus
	If ItemCount(sHost,"&") > 1 Then
		For I = 1 To ItemCount(sHost, "&")
			pingMachname = trim$(Item$(sHost, I,, "&"))
			NQTrace "PingHostGroup: pingMachname= " & pingMachname
			pingRetVal = PingHost(pingMachname,eCount,szInfo,rtInfo,ipaInfo)
				
			NQTrace "PingHostGroup: PingHost("& pingMachname &") pingRetVal=" & CStr( pingRetVal)
			NQTrace "PingHostGroup: PingHost("& pingMachname &") szInfo= " & CStr( szInfo)
			NQTrace "PingHostGroup: PingHost("& pingMachname &") rtInfo= " & CStr( rtInfo)
			NQTrace "PingHostGroup: PingHost("& pingMachname &") ipaInfo= " & CStr( ipaInfo)
			
			If pingRetVal = DATA_UPVALUE Then
				NQTrace "PingHostGroup: PingHost("& pingMachname &") pingRetVal:" & CStr( pingRetVal) & "= DATAUPVALUE:" & DATA_UPVALUE
				PingHostGroup = pingRetVal
				NQTrace "PingHostGroup: Exit Function UPVALUE"
				Exit Function	
			End If
			errMsg = errMsg & szInfo & Chr$(13) & Chr$(10)
		Next I 
		szInfo = errMsg

		NQTrace "PingHostGroup: Exit Function DOWN " & pingRetVal
		
		Exit Function	
	End If	
	
	pingRetVal = PingHost(sHost,eCount,szInfo,rtInfo,ipaInfo)
		
	NQTrace "PingHostGroup: PingHost("& sHost &") pingRetVal=" & CStr( pingRetVal)
	NQTrace "PingHostGroup: PingHost("& sHost &") szInfo= " & CStr( szInfo)
	NQTrace "PingHostGroup: PingHost("& sHost &") rtInfo= " & CStr( rtInfo)
	NQTrace "PingHostGroup: PingHost("& sHost &") ipaInfo= " & CStr( ipaInfo)
	
	PingHostGroup = pingRetVal
	
End Function ' PingHostGroup



'Check server is in maintenace or not
Function GetHostStatus(Byval strServer)
	Dim I&

		NQTrace "GetHostStatus: " & strServer
		NQTrace "GetHostStatus: ItemCount(strServer,&) = " & ItemCount(strServer,"&")
		
	'if strServer include & split and call GetHostStatus
	If ItemCount(strServer,"&") > 1 Then
		
		For I = 1 To ItemCount(strServer, "&")
			Machname = trim$(Item$(strServer, I,, "&"))
			NQTrace "GetHostStatus: Machname= " & Machname
			Dim hostStatus As Integer
			hostStatus = GetHostStatus(Machine)
			
			NQTrace "GetHostStatus: GetHostStatus(Machname)= " & hostStatus
			
			GetHostStatus = hostStatus
			If hostStatus = 1 Then
				Exit Function	
			End If
		Next I 
	End If
	'end
		
	
	
	Dim objRS As Object 
	Dim lngObjID As String
	Dim lngStatus As String
	Dim lngTemp As Integer

    On Error Resume Next
    strServer = ucase(strServer)
	'get objID
   	Set objRS = objADO.Execute("select ObjID from Object where Name = '" & strServer & "' and (TypeID = 16 or TypeID = 2) and Status & 0x08000000 = 0")
	objRS.MoveFirst
	If Err.Number <> 0 Then
		GetHostStatus = 0	'can't check this time.
		Set objRS = Nothing
		Exit Function
	End If
	lngObjID = objRS("ObjID")

	'get objStatus	
    lngStatus = 0
	Set objRS = objADO.Execute("select Status from Object where ObjID = " & lngObjID)
	objRS.MoveFirst
 	If Err.Number <> 0 Then
		GetHostStatus = 0	'can't check this time.
		Set objRS = Nothing
		Exit Function
	Else
		lngStatus = objRS("Status") 
		If (lngStatus = "-2147483644") Or (lngStatus = "4") Or (lngStatus = "6") Or (lngStatus = "-2147483580") Or (lngStatus = "-2147418048") Then
			GetHostStatus = 0
			Set objRS = Nothing
			Exit Function					
		End If		
'	    lngTemp = lngStatus And MAINT_ON	
'		  If lngTemp = MAINT_ON Then
 '   	    'msgbox "The server is pending maintenance mode, no action taken"
'			GetHostStatus = 1		'Maintenance mode on
'			Set objRS = Nothing
'			Exit Function			
'	      End If
 ' 		lngTemp = lngStatus And MAINT_SET
'		  If lngTemp = MAINT_SET Then
'		    'msgbox "The server is already in maintenance mode, no action taken"
'			GetHostStatus = 1		'Maintenance mode on
'			Set objRS = Nothing
'			Exit Function			
'		  End If
'		lngTemp = lngStatus And MAINT_OFF
'		  If lngTemp = MAINT_OFF Then
'		    'msgbox "The server is pending maintenance off, no action taken"
'			GetHostStatus = 1		'Maintenance mode on
'			Set objRS = Nothing
'			Exit Function			
'		  End If
		
		'Maintenance mode off
		GetHostStatus = 1  
		Set objRS = Nothing			
	  End If		  
End Function

'###建立事件###
Sub MyCreateEvent_N(i_nSeverity, i_strShortMsg, i_strDetailMsg,i_strObj)
	If bCreateProxyEvent = False Then
		MSActions i_nSeverity, i_strShortMsg, AKPID, i_strObj, i_strDetailMsg
	Else
		CreateProxyEvent i_nSeverity, i_strShortMsg, AKPID, i_strObj, 0, i_strDetailMsg, "", 0, 0, False
	End If
End Sub

'###Pre-Check###
Function PreInputCheck(Byref PreConnStr)

	Dim sConn
	sConn = "Provider=SQLOLEDB;Server=" & Ma_DBsrv & ";Database=" & Ma_db & ";UID=" & Ma_username & ";PWD=" & Ma_pw 
	
	If (DB_Auth = "NT") Then
		PreConnStr = sConn & ";trusted_connection=yes"		
		PreInputCheck = True
		Exit Function		
	End If		
	If (DB_Auth = "SQL") Then
		PreConnStr = sConn & ";trusted_connection=no"		
		PreInputCheck = False
		Exit Function		
	End If		
	PreInputCheck = True	
	
End Function


Sub Main()
	Dim Machname$, detailmsg$, I&, cbuf$, c$, ipAddss$
	Dim rc As Integer
	Dim RetVal, RespTime As Double
	
	On Error Resume Next 	
	
	If (DO_THEVENT1 = "y") And (DO_THEVENT2 = "y") Then
		If TH_ResponseTime1 <= TH_ResponseTime2 Then
			MCAbort "", "First threshold value must configure higher than second threshold.(ps:TH_ResponseTime1 > TH_ResponseTime2)"
			Exit Sub
		End If
	End If
	If IterationCount() = 1 Then
		If MachineList = "" And MachineFile = "" Then
			MCAbort "", "No machine name specified."
			Exit Sub
		End If
		CheckAgentVersion
		CMachineList = MachineList
		If MachineFile <> "" Then
			If ( FileExists(MachineFile) ) Then
			    Open MachineFile For Input As #1
				cbuf = ""
				While Not EOF(1)
					Line Input #1, c
					If cbuf <> "" Then
						cbuf = cbuf + "," + c
					Else
						cbuf = c
					End If
				Wend
				Close #1
				' remove the tailing commas if any
				While (right(cbuf,1) = ",")
					cbuf = Mid(cbuf, 1, Len(cbuf)-1)
				Wend 
				If CMachineList = "" Then
					CMachineList = cbuf
				Else
					CMachineList = CMachineList + "," + cbuf
				End If
			Else
				MyCreateEvent  Severity, "Ignore invalid filename " & MachineFile, "", "",0
			End If
		End If
		numItems = ItemCount(CMachineList, ",")
		If (numItems = 0) Then
			MCAbort "", "No machine name specified"
			Exit Sub
		End If
	End If
	
	'2008 add Code, check db for server is maintenance mode by Neo
	If Ma_enable = "y" Then
		'Dim resmsg As String
		Dim strCNX As String
		Dim getSrvStatus As Integer
		Dim ConnectDB As Integer
	    ConnectDB = 0
		
		Dim connDBstr As String 
		Dim connType As String
		
		' 20090408 Modify by Caesar -- change connection use auth -- Start
		resmsg = "NT_MachineFolder = " & NT_MachineFolder
		
		If PreInputCheck(connDBstr) = False Then
			'MyCreateEvent_N 21, "Pre SQL Connection string is SQL.", "Pre connection db string is < " & connDBstr & " >",resmsg
			connType = "SQL"
		Else
			'MyCreateEvent_N 22, "Pre SQL Connection string is NT.", "Pre connection db string is < " & connDBstr & " >",resmsg		
			connType = "NT"
		End If
	
		Set objADO = CreateObject("ADODB.Connection") 
		
		objADO.ConnectionString = connDBstr
		objADO.Open	
				
		If err.number <> 0 Then
			MyCreateEvent_N  15, "DB connection check error.", "Conncention type is " & connType & " - " & Err.description, resmsg
			ConnectDB = 0	'Connection DB failure
			Set objADO = Nothing
		Else
			'MyCreateEvent_N  25, "DB connection Successfully.","Conncention type is " & connType, resmsg
			ConnectDB = 1	'Connection DB successfully
			'Set objADO = Nothing
		End If	
		'MyCreateEvent_N  25, "DB connection",err.number & Err.description, resmsg
		
		' 20090408 Modify by Caesar -- change connection use auth -- End
		
		' 20090408 Remove by Caesar	
		'Set objADO = CreateObject("ADODB.Connection") 
		'strCNX = "Provider=SQLOLEDB;Server=" & Ma_DBsrv & ";Database=" & Ma_db & ";UID=" & Ma_username & ";PWD=" & Ma_pw & ";trusted_connection=no"
		'objADO.ConnectionString = strCNX
		'objADO.Open			
		'If err.number <> 0 Then
				'Ma debug mode
		'		If Ma_debug = "y" Then
		'			MyCreateEvent  33, "Maint db check error.", Err.description,"NT_MachineFolder = " & strServer, 0
		'		End If		
		'	    ConnectDB = 0	'Connection DB failure
		'		Set objADO = Nothing
		'Else
		'		ConnectDB = 1	'Connection DB successfully
		'End If
						
	End If			
	
	'Start Ping Check
	For I = 1 To ItemCount(CMachineList, ",")
		getSrvStatus = 0	'default set, not maintenance mode
		'Machinename trimmed to toss leading/trailing blanks.
		Machname = trim$(Item$(CMachineList, I,, ","))
		detailmsg = ""
		
		'Check DB connection and check maintenance mode
		If ConnectDB = 1 Then
			getSrvStatus = GetHostStatus(Machname)	
			
		End If
		
		If (getSrvStatus = 0) Or ((getSrvStatus = 1) And (Ma_evt = "y")) Then	'getSrvStatus = 0, not maintenance mode; getSrvStatus = 1, in maintenance mode
			RetVal = 0
			detailmsg = ""
			RespTime = 0
			ipAddss = ""
			'Call dll check
	 		RetVal = PingHostGroup(Machname,NumPing,detailmsg,RespTime,ipAddss)
	 		NQTrace "Main: PingHostGroup("& Machname &") - RetVal="& RetVal
	 		NQTrace "Main: PingHostGroup("& Machname &") - detailmsg="& detailmsg
	 		NQTrace "Main: PingHostGroup("& Machname &") - RespTime="& RespTime
	 		NQTrace "Main: PingHostGroup("& Machname &") - ipAddss="& ipAddss
	 		 
	 		'If do IP mapping hostname convert
	 		If DO_IPRes = "y" Then
	 			If ipAddss <> "" Then
	 				detailmsg = "(" & ipAddss & ")" & " " & detailmsg
	 			Else
			 		detailmsg = IPHresolve(Machname) & " " & detailmsg		
		 		End If
	 		End If
	 		'Collect Data Availability
			If DO_DATA = "y" Then
				If (getSrvStatus = 1) And (Ma_evt = "y") Then
					detailmsg = "(Maintenance Mode Set)" & Chr$(13) & Chr$(10) & detailmsg
		    	End If
		    		rc = DynaDataLog("PM_" & Machname, "PingMachine (" & Machname & ")", RetVal, detailmsg)
			End If
			'Collect Data Responds Time
			If DO_RESPONSE = "y" Then
	   			rc = DynaDataLog("ResponsePM_" & Machname, "Response time for (" & Machname & ")", RespTime, detailmsg)
			End If	
			
			'Maintenance Mode Create Event Availability	...... Neo
			If ( getSrvStatus = 1 ) And ( Ma_evt = "y" ) And (RetVal = DATA_DOWNVALUE) Then
				If DO_IPRes = "y" Then 
					MyCreateEvent  Ma_sev, "(Maintenance Mode Set) Ping to " & Machname & IPHresolve(Machname) & " failed.", detailmsg, "NT_MachineFolder = " & Machname,0
				Else
					MyCreateEvent  Ma_sev, "(Maintenance Mode Set) Ping to " & Machname & " failed.", detailmsg, "NT_MachineFolder = " & Machname,0			
				End If
			End If
			
			'Create Event Availability	
			If ( getSrvStatus = 0 ) And ( DO_AVEVENT = "y" ) And (RetVal = DATA_DOWNVALUE) Then
				If DO_IPRes = "y" Then 
					MyCreateEvent  Severity, "Ping to " & Machname & IPHresolve(Machname) & " failed.", detailmsg, "NT_MachineFolder = " & Machname,0
				Else
					MyCreateEvent  Severity, "Ping to " & Machname & " failed.", detailmsg, "NT_MachineFolder = " & Machname,0			
				End If
			End If
			'Create Event - First threshold		
			If ( getSrvStatus = 0 ) And (DO_THEVENT1 = "y") And (cint(RespTime) > TH_Responsetime1) Then	
				If DO_IPRes = "y" Then		
					If ipAddss <> "" Then
						MyCreateEvent  Sev4time1, Machname & "(" & ipAddss & ")" & " Response time = " & RespTime & " ms" & " > Threshold 1 = " & TH_Responsetime1 & " ms", detailmsg,"NT_MachineFolder = " & Machname, 0	
					Else
						MyCreateEvent  Sev4time1, Machname & IPHresolve(Machname) & " Response time = " & RespTime & " ms" & " > Threshold 1 = " & TH_Responsetime1 & " ms", detailmsg,"NT_MachineFolder = " & Machname, 0			
					End If
				Else
					MyCreateEvent  Sev4time1, Machname & " Response time = " & RespTime & " ms" & " > Threshold 1 = " & TH_Responsetime1 & " ms", detailmsg,"NT_MachineFolder = " & Machname, 0			
				End If			
			End If 
			'Create Event - Second threshold	
			If ( getSrvStatus = 0 ) And (DO_THEVENT2 = "y") And (cint(RespTime) > TH_Responsetime2) And (cint(RespTime) < TH_Responsetime1)Then	
				If DO_IPRes = "y" Then	
					If ipAddss <> "" Then
						MyCreateEvent  Sev4time2, Machname & "(" & ipAddss & ")" & " Response time = " & RespTime & " ms" & " > Threshold 2 = " & TH_Responsetime2 & " ms", detailmsg,"NT_MachineFolder = " & Machname, 0			
					Else			
						MyCreateEvent  Sev4time2, Machname & IPHresolve(Machname) & " Response time = " & RespTime & " ms" & " > Threshold 2 = " & TH_Responsetime2 & " ms", detailmsg,"NT_MachineFolder = " & Machname, 0			
					End If
				Else
					MyCreateEvent  Sev4time2, Machname & " Response time = " & RespTime & " ms" & " > Threshold 2 = " & TH_Responsetime2 & " ms", detailmsg,"NT_MachineFolder = " & Machname, 0			
				End If			
			End If 
		End If 			
	Next I
	
	If ConnectDB = 1 Then
		objADO.Close
		Set objADO = Nothing
	End If
End Sub
]]>
</Script>
</ScriptDef>

