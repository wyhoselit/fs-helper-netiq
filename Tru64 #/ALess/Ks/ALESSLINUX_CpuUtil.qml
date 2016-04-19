<PROLOGUE>
<![CDATA[

]]>
</PROLOGUE>


<KSID>
  <Type>Regular</Type>
  <Name>Tru64_CpuUtil</Name>
  <Desc>Monitors CPU utilization</Desc>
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
  <Type name="LINUX_CPUFOLDER"></Type>
</ObjType>

<Schedule>
  <Default type="interval" runmode="sched">
    <Interval>
      <Hour>0</Hour>
      <Minute>15</Minute>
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
  <Desc>Monitors CPU utilization.  If CPU usage exceed the thresholds, CPU is overloaded</Desc>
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
  <Param name="TH_S">
    <Desc>Maximum Overall system CPU usage (%) threshold, 0 for ignore.</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>100</Max>
    <Value>90</Value>
    <Unit>%</Unit>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent></Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="TH_U">
    <Desc>User CPU Usage Threshold, 0 for ignore</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>100</Max>
    <Value>95</Value>
    <Unit>%</Unit>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent></Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="TH_Usage">
    <Desc>CPU Usage Percent threshold. 0 for ignore</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>0</Min>
    <Max>100</Max>
    <Value>98</Value>
    <Unit>%</Unit>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent></Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="Severity">
    <Desc>Event severity level</Desc>
    <Delim></Delim>
    <Type>Integer</Type>
    <Min>1</Min>
    <Max>40</Max>
    <Value>5</Value>
    <Unit>Severity</Unit>
    <ReqInput>0</ReqInput>
    <I_Type></I_Type>
    <Parent></Parent>
    <Folder>0</Folder>
    <NoQuote>0</NoQuote>
    <OldParameter></OldParameter>
  </Param>
  <Param name="AKPID">
    <Desc>Action Taken</Desc>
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
</Parameter>

<ActionDef></ActionDef>

<AdvanceConfig></AdvanceConfig>

<ScriptDef>
  <Script language="VBScript">
<![CDATA[
Dim bCreateProxyEvent
Dim machineName
Dim TRACE
Dim SERVERS

Sub Main
	'If NQEXT.IterationCount() = 1 Then
'LINUX_CPUFOLDER=LINUX:WWW:CPU:176
'resname = "SQLT_DatabaseObj = #" & 10 & full_object
 'MSActions severity, eventmsg, AKPID, resname, detailmsg
'NQEXT.CreateEvent 20, "Test Object " &  thiscpu(UBound(thiscpu) -1), AKPID, errObj, 0.0, NUMBER_CPU_INSTANCE(i) & vbCrlf & errObj & vbCrlf &LINUX_CPUFOLDER& vbCrlf &LINUX_CPUOBJ ,"",0 , 0
 
		TRACE = TRACE & vbCrlf & "LINUX_CPUFOLDER=" & LINUX_CPUFOLDER
            'may be several server
            	NUMBER_SERVER = split (LINUX_CPUFOLDER, ",")
            	For i=0 To UBound(NUMBER_SERVER)
            		thisServer = split(NUMBER_SERVER(i),":")
            		SERVER = trim(thisServer(1))
            		
            		strResname = "LINUX_CPUFOLDER = #" & Cint(thisServer(UBound(thisServer))) & ":" & NUMBER_SERVER(i)
            		
            		GetServerInfo SERVER,strResname
            	Next

 		TRACE ="<LINUX Trace>" & vbCrlf&  TRACE & vbCrlf & "</LINUX Trace>"		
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
	  	Set fstelnet= createobject("Foreshow.FsTelnetCom")
      
		fstelnet.hostname = SERVER
		fstelnet.username = USERNAME
		fstelnet.password = PASSWORD
		fstelnet.cmdtimeout = 50000
		fstelnet.shellprompt  = SHELLPROMPT
		
	errmsg = fstelnet.telnetsessionconnect() 
	If errmsg = "" Then
	'Here we go
	strLine = fstelnet.sessionsend("/usr/netiq/aless/cpuusage.pl")	
	
	If InStr(strLine,"+++") Then	
		Dim value, overallcpu,eachCPU, cpuDetail
		value = split(strLine,"+++")
		
		U = 0+value(1)
		S = 0+value(3)
		cpuUsage = 100 - 0+value(4)
		cpuDetail = value(5)

	
		If DO_EVENT ="y" And TH_U > 0 And U > TH_U And Len(LINUX_CPUFOLDER) > 0 Then
		
			title = SERVER & " User CPU Usage High"
			detailmsg = SERVER & " User CPU Usage " & U &"% > Threshold " & TH_U & "%" & vbCrlf & _
						cpuDetail
         NQEXT.CreateEvent Severity, title , AKPID, strResname, 0.0, detailMsg ,"",0 , 0
		
		End If 

		If DO_EVENT ="y" And TH_S > 0 And S > TH_S And Len(LINUX_CPUFOLDER) > 0 Then
		
			title = SERVER & " System CPU Usage High"
			detailmsg = SERVER & " System CPU Usage " & S &"% > Threshold " & TH_S & "%" & vbCrlf & _
						cpuDetail
         NQEXT.CreateEvent Severity, title , AKPID, strResname, 0.0, detailMsg ,"",0 , 0
		
		End If 
				
		If DO_EVENT ="y" And TH_Usage > 0 And cpuUsage > TH_Usage And Len(LINUX_CPUFOLDER) > 0 Then
		
			title = SERVER & " Overall CPU Usage High"
			detailmsg = SERVER & " Overall CPU Usage " & cpuUsage &"% > Threshold " & TH_Usage & "%" & vbCrlf & _
						cpuDetail
         NQEXT.CreateEvent Severity, title , AKPID, strResname, 0.0, detailMsg ,"",0 , 0
		
		End If 
			
		If DO_DATA = "y" And Len(LINUX_CPUFOLDER) > 0Then
		 
		 If TH_Usage > 0 Then
		 	MyCreateData SERVER & "  Overall CPU Usage", SERVER & " overall CPU Usage % " , cpuUsage,cpuDetail,strResname
		 End If
		 If TH_U > 0 Then
		 	MyCreateData SERVER & "  User CPU Usage", SERVER & " user CPU Usage % " , U,cpuDetail,strResname
		 End If
		 If TH_S > 0 Then
		 	MyCreateData SERVER & "  System CPU Usage", SERVER & " system CPU Usage % " , S,cpuDetail,strResname
		 End If

		End If
	
	Else

	title = SERVER & " No information Return. " 
	detailmsg = SERVER &  " Error:" & vbCrlf & _
				strLine
    NQEXT.CreateEvent Severity, title , AKPID, strResname, 0.0, detailMsg ,"",0 , 0

	
	End If
	

'End user code
Else

	title = SERVER & " Connection fail " 
	detailmsg = SERVER &  " Error:" & vbCrlf & _
				errmsg
	
    NQEXT.CreateEvent Severity, title , AKPID, strResname, 0.0, detailMsg ,"",0 , 0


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

    streamID = "LINUX::" & SERVER & "::" & i_info
    dynaLegend = legend
                            
 NQEXT.CreateData streamID, legend, dynaLegend, strObj, value, detail, 0

End Sub

]]>
</Script>
</ScriptDef>

