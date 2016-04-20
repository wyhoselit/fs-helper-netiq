<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>Tru64_CpuUtil</Name>
  <Desc>Monitors throughput in bytes on network interface cards.</Desc>
  <Version>
    <AppManID>6.0</AppManID>
    <KSVerID>1.0</KSVerID>
  </Version>
  <NeedPWD>0</NeedPWD>
  <AdminOnly>0</AdminOnly>
  <UnixOnly>0</UnixOnly>
  <DataSrcID>0</DataSrcID>
  <Platform>-1</Platform>
  <OptionExplicit>0</OptionExplicit>
</KSID>

<ObjType fullpath="1" dropfolderlist="0" styleversion="3">
  <Type name="TRU64_INTERFACEFOLDER"></Type>
  <Type name="TRU64_INTERFACEOBJ"></Type>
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
  <Desc>Monitors throughput, output, and input on network interface cards. Loopback is skipped. Raises an event if any threshold is exceeded.</Desc>
  <Param name="PRM_FOLDER_GENERAL">
    <Desc>General</Desc>
    <Type>String</Type>
    <Size>128</Size>
    <ReqInput>0</ReqInput>
    <Folder>2</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="USERNAME">
    <Desc>Username</Desc>
    <Type>String</Type>
    <Size>256</Size>
    <Value>root</Value>
    <ReqInput>1</ReqInput>
    <Parent>PRM_FOLDER_GENERAL</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="PASSWORD">
    <Desc>Password</Desc>
    <Type>String</Type>
    <Size>256</Size>
    <ReqInput>1</ReqInput>
    <I_Type>I_EDIT(1)</I_Type>
    <Parent>PRM_FOLDER_GENERAL</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="SHELLPROMPT">
    <Desc>Shell Prompt </Desc>
    <Type>String</Type>
    <Size>5</Size>
    <Value>$</Value>
    <ReqInput>1</ReqInput>
    <Parent>PRM_FOLDER_GENERAL</Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DO_EVENT">
    <Desc>Raise event? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>y</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="DO_DATA">
    <Desc>Collect data? (y/n)</Desc>
    <Type>String</Type>
    <Size>1</Size>
    <Range>yn</Range>
    <Value>n</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="TH_THROUGHPUT">
    <Desc>Bytes sent and received per second threshold</Desc>
    <Type>String</Type>
    <Size>5000</Size>
    <Range>1234567890</Range>
    <Unit>bps</Unit>
    <Value>8000000</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="TH_SENT">
    <Desc>Bytes sent per second threshold</Desc>
    <Type>String</Type>
    <Size>500</Size>
    <Range>1234567890</Range>
    <Unit>bps</Unit>
    <Value>8000000</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="TH_RECEIVE">
    <Desc>Bytes received per second threshold</Desc>
    <Type>String</Type>
    <Size>5000</Size>
    <Range>1234567890</Range>
    <Unit>bps</Unit>
    <Value>8000000</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
  <Param name="Severity">
    <Desc>Event severity level</Desc>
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
    <Desc>Action Taken</Desc>
    <Value>AKP_NULL</Value>
    <ReqInput>0</ReqInput>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
  </Param>
</Parameter>

<ActionDef></ActionDef>

<AdvanceConfig></AdvanceConfig>

<ScriptDef>
  <Script language="VBScript">
<![CDATA[

Dim bCreateProxyEvent
Dim machineName


Sub Main
	'If NQEXT.IterationCount() = 1 Then
'TRU64_CPUFOLDER=TRU64:dbs1 :CPU:176
'TRU64_CPUOBJ=TRU64:dbs1 :CPU:cpu0:177,TRU64:dbs1 :CPU:cpu1:178
'resname = "SQLT_DatabaseObj = #" & 10 & full_object
 'MSActions severity, eventmsg, AKPID, resname, detailmsg
'NQEXT.CreateEvent 20, "Test Object " &  thiscpu(UBound(thiscpu) -1), AKPID, errObj, 0.0, NUMBER_CPU_INSTANCE(i) & vbCrlf & errObj & vbCrlf &TRU64_CPUFOLDER& vbCrlf &TRU64_CPUOBJ ,"",0 , 0
 
		TRACE = TRACE & vbCrlf & "TRU64_INTERFACEFOLDER=" & TRU64_INTERFACEFOLDER
		TRACE = TRACE & vbCrlf & "TRU64_INTERFACEOBJ=" & TRU64_INTERFACEOBJ 
	        If Len(TRU64_INTERFACEFOLDER) > 0 Then
            'may be several server
            	NUMBER_SERVER = split (TRU64_INTERFACEFOLDER, ",")
            	For i=0 To UBound(NUMBER_SERVER)
            		thisServer = split(NUMBER_SERVER(i),":")
            		SERVER = trim(thisServer(1))
            		
            		strResname = "TRU64_INTERFACEFOLDER = #" & Cint(thisServer(UBound(thisServer))) & ":" & NUMBER_SERVER(i)
            		
            		GetServerInfo SERVER,strResname
            	Next
			Else
			
			'Only one server
				NUMBER_INSTANCE = split (TRU64_INTERFACEOBJ, ",")
				'For i=0 To UBound(NUMBER_INSTANCE)
					thisinst = split(NUMBER_INSTANCE(1),":")
					SERVER = trim(thisinst(1))
            		strResname = "TRU64_INTERFACEOBJ = #" & Cint(thisinst(UBound(thisinst)) )& ":" & NUMBER_INSTANCE(1)
            		
            		'NQEXT.CreateEvent 20, "Test Object " &  thiscpu(UBound(thiscpu) -1), AKPID, errObj, 0.0, NUMBER_CPU_INSTANCE(i) & vbCrlf & errObj & vbCrlf &TRU64_CPUFOLDER& vbCrlf &TRU64_CPUOBJ ,"",0 , 0
            		GetServerInfo SERVER,strResname
				'Next

            End If
            	
 		TRACE ="<Tru64 Trace>" & vbCrlf&  TRACE & vbCrlf & "</TRU64 Trace>"		
 		NQEXT.QTRACE TRACE

 		
End Sub

Sub GetServerInfo(SERVER,strResname)
	If NQEXT.IterationCount() = 1 Then

		machineName = NQExt.GetMachName()  

		If Len(USERNAME) <1 Or Len(PASSWORD) <1 Then

            eventMsg = "No server Infomation define " & SERVER
            
            detailMsg = "Enter USERNAME/PASSWORD value and Run Again" & vbCrlf 
            
            NQEXT.CreateEvent 20, eventMsg , AKPID, strResname, 0.0, detailMsg ,"",0 , 0
            NQEXT.MCAbort strResname, eventMsg, 40, False, True

        End If

	End If	
'
'code here
'
 	Set fstelnet= createobject("Foreshow.FsTelnetCom")       
		fstelnet.hostname = SERVER
		fstelnet.username = USERNAME
		fstelnet.password = PASSWORD
		fstelnet.cmdtimeout = 50000
		fstelnet.shellprompt  = SHELLPROMPT

errmsg = fstelnet.telnetsessionconnect() 

If errmsg = "" Then

	strLine = fstelnet.sessionsend("/usr/netiq/tru64/netstat.pl ")	
	If(InStr(strLine,"+++")) Then	

		value = split(strLine,"+++")
		
		cards = split(value(1) ,";;")
		
		Dim checkThis
		Dim thisStrResname	
				
		For i=0 To UBound(cards)
			checkThis = False
			thisStrResname = strResname
		
			thiscard = split(cards(i),"++")
		
			thisname = trim(thiscard(0))
			
			If Len(TRU64_INTERFACEOBJ) > 0  Then
				NUMBER_INSTANCE = split (TRU64_INTERFACEOBJ, ",")
				For j=0 To UBound(NUMBER_INSTANCE)
					thisinsts = split(NUMBER_INSTANCE(j),":") 
					thisServer = trim(thisinsts(1))
					thisInstName = thisinsts(UBound(thisinsts) -1) 'cpu0,cpu1
					If SERVER = thisServer And thisname = thisInstName Then
									 
            			thisStrResname = "TRU64_INTERFACEOBJ = #" & Cint(thisinsts(UBound(thisinsts)) )& ":" & NUMBER_INSTANCE(j)
						checkThis = True
						
					End If
					            		
				Next
			Else 
				thisStrResname = "TRU64_INTERFACEOBJ = " & thisname
				checkThis = True
			End If			
			
			
			avgsent = 0 + thiscard(1)
			sent = 0 +thiscard(2)
			avgreceive = 0 + thiscard(3)
			receive = 0 +thiscard(4)
			period = 0 + thiscard(5)
			detail = thiscard(6)
			throughput = avgsent + avgreceive

		If checkThis And DO_EVENT ="y" And throughput > CLng(TH_THROUGHPUT) Then
		
			title = SERVER & " "& thisname & " bytes throughput/sec"
			detailmsg = thisname & " bytes throughput/sec:" & throughput & " > Threshold : " & TH_THROUGHPUT & "" & vbCrlf & _
						detail
		 MyCreateEvent Severity, title , detailmsg , thisStrResname, AKPID
		
		End If 

		If checkThis And DO_EVENT ="y" And avgsent > CLng(TH_SENT) Then
		
			title = SERVER & " "& thisname & " bytes sent/sec"
			detailmsg = thisname & " bytes sent/sec:" & avgsent & " > Threshold : " & TH_SENT & "" & vbCrlf & _
						detail
		 MyCreateEvent Severity, title , detailmsg , thisStrResname, AKPID
		
		End If 

		If checkThis And DO_EVENT ="y" And avgreceive > CLng(TH_RECEIVE) Then
		
			title = SERVER & " "& thisname & " bytes receive/sec"
			detailmsg = thisname & " bytes receive/sec:" & avgreceive & " > Threshold : " & TH_RECEIVE & "" & vbCrlf & _
						detail
		 MyCreateEvent Severity, title , detailmsg , thisStrResname, AKPID
		
		End If 								
		If checkThis And DO_DATA = "y" Then
		 
		 MyCreateData thisname & " bytes throughput/sec", SERVER & " "& thisname  &" bytes throughput/sec " , throughput , detail,thisStrResname
		 MyCreateData thisname & " bytes sent/sec", SERVER & " "& thisname &" bytes sent/sec " , avgsent , detail,thisStrResname
		 MyCreateData thisname & " bytes receive/sec", SERVER & " "& thisname &" bytes receive/sec " , avgreceive , detail,thisStrResname

		End If
			
			
			
		Next 

		 

				
	Else

	title = SERVER & " Return Error " 
	detailmsg = SERVER &  " Error:" & vbCrlf & _
				strLine
	 MyCreateEvent Severity, title , detailmsg , strResname, AKPID

	
	End If
	
Else

	title = SERVER & " Connection fail " 
	detailmsg = SERVER &  " Error:" & vbCrlf & _
				errmsg
 MyCreateEvent Severity, title , detailmsg , strResname, AKPID


End If
 
 fstelnet.disconnect()
 Set fstelnet = Nothing
 
End Sub


Sub CheckagentVersion ()

	Dim version

	NQEXT.MCVersion "netiqmc.exe", version
	
	' sheduled and ad-hoc maintenance
	If version < MIN_MC_VERSION Then
		bCreateProxyEvent = false
	Else
		bCreateProxyEvent = true	
	End If
	
End Sub



Sub MyCreateEvent(i_nSeverity, i_strShortMsg, i_strDetailMsg,i_strObj, i_nEventID)
	
	'If bCreateProxyEvent = False Then

		NQEXT.CreateEvent i_nSeverity, i_strShortMsg, AKPID, i_strObj,0.0, i_strDetailMsg,"",0 , 0
	'Else
		' create proxy event To support proxy maintenance
	'	NQEXT.CreateProxyEvent i_nSeverity, i_strShortMsg, AKPID, i_strObj, 0, i_strDetailMsg
	'End If
End Sub


Sub MyCreateData(i_info,legend,value,detail ,strObj)

    Dim streamID
    Dim dynaLegend

    streamID = "Tru64::" & SERVER & "::" & i_info
    dynaLegend = legend
                            
 NQEXT.CreateData streamID, legend, dynaLegend, strObj, value, detail, 0

End Sub


]]>
</Script>
</ScriptDef>

