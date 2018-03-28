<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>PICRD_URLcheck</Name>
  <Desc>Check website return code, return content and performance</Desc>
  <Version>
    <AppManID>9.18.4.10</AppManID>
    <KSVerID>1.9</KSVerID>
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
  <Type name="NT_WindowsOS"></Type>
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
  <Desc>Check website Status, content and </Desc>
  <Param name="FDR_MTN">
    <Desc>Maintanance Setting</Desc>
    <ReqInput>0</ReqInput>
    <Folder>1</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="MTN_enable">
    <Desc>Enable Maintenance mode check? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_MTN</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="MTN_DBSRV">
    <Desc>NetiQ Repository Server Name? (ex: NetiQSrv)</Desc>
    <Type>String</Type>
    <Size>1000</Size>
    <Value>VMD011</Value>
    <ReqInput>0</ReqInput>
    <Parent>FDR_MTN</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="MTN_username">
    <Desc>Logon User Name(SQL auth only)? (ex:sa)</Desc>
    <Type>String</Type>
    <Size>200</Size>
    <Value>netiq</Value>
    <ReqInput>0</ReqInput>
    <Parent>FDR_MTN</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="MTN_password">
    <Desc>User Password? (ex:password)</Desc>
    <Type>String</Type>
    <Size>1024</Size>
    <Value>Mond@y88</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_EDIT(1)</I_Type>
    <Parent>FDR_MTN</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="MTN_DB">
    <Desc>QDB Name? (ex:qdb)</Desc>
    <Type>String</Type>
    <Size>1000</Size>
    <Value>QDB</Value>
    <ReqInput>0</ReqInput>
    <Parent>FDR_MTN</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="MTN_EVENT">
    <Desc>Enable Maintenance Mode Event and Data Collect? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_MTN</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="MTN_SEV">
    <Desc>Maintenace Mode severity level? (1-40)</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>25</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_MTN</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FDR_Monitoring">
    <Desc>Monitoring</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_WebSrv">
    <Desc>Web Server Name</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>256</Size>
    <Value>VM89N010</Value>
    <ReqInput>0</ReqInput>
    <Parent>FDR_Monitoring</Parent>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_Urllist">
    <Desc>Url Lists (comma separated, without spaces)</Desc>
    <Delim>,</Delim>
    <Type>String</Type>
    <Size>1000</Size>
    <Value>https://m.ibon.com.tw/Home/MobiCheckDBActive,https://m.ibon.com.tw/ipcheck.html,http://www.uni-ustyle.com.tw,http://www.starbucks.com.tw/home/index.jspx,http://www.starbucks.com.tw/APMS/APMS.jsp,https://myotgcard.starbucks.com.tw/StarbucksMemberWebsite/SignIn.html</Value>
    <ReqInput>0</ReqInput>
    <Parent>FDR_Monitoring</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FDR_Execution">
    <Desc>Performance Monitoring</Desc>
    <ReqInput>0</ReqInput>
    <Parent>FDR_Monitoring</Parent>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_ExecutionTime">
    <Desc>Threshold - Maximum execution Time</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>99999</Max>
    <Value>30</Value>
    <Unit>sec</Unit>
    <ReqInput>0</ReqInput>
    <Parent>FDR_Execution</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_Resolve">
    <Desc>resolveTimeout for mapping host names (such as "www.foreshow.com.tw") to IP addresses.</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>10000</Max>
    <Value>60</Value>
    <Unit>sec</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN()</I_Type>
    <Parent>FDR_Monitoring</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_Connect">
    <Desc>connectTimeout for establishing a communication socket with the target server.</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>10000</Max>
    <Value>60</Value>
    <Unit>sec</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN()</I_Type>
    <Parent>FDR_Monitoring</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_Send">
    <Desc>sendTimeout for sending an individual packet of request data (if any) on the communication socket to the target server. A large request sent to a server will normally be broken up into multiple packets; the send timeout applies to sending each packet individually.</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>10000</Max>
    <Value>60</Value>
    <Unit>sec</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN()</I_Type>
    <Parent>FDR_Monitoring</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_Receive">
    <Desc>receiveTimeout for receiving a packet of response data from the target server. Large responses will be broken up into multiple packets; the receive timeout applies to fetching each packet of data off the socket.</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>60</Value>
    <Unit>sec</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN()</I_Type>
    <Parent>FDR_Monitoring</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FDR_ReturnCode">
    <Desc>ReturnCode Monitoring</Desc>
    <ReqInput>0</ReqInput>
    <Parent>FDR_Monitoring</Parent>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FDR_Content">
    <Desc>Content Monitor</Desc>
    <ReqInput>0</ReqInput>
    <Parent>FDR_Monitoring</Parent>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_MatchString">
    <Desc>Contain String</Desc>
    <Delim>^^</Delim>
    <Value>html</Value>
    <ReqInput>0</ReqInput>
    <Parent>FDR_Content</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_MatchSeverity">
    <Desc>[Found] Severity for Contain String match, 0 for dont create event</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>40</Max>
    <Value>0</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_Content</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_NotMatchSeverity">
    <Desc>[Not Found]String not found Severity 0 for not create event</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>40</Max>
    <Value>5</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_Content</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FDR_Event">
    <Desc>Event Setting</Desc>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DO_EVENT">
    <Desc>Raise event? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_Event</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Severity_404">
    <Desc>Event severity level for status code 404</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>8</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN()</I_Type>
    <Parent>FDR_Event</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Severity_Other">
    <Desc>Event severity level for other status code(not 200, 404)</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>8</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_HIDDEN()</I_Type>
    <Parent>FDR_Event</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="KsEvtSev">
    <Desc>KS error severity?</Desc>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>36</Value>
    <Unit>Severity</Unit>
    <ReqInput>1</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_Event</Parent>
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
  <Param name="PRM_ReturnCode">
    <Desc>Monitoring Return Code, seperate by ','</Desc>
    <Value>200,201,202,206</Value>
    <ReqInput>0</ReqInput>
    <Parent>FDR_ReturnCode</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_MatchCodeSeverity">
    <Desc>[FOUND] Return code Severity, 0 for not create event</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>40</Max>
    <Value>0</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_ReturnCode</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_NotMatchCodeSeverity">
    <Desc>[NOT FOUND] Return Code Severity, 0 for not create event</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>40</Max>
    <Value>5</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_ReturnCode</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="FDR_Data">
    <Desc>Data Setting</Desc>
    <ReqInput>0</ReqInput>
    <Parent>FDR_Monitor</Parent>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DO_Data">
    <Desc>Collect data? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <I_Type>I_CHECKBOX("Yes","y","n")</I_Type>
    <Parent>FDR_Data</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PRM_MatchDataValue">
    <Desc>If [Match] return Code/String Set Data Value</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>100</Max>
    <Value>100</Value>
    <Unit></Unit>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent>FDR_Data</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="PRM_NotMatchDataValue">
    <Desc>If [Not Match] return Code/String, set data value </Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>0</Max>
    <Value>0</Value>
    <Unit></Unit>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent>FDR_Data</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="PRM_ExecutionSeverity">
    <Desc>Severity For Execution time limit, 0 for not Create Event</Desc>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>40</Max>
    <Value>20</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type>I_SPIN</I_Type>
    <Parent>FDR_Execution</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
</Parameter>

<ActionDef></ActionDef>

<AdvanceConfig>
  <EventOp>
    <OccurCnt nCount="1" nInterval="1">0</OccurCnt>
    <StateChange evtsev="20" autoack="1"></StateChange>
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
  <Script language="VBScript">
<![CDATA[' Ver: 9.18.4.10 by slowhand
'Last modify by Neo.
'ver: 9.18.3.6

Dim bCreateProxyEvent
Dim issqlconnected
Dim isMaintenance
Dim objADO
Dim lngStatus
Dim StartTime
Dim EndTime

Sub Main

	Dim xmlServerhttp

	CheckagentVersion
	'https://msdn.microsoft.com/en-us/library/ms762278(v=vs.85).aspx
	Set xmlServerHttp = CreateObject("Msxml2.ServerXMLHTTP") 
	issqlconnected = False

	If(MTN_enable = "y") Then
		ConnectDB
	End If
	
	
	urllists = Split(PRM_Urllist ,",")
	returnCodes = Split(PRM_ReturnCode,",")
	

	
	For i=0 To Ubound(urllists)
		thisval = -1
		thisexecution = -1
		thiscode = 0
		isMaintenance = False
		lngStatus = "Unknown"
		
		sUrl = urllists(i)
	
		BasePath=mid(sUrl ,InStr(sUrl,"//")+2,len(sUrl))
		if(InStr(BasePath,"/") > 0) then 
			BasePath=mid(BasePath ,1,InStr(BasePath,"/")-1)
		End If 
		
		'strobj = "UNIX_MachineFolder = " & BasePath
		strobj =  "NT_MachineFolder = " & ucase(PRM_WebSrv)
		If(issqlconnected) Then
			CheckMachineStatus ucase(PRM_WebSrv)
		End If
			
		On Error Resume Next
		'https://msdn.microsoft.com/en-us/library/ms760305(v=vs.85).aspx
		'lResolve = PRM_Resolve * 1000
		'lConnect = PRM_Connect * 1000
		'lSend = PRM_Send * 1000
		'lReceive = PRM_Receive * 1000
		'xmlServerHttp.setTimeouts lResolve, lConnect, lSend, lReceive
		StartTime = Timer()
		xmlServerHttp.open "GET", sUrl , False
		xmlServerHttp.send
		
		EndTime = Timer()
		
		If Err <> 0 Then
			thissev = Severity_Other
			
			thistitle = "Url check error:" & sUrl
			thisdetail = "Check url: " & sUrl & vbCrlf _
						 & "Err Desc: " & Err.Description
			
			If(MTN_enable = "y") Then
				thisdetail = thisdetail _
							& "isMaintenance: " & isMaintenance & vbCrlf _
							& "Maintenance code: " & lngStatus
			End If
			
			If(MTN_EVENT = "y" And isMaintenance) Then
					thistitle = thistitle & " [M]"
					thissev = MTN_SEV
					strobj = "NT_MachineFolder = " & NT_MachineFolder 'if server in maintence mode no event create on this object
			End If
				
			If (isMaintenance = False) Or (MTN_EVENT = "y") Then
				MyCreateEvent thissev,thistitle,thisdetail,strobj
				If (DO_Data = "y" ) Then
					legend = "urlcheck: " & sUrl 
					MyCreateData sUrl,legend,0,thisdetail ,strobj
				End If
			End If 
			Err.Clear
		
		Else
		' https://msdn.microsoft.com/en-us/library/ms767681(v=vs.85).aspx
		' https://msdn.microsoft.com/en-us/library/ms763798(v=vs.85).aspx
		
			thiscode = xmlServerHttp.status
			thisval = 0
			mtnserv = -1
			thisexecution = FormatNumber(EndTime - StartTime, 2)
			thistitle = sUrl 
			thisdetail = "Check url: " & sUrl & vbCrlf _
						& "Execution time: " & thisexecution & " s" & vbCrlf _
						& "status code: " & thiscode & vbCrlf _
						& "status text: " & xmlServerHttp.statusText & vbCrlf ' _
						'& "resolveTimeout: " & PRM_Resolve & " s"& vbCrlf _
						'& "connectTimeout: " &PRM_Connect & " s"& vbCrlf _
						'& "sendTimeout: " &PRM_Send & " s"& vbCrlf _
						'& "receiveTimeout: " &PRM_Receive & " s" & vbCrlf 
						' _
						'& "responseText: " & xmlServerHttp.responseText & vbCrlf 
			
			
			' MyCreateEvent 40,thistitle,thisdetail, strobj
						
			If(MTN_enable = "y") Then
				thisdetail = thisdetail _
							& "isMaintenance: " & isMaintenance & vbCrlf _
							& "Maintenance code: " & lngStatus
			End If
		
			
			If(MTN_EVENT = "y" And isMaintenance) Then
				thistitle = thistitle & " [M]"
				mtnsev = MTN_SEV
				strobj = "NT_MachineFolder = " & NT_MachineFolder 'if server in maintence mode no event create on this object
			End If
			
			code_match = UBound(Filter(returnCodes, thiscode)) '-1 not match
			If Len(PRM_MatchString) > 0 Then
				content_match = InStr(xmlServerHttp.responseText, PRM_MatchString) '0 not match
			Else
				content_match = 1
			End If
			If (code_match > -1 And content_match > 0) Then
				thisval = PRM_MatchDataValue
			Else
				thisval = PRM_NotMatchDataValue
			End If 
				
			'https://stackoverflow.com/questions/11879612/qtp-checking-if-an-array-of-strings-contains-a-value
			If(DO_EVENT = "y") And ( MTN_EVENT = "y" Or isMaintenance = False ) Then
			
				If CInt(PRM_ExecutionSeverity) > 0 And CLng(thisexecution) > CLng(PRM_ExecutionTime) Then
					MyCreateEvent PRM_ExecutionSeverity,thistitle & " exection Time: > TH " & PRM_ExecutionTime & "s",thisdetail,strobj
					'" & thisexecution & "s
				End If
				
				If code_match > -1 Then
					If( PRM_MatchCodeSeverity > 0 ) Then
						thissev = PRM_MatchCodeSeverity
						If mtnserv > -1 Then 
							thissev = mtnserv
						End If
						MyCreateEvent thissev,thistitle & " return " & xmlServerHttp.statusText & " [Match Code]",thisdetail,strobj
					End If
				Else
					If ( PRM_NotMatchCodeSeverity > 0 ) Then
						thissev = PRM_NotMatchCodeSeverity
						If mtnserv > -1 Then 
							thissev = mtnserv
						End If
						
						MyCreateEvent thissev,thistitle & " return " & xmlServerHttp.statusText & "[Not Match Code]",thisdetail & "responseText: " & vbCrlf & xmlServerHttp.responseText & vbCrlf ,strobj
					End If
				End If
				
				If (PRM_MatchString <> "" ) Then
			
					responseText = "Search String: " & PRM_MatchString & vbCrlf _
									& "responseText: "& vbCrlf _
									& xmlServerHttp.responseText & vbCrlf
									
					If (content_match > 0 ) Then
						If PRM_MatchSeverity > 0 Then
							MyCreateEvent PRM_MatchSeverity, sUrl & " ["& PRM_MatchString & "] " & " found" ,responseText ,strobj
						End If
					Else
						If PRM_NotMatchSeverity > 0 Then
							MyCreateEvent PRM_NotMatchSeverity, sUrl & " ["& PRM_MatchString & "] " & " Not found" , responseText ,strobj
						End If
						
					End If
				End If
			
			End If
			
		
			If (DO_Data = "y"  And  (isMaintenance = False  Or MTN_EVENT = "y")  ) Then
			
			 	MyCreateData sUrl & " Status","urlcheck: " & sUrl & " Status",thisval,thisdetail & vbCrlf & "responseText: "& vbCrlf _
									& xmlServerHttp.responseText & vbCrlf ,strobj
			 	MyCreateData sUrl & " Execution time","urlcheck: " & sUrl & " Execution time"  ,thisexecution,thisdetail ,strobj
			End If
		
		End If
	
	Next
	
	Set objADO = Nothing
End Sub


Sub ConnectDB()
    On Error Resume Next
    	Set objADO = CreateObject("ADODB.Connection") 
		strCon = "Provider=SQLOLEDB;Server=" & MTN_DBSRV & ";Database=" & MTN_DB & ";UID=" & MTN_username & ";PWD=" & MTN_password & ";trusted_connection=no"
		objADO.ConnectionString = strCon
		objADO.Open			
		If err.number <> 0 Then
				'Ma debug mode
				'If Ma_debug = "y" Then
				desc = "Err msg: " & Err.description & vbCrlf _
					   & "DBServer: "& MTN_DBSRV & vbCrlf _
					   & "DB: " &MTN_DB &vbCrlf _
					   & "DB Username: " & MTN_username
					   
					MyCreateEvent  KsEvtSev, "Maintenance db connect error.", desc ,"NT_MachineFolder = " & NT_MachineFolder
				'End If		
				Set objADO = Nothing
				issqlconnected = False
		Else
			issqlconnected = True
		End If		
		Err.Clear
End Sub

Sub CheckMachineStatus(Machine)

    'On Error Resume Next
	'Set the cursor type property of the record set to dynamic so we can naviagate through the record set
	'Intialise the ADO recordset object
	Set rsCommon = CreateObject("ADODB.Recordset")

	rsCommon.CursorType = 3
	Set rsCommon = objADO.Execute("select Status from Object where Name = '" & Machine &"' and isMachine=1 and Status & 0x08000000 = 0 ")
 	If Err.Number = 0 Then

		If Not rsCommon.EOF Then
			lngStatus = rsCommon("Status") 
			
			'MyCreateEvent 40, Machine & " status "," dbreturn : " & lngStatus ,"NT_MachineFolder = " & Machine		
			'#### Server MA Status List ####
			'Unix				-1879031804	* manual MA mode	
			'Unix				-1879047932	* schedule MA mode	
			'Win-Agt server		268451844	* manual MA mode
			'Win-Agt server		268435716	* schedule MA mode
			'win-ms server		268451846	* manual MA mode
			'win-ms server		268435718	* schedule MA mode
			
			If ((lngStatus = "268451846" ) Or (lngStatus = "268435718") Or (lngStatus = "268451844") Or (lngStatus = "268435716") Or (lngStatus = "-1879031804") Or (lngStatus = "-1879047932")) Then
				isMaintenance = True
			'MyCreateEvent 40, Machine & " status "," dbreturn : " & lngStatus ,"NT_MachineFolder = " & Machine			
			End If		

			' from neo
			'If (lngStatus = "-2147483644") Or (lngStatus = "4") Or (lngStatus = "6") Or (lngStatus = "-2147483580") Or (lngStatus = "-2147418048") Then
			'	isMaintenance = False
			'Else
			'	ismaintenance = True
			'End If
		End If 		
	Else	
		MyCreateEvent  KsEvtSev, Machine & "'s check status error " , Err.description ,"NT_MachineFolder = " & NT_MachineFolder	
	End If	
	  	
	rsCommon.Close
	Set rsCommon = Nothing			
	Err.Clear


End Sub


   
Sub CheckagentVersion ()

	Dim version

	NQEXT.MCVersion "netiqmc.exe", version
	
	' sheduled and ad-hoc maintenance
	'If version < MIN_MC_VERSION Then
		bCreateProxyEvent = false
	'Else
	'	bCreateProxyEvent = true	
	'End If
	
End Sub


Sub MyCreateEvent(i_nSeverity, i_strShortMsg, i_strDetailMsg,i_strObj)
	
	If bCreateProxyEvent = False Then

		NQEXT.CreateEvent i_nSeverity, i_strShortMsg, AKPID, i_strObj,0.0, i_strDetailMsg,"",0 , 0
	Else
		' create proxy event To support proxy maintenance
		NQEXT.CreateProxyEvent i_nSeverity, i_strShortMsg, AKPID, i_strObj, 0, i_strDetailMsg
	End If
End Sub


Sub MyCreateData(i_info,legend,value,detail ,strObj)

    Dim streamID
    Dim dynaLegend

    streamID = "WEBCHECK::" & SERVER & "::" & i_info
    dynaLegend = legend
                            
 NQEXT.CreateData streamID, legend, dynaLegend, strObj, value, detail, 0

End Sub

]]>
</Script>
</ScriptDef>

